package com.example.cookiesession.step01;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * 쿠키 생성 처리 서블릿
 * - HTTP POST 요청을 받아 쿠키를 생성 및 주입
 * - PRG(Post-Redirect-Get) 패턴을 사용하여 새로고침 중복 생성 방지
 */
@WebServlet("/step01/cookie/create")
public class CookieCreateServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 1. 요청 파라미터 획득 및 인코딩 설정
        request.setCharacterEncoding("UTF-8");
        String name = request.getParameter("cookieName");
        String value = request.getParameter("cookieValue");
        String maxAgeStr = request.getParameter("maxAge");
        boolean isHttpOnly = "true".equals(request.getParameter("httpOnly"));
        boolean isSecure = "true".equals(request.getParameter("secure"));
        String sameSite = request.getParameter("sameSite");

        // 2. 쿠키 키/값 검증
        if (name != null && !name.trim().isEmpty() && value != null) {
            Cookie cookie = new Cookie(name.trim(), value.trim());
            cookie.setPath("/"); // 컨텍스트 루트 이하 모든 경로로 쿠키 범위 설정

            // 3. 지속성 쿠키 설정 (Max-Age 정의 여부 판단)
            if (maxAgeStr != null && !maxAgeStr.isEmpty()) {
                try {
                    int maxAge = Integer.parseInt(maxAgeStr);
                    cookie.setMaxAge(maxAge); // 양수: 지속 쿠키, 0: 삭제, 음수: 세션 쿠키
                } catch (NumberFormatException e) {
                    // 기본값 사용 (음수: 브라우저 종료 시 소멸하는 세션 쿠키)
                    cookie.setMaxAge(-1);
                }
            }

            // 4. 보안 설정 부여
            // - HttpOnly: 자바스크립트 접근(XSS) 차단
            // - Secure: HTTPS 채널 전송 전용 설정
            // - SameSite: CSRF 방어용 속성 (Servlet 6.0 setAttribute API 활용)
            cookie.setHttpOnly(isHttpOnly);
            cookie.setSecure(isSecure);
            if (sameSite != null && !sameSite.trim().isEmpty()) {
                cookie.setAttribute("SameSite", sameSite);
            }

            // 5. 응답 헤더(Set-Cookie)에 추가
            response.addCookie(cookie);
        }

        // 6. PRG 패턴: 조회 서블릿으로 리다이렉트
        response.sendRedirect(request.getContextPath() + "/step01/cookie/view");
    }
}
