package com.example.cookiesession.step03;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * 인가 권한 불일치(403 Forbidden 등) 안내 서블릿
 * - URL: /step03/unauthorized
 * - 사용자의 권한 등급이 도달하고자 하는 자원의 요구 권한에 부합하지 않을 시 오류 메세지 페이지 표출
 */
@WebServlet("/step03/unauthorized")
public class UnauthorizedServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 권한 예외 JSP 뷰 화면 포워딩
        request.getRequestDispatcher("/WEB-INF/views/step03/unauthorized.jsp").forward(request, response);
    }
}
