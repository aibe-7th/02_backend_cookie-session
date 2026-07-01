<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>상태 관리 실습 - 회원 대시보드 (USER)</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

    <div class="container">
        <!-- 상단 네비게이션 바 -->
        <header>
            <h1>Cookie &amp; Session</h1>
            <nav>
                <a href="${pageContext.request.contextPath}/">Home</a>
                <a href="${pageContext.request.contextPath}/step01/cookie/view">Cookie</a>
                <a href="${pageContext.request.contextPath}/step02/session">Session</a>
                <a href="${pageContext.request.contextPath}/step03/login" class="active">Auth &amp; Filter</a>
            </nav>
        </header>

        <div class="grid">
            <!-- 사용자 정보 프로필 카드 -->
            <div class="card">
                <div class="card-title">인증 정보 프로필 (User Profile)</div>
                <div class="table-container" style="margin-top: 0; margin-bottom: 1.5rem;">
                    <table>
                        <tbody>
                            <tr>
                                <th>아이디 (ID)</th>
                                <td><code>${loginUser.id}</code></td>
                            </tr>
                            <tr>
                                <th>성명 (Name)</th>
                                <td>${loginUser.name}</td>
                            </tr>
                            <tr>
                                <th>보유 권한 (Role)</th>
                                <td><span class="badge badge-success">${loginUser.role}</span></td>
                            </tr>
                        </tbody>
                    </table>
                </div>

                <div style="display: flex; flex-direction: column; gap: 0.75rem;">
                    <!-- 수동 검증 테스트용 관리자 구역 링크 -->
                    <a href="${pageContext.request.contextPath}/step03/admin/dashboard" class="btn btn-secondary">
                        🔐 관리자 구역 진입 시도 (수동 검증 테스트)
                    </a>
                    <!-- 로그아웃 요청 -->
                    <form action="${pageContext.request.contextPath}/step03/logout" method="post">
                        <button type="submit" class="btn btn-danger" style="width: 100%;">로그아웃</button>
                    </form>
                </div>
            </div>

            <!-- 수동 검증 안내 카드 -->
            <div class="card" style="flex: 1.2;">
                <div class="card-title">🛡️ 수동 인증과 인가 동작 방식</div>
                <div class="info-box" style="margin-bottom: 0;">
                    <h4>1. 컨트롤러별 수동 처리</h4>
                    <p style="font-size: 0.85rem; color: var(--text-muted); line-height: 1.6; margin-bottom: 1rem;">
                        현재 실습 단계에서는 공통 필터를 사용하지 않고, <code>DashboardServlet</code>과 <code>AdminServlet</code> 각각의 컨트롤러 로직 내에서 세션 유무 및 권한(Role)을 수동으로 조율하여 검증을 진행합니다.
                    </p>
                    <h4>2. 권한 장벽 테스트 가이드</h4>
                    <p style="font-size: 0.85rem; color: var(--text-muted); line-height: 1.6;">
                        현재 로그인된 <strong>${loginUser.name}</strong> 님은 일반 회원(<code>USER</code>) 권한을 가지고 있습니다.<br>
                        좌측의 <strong>'관리자 구역 진입 시도'</strong> 버튼을 클릭할 시, <code>AdminServlet</code>이 요청을 가로챈 뒤 권한 조건을 미충족으로 판단하여 권한 예외 및 접근 차단 안내 화면으로 리다이렉트합니다.
                    </p>
                </div>
            </div>
        </div>

    </div>

</body>
</html>
