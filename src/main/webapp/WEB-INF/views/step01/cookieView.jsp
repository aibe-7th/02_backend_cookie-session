<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>상태 관리 실습 - 쿠키 (Cookie)</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

    <div class="container">
        <!-- 상단 네비게이션 바 -->
        <header>
            <h1>Cookie &amp; Session</h1>
            <nav>
                <a href="${pageContext.request.contextPath}/">Home</a>
                <a href="${pageContext.request.contextPath}/step01/cookie/view" class="active">Cookie</a>
                <a href="${pageContext.request.contextPath}/step02/session">Session</a>
                <a href="${pageContext.request.contextPath}/step03/login">Auth &amp; Filter</a>
            </nav>
        </header>

        <!-- 설명 박스 -->
        <div class="card info-box">
            <h4>💡 쿠키 (Cookie) 기반 상태 관리 핵심 정리</h4>
            <ul>
                <li><strong>클라이언트 측 저장</strong>: 서버가 전달한 데이터를 브라우저가 키-값 쌍의 텍스트 형태로 보관.</li>
                <li><strong>자동 전송</strong>: 한 번 발급된 쿠키는 해당 도메인의 모든 후속 요청 헤더(Cookie)에 자동 동봉되어 전송.</li>
                <li><strong>보안성 확보(Secured Cookie)</strong>:
                    <ul>
                        <li><code>HttpOnly</code>: 자바스크립트 접근을 차단하여 XSS 공격 방어.</li>
                        <li><code>Secure</code>: HTTPS 암호화 구간에서만 전송.</li>
                        <li><code>SameSite</code>: Lax, Strict 설정을 통해 크로스 사이트 요청을 제약하여 CSRF 공격 방어.</li>
                    </ul>
                </li>
            </ul>
        </div>

        <div class="grid">
            <!-- 쿠키 생성 카드 -->
            <div class="card">
                <div class="card-title">쿠키 생성하기 (Set-Cookie)</div>
                <form action="${pageContext.request.contextPath}/step01/cookie/create" method="post">
                    <div class="form-group">
                        <label for="cookieName">쿠키 이름 (Key)</label>
                        <input type="text" id="cookieName" name="cookieName" class="form-control" placeholder="예: userTheme" required>
                    </div>
                    <div class="form-group">
                        <label for="cookieValue">쿠키 값 (Value)</label>
                        <input type="text" id="cookieValue" name="cookieValue" class="form-control" placeholder="예: dark" required>
                    </div>
                    <div class="form-group">
                        <label for="maxAge">유효 기간 (Max-Age, 초)</label>
                        <input type="number" id="maxAge" name="maxAge" class="form-control" placeholder="미입력 시 브라우저 종료 시 소멸 (세션 쿠키)">
                    </div>
                    <div class="form-group" style="display: flex; gap: 1rem; margin-top: 1rem;">
                        <label style="display: flex; align-items: center; gap: 0.5rem; cursor: pointer;">
                            <input type="checkbox" name="httpOnly" value="true" checked> HttpOnly
                        </label>
                        <label style="display: flex; align-items: center; gap: 0.5rem; cursor: pointer;">
                            <input type="checkbox" name="secure" value="true"> Secure
                        </label>
                    </div>
                    <div class="form-group">
                        <label for="sameSite">SameSite 옵션</label>
                        <select name="sameSite" id="sameSite" class="form-control">
                            <option value="">설정 안 함</option>
                            <option value="Lax" selected>Lax (일반 권장)</option>
                            <option value="Strict">Strict (엄격 제약)</option>
                            <option value="None">None (모든 교차출처 허용 - Secure 필수)</option>
                        </select>
                    </div>
                    <button type="submit" class="btn btn-primary" style="width: 100%; margin-top: 0.5rem;">쿠키 발급</button>
                </form>
            </div>

            <!-- 현재 수신된 쿠키 목록 카드 -->
            <div class="card" style="flex: 1.5;">
                <div class="card-title">현재 수신된 쿠키 목록 (Request Cookies)</div>
                <p style="font-size: 0.85rem; color: var(--text-muted); margin-bottom: 1rem;">
                    클라이언트 브라우저가 서버 요청 헤더(Cookie)에 실어 보낸 쿠키 목록입니다.
                </p>

                <div class="table-container">
                    <table>
                        <thead>
                            <tr>
                                <th>쿠키 이름 (Key)</th>
                                <th>쿠키 값 (Value)</th>
                                <th>관리</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${not empty cookiesList}">
                                    <c:forEach var="cookieItem" items="${cookiesList}">
                                        <!-- JSESSIONID는 톰캣 세션 추적용이므로 하이라이트 제공 -->
                                        <tr>
                                            <td>
                                                <span class="badge ${cookieItem.name == 'JSESSIONID' ? 'badge-primary' : 'badge-outline'}">
                                                    ${cookieItem.name}
                                                </span>
                                            </td>
                                            <td style="word-break: break-all;">${cookieItem.value}</td>
                                            <td>
                                                <!-- 기본 세션 식별 쿠키는 함부로 지우지 않도록 처리 -->
                                                <c:choose>
                                                    <c:when test="${cookieItem.name == 'JSESSIONID'}">
                                                        <span style="font-size: 0.75rem; color: var(--text-muted);">제어 불가</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <form action="${pageContext.request.contextPath}/step01/cookie/delete" method="post" style="display:inline;">
                                                            <input type="hidden" name="cookieName" value="${cookieItem.name}">
                                                            <button type="submit" class="btn btn-danger" style="padding: 0.25rem 0.5rem; font-size: 0.75rem;">삭제</button>
                                                        </form>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </c:when>
                                <c:otherwise>
                                    <tr>
                                        <td colspan="3" style="text-align: center; color: var(--text-muted); padding: 2rem 0;">
                                            발견된 쿠키가 없습니다. 새로운 쿠키를 발급해 보세요.
                                        </td>
                                    </tr>
                                </c:otherwise>
                            </c:choose>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

    </div>

</body>
</html>
