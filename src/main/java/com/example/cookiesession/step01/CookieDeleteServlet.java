package com.example.cookiesession.step01;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * 쿠키 삭제 처리 서블릿
 * - 만료 대상 쿠키의 Max-Age 속성을 0으로 설정하여 즉시 소멸 처리
 * - PRG(Post-Redirect-Get) 패턴 준수
 */
@WebServlet("/step01/cookie/delete")
public class CookieDeleteServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 1. 요청 파라미터 획득 및 인코딩 설정
        request.setCharacterEncoding("UTF-8");
        String name = request.getParameter("cookieName");

        // 2. 만료 쿠키 전송을 통해 클라이언트 브라우저 측 쿠키 파괴 유도
        if (name != null && !name.trim().isEmpty()) {
            Cookie cookie = new Cookie(name.trim(), "");
            cookie.setMaxAge(0); // 0으로 지정 시 쿠키 즉시 삭제 처리
            cookie.setPath("/"); // 생성 당시와 동일한 경로 설정 필수
            response.addCookie(cookie);
        }

        // 3. PRG 패턴: 조회 서블릿으로 리다이렉트
        response.sendRedirect(request.getContextPath() + "/step01/cookie/view");
    }
}
