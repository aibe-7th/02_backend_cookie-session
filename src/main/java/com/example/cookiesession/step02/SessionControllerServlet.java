package com.example.cookiesession.step02;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Date;
import java.util.List;

/**
 * 세션 상태 관리 컨트롤러 서블릿
 * - GET: 세션 상태 및 속성 정보를 추출하여 JSP 뷰로 포워딩
 * - POST: 세션 생성, 수정, 특정 속성 삭제, 세션 무효화(invalidate), 타임아웃 설정을 처리하고 PRG 패턴 적용
 */
@WebServlet("/step02/session")
public class SessionControllerServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 1. 기존 세션 획득 (존재하지 않을 경우 새로 생성하지 않고 null 반환)
        HttpSession session = request.getSession(false);

        if (session != null) {
            // 2. 세션 메타데이터 수집 및 포맷팅 설정
            request.setAttribute("sessionId", session.getId());
            request.setAttribute("creationTime", new Date(session.getCreationTime()));
            request.setAttribute("lastAccessedTime", new Date(session.getLastAccessedTime()));
            request.setAttribute("maxInactiveInterval", session.getMaxInactiveInterval());
            request.setAttribute("isNew", session.isNew());

            // 3. 세션 내 바인딩된 모든 속성 추출
            List<String> attributeNames = Collections.list(session.getAttributeNames());
            List<SessionAttributeDto> attributes = new ArrayList<>();
            for (String name : attributeNames) {
                Object value = session.getAttribute(name);
                attributes.add(new SessionAttributeDto(name, value != null ? value.toString() : "null"));
            }
            request.setAttribute("attributesList", attributes);
            request.setAttribute("sessionExists", true);
        } else {
            request.setAttribute("sessionExists", false);
        }

        // 4. 보안 경로 내의 Session View JSP로 포워딩
        request.getRequestDispatcher("/WEB-INF/views/step02/sessionView.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 1. 인코딩 설정 및 요청 기능 구분용 파라미터 추출
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");

        if (action != null) {
            switch (action) {
                case "create": {
                    // 세션 신규 생성 (존재하지 않으면 새로 할당) 및 기본 속성 바인딩
                    HttpSession session = request.getSession(true);
                    session.setAttribute("userName", "홍길동");
                    session.setAttribute("userRole", "GUEST");
                    break;
                }
                case "update": {
                    // 기존 세션이 존재할 시 새로운 속성 추가 혹은 갱신 수행
                    HttpSession session = request.getSession(false);
                    if (session != null) {
                        String key = request.getParameter("attrKey");
                        String value = request.getParameter("attrValue");
                        if (key != null && !key.trim().isEmpty() && value != null) {
                            session.setAttribute(key.trim(), value.trim());
                        }
                    }
                    break;
                }
                case "remove": {
                    // 지정된 세션 바인딩 속성 정보 삭제
                    HttpSession session = request.getSession(false);
                    if (session != null) {
                        String key = request.getParameter("attrKey");
                        if (key != null) {
                            session.removeAttribute(key);
                        }
                    }
                    break;
                }
                case "setTimeout": {
                    // 세션 최대 유효 대기 주기(초) 변경 설정
                    HttpSession session = request.getSession(false);
                    if (session != null) {
                        String timeoutStr = request.getParameter("timeout");
                        if (timeoutStr != null) {
                            try {
                                int seconds = Integer.parseInt(timeoutStr);
                                session.setMaxInactiveInterval(seconds);
                            } catch (NumberFormatException ignored) {}
                        }
                    }
                    break;
                }
                case "invalidate": {
                    // 세션 완전 소멸 및 바인딩 데이터 제거
                    HttpSession session = request.getSession(false);
                    if (session != null) {
                        session.invalidate();
                    }
                    break;
                }
            }
        }

        // 2. PRG 패턴: 상태 조회를 위해 GET 요청으로 리다이렉트
        response.sendRedirect(request.getContextPath() + "/step02/session");
    }

    /**
     * 세션 속성 정보 바인딩용 DTO (Inner Class)
     */
    public static class SessionAttributeDto {
        private final String key;
        private final String value;

        public SessionAttributeDto(String key, String value) {
            this.key = key;
            this.value = value;
        }

        public String getKey() {
            return key;
        }

        public String getValue() {
            return value;
        }
    }
}
