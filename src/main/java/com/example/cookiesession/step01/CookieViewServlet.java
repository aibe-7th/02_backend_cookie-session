package com.example.cookiesession.step01;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * 쿠키 조회 및 전송 서블릿
 * - HTTP GET 요청에 반응하여 클라이언트의 모든 쿠키를 배열로 추출
 * - 보관 경로의 보안을 위해 WEB-INF 내부에 존재하는 JSP로 포워딩 수행
 */
@WebServlet("/step01/cookie/view")
public class CookieViewServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 1. 요청 내 동봉된 모든 쿠키 획득 (Cookie[])
        Cookie[] cookies = request.getCookies();

        // 2. 요청 속성에 저장하여 JSP 단으로 데이터 전달 구성
        request.setAttribute("cookiesList", cookies);

        // 3. 보안 경로(WEB-INF) 내의 View JSP로 포워딩
        request.getRequestDispatcher("/WEB-INF/views/step01/cookieView.jsp").forward(request, response);
    }
}
