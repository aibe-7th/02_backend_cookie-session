package com.example.cookiesession.step03;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

/**
 * 관리자 보호 구역 메인화면 서블릿
 * - URL: /step03/admin/dashboard
 * - 사용자 인증 및 인가(ADMIN 역할) 수동 검증 수행
 */
@WebServlet("/step03/admin/dashboard")
public class AdminServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 1. 기존 세션 존재 확인
        HttpSession session = request.getSession(false);
        Member loginUser = null;
        if (session != null) {
            loginUser = (Member) session.getAttribute("loginUser");
        }

        // 2. 인증(Authentication) 검증: 미인증 사용자의 경우 로그인 페이지로 리다이렉션
        if (loginUser == null) {
            response.sendRedirect(request.getContextPath() + "/step03/login?error=unauthorized");
            return;
        }

        // 3. 인가(Authorization) 검증: 관리자(ADMIN) 권한 소유 여부 수동 확인
        if (!"ADMIN".equals(loginUser.getRole())) {
            response.sendRedirect(request.getContextPath() + "/step03/unauthorized");
            return;
        }

        // 4. 관리자 전용 뷰 JSP로 포워딩
        request.getRequestDispatcher("/WEB-INF/views/step03/admin.jsp").forward(request, response);
    }
}
