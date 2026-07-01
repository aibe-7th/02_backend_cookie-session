package com.example.cookiesession.step03;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

/**
 * 로그인 처리 서블릿
 * - GET: 로그인 폼 화면(login.jsp) 표출 및 리다이렉트 시 전달된 오류 원인 진단 메세지 구성
 * - POST: 로그인 정보 검증, 인증 통과 시 세션 할당 및 멤버 바인딩 후 역할별 메인화면 리다이렉션 (PRG 패턴)
 */
@WebServlet("/step03/login")
public class LoginServlet extends HttpServlet {

    // 테스트용 모의 사용자 데이터베이스 저장소 매핑
    private static final Map<String, Member> dummyUsers = new HashMap<>();
    static {
        dummyUsers.put("admin", new Member("admin", "관리자 마스터", "ADMIN"));
        dummyUsers.put("user", new Member("user", "홍길동 회원", "USER"));
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 이미 로그인한 사용자인 경우 세션 검사 후 리다이렉트
        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute("loginUser") != null) {
            Member member = (Member) session.getAttribute("loginUser");
            if ("ADMIN".equals(member.getRole())) {
                response.sendRedirect(request.getContextPath() + "/step03/admin/dashboard");
            } else {
                response.sendRedirect(request.getContextPath() + "/step03/user/dashboard");
            }
            return;
        }

        // 로그인 에러 파라미터 기반 가이드 메세지 처리
        String error = request.getParameter("error");
        if (error != null) {
            if ("unauthorized".equals(error)) {
                request.setAttribute("errorMessage", "보호된 페이지입니다. 먼저 로그인을 완료하십시오.");
            } else if ("forbidden".equals(error)) {
                request.setAttribute("errorMessage", "접근 권한 등급이 부족합니다 (관리자 전용).");
            } else if ("invalid".equals(error)) {
                request.setAttribute("errorMessage", "아이디 또는 비밀번호가 일치하지 않습니다.");
            }
        }

        // 로그아웃 알림 메세지 처리
        if (request.getParameter("logout") != null) {
            request.setAttribute("successMessage", "안전하게 로그아웃 되었습니다.");
        }

        // 로그인 화면 포워딩
        request.getRequestDispatcher("/WEB-INF/views/step03/login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String id = request.getParameter("memberId");
        String password = request.getParameter("password");

        // 아이디 검사 및 비밀번호 확인 (비밀번호 규칙: id + '123' 형태 가정)
        if (id != null && password != null && password.equals(id + "123")) {
            Member member = dummyUsers.get(id);
            if (member != null) {
                // 로그인 성공: 세션 생성 후 멤버 객체 주입
                HttpSession session = request.getSession(true);
                session.setAttribute("loginUser", member);

                // 역할에 따른 동적 랜딩 경로 리다이렉트 (PRG 패턴)
                if ("ADMIN".equals(member.getRole())) {
                    response.sendRedirect(request.getContextPath() + "/step03/admin/dashboard");
                } else {
                    response.sendRedirect(request.getContextPath() + "/step03/user/dashboard");
                }
                return;
            }
        }

        // 로그인 실패: 에러 파라미터 바인딩 후 리다이렉트 (PRG 패턴)
        response.sendRedirect(request.getContextPath() + "/step03/login?error=invalid");
    }
}
