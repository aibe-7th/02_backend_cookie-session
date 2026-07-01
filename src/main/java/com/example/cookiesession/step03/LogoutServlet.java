package com.example.cookiesession.step03;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

/**
 * 로그아웃 처리 서블릿
 * - 세션 획득 후 즉각 무효화(invalidate) 조치 수행
 * - 세션 리소스 소멸 후 로그인 페이지로 유도 (PRG 패턴)
 */
@WebServlet("/step03/logout")
public class LogoutServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        processLogout(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        processLogout(request, response);
    }

    private void processLogout(HttpServletRequest request, HttpServletResponse response) throws IOException {
        // 기존 세션 정보 조회 후 존재 시 무효화
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate();
        }

        // 로그인 화면으로 리다이렉트 (로그아웃 완료 플래그 전달)
        response.sendRedirect(request.getContextPath() + "/step03/login?logout=success");
    }
}
