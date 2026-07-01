<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>상태 관리 실습 - 관리자 대시보드 (ADMIN)</title>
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

        <!-- 관리자 구역 타이틀 헤더 -->
        <div class="card" style="background: linear-gradient(135deg, rgba(99, 102, 241, 0.15) 0%, rgba(236, 72, 153, 0.15) 100%); border-color: rgba(99, 102, 241, 0.3);">
            <h2 style="color: #e2e8f0; margin-bottom: 0.5rem;">👑 관리자 전용 보안 통제실</h2>
            <p style="color: var(--text-muted); font-size: 0.9rem;">
                이 페이지는 <code>ADMIN</code> 권한을 획득한 세션 보유자만 조회가 허용되는 고보안 구역입니다.
            </p>
        </div>

        <div class="grid">
            <!-- 관리자 식별 정보 -->
            <div class="card">
                <div class="card-title">인증 정보 프로필 (Admin Profile)</div>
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
                                <td><span class="badge badge-primary">${loginUser.role}</span></td>
                            </tr>
                        </tbody>
                    </table>
                </div>

                <div style="display: flex; flex-direction: column; gap: 0.75rem;">
                    <!-- 일반 회원 구역으로 진입 -->
                    <a href="${pageContext.request.contextPath}/step03/user/dashboard" class="btn btn-outline">
                        일반 회원 구역 이동
                    </a>
                    <!-- 로그아웃 요청 -->
                    <form action="${pageContext.request.contextPath}/step03/logout" method="post">
                        <button type="submit" class="btn btn-danger" style="width: 100%;">로그아웃</button>
                    </form>
                </div>
            </div>

            <!-- 관리자 모의 관리 보드 -->
            <div class="card" style="flex: 1.2;">
                <div class="card-title">시스템 상태 모니터링 (Mock System Stats)</div>
                <div style="display: grid; grid-template-columns: repeat(2, 1fr); gap: 1rem; margin-top: 1rem;">
                    <div style="background: rgba(15, 23, 42, 0.4); padding: 1rem; border-radius: 8px; text-align: center; border: 1px solid var(--card-border);">
                        <div style="font-size: 0.75rem; color: var(--text-muted); text-transform: uppercase;">DB Connection</div>
                        <div style="font-size: 1.5rem; font-weight: 700; color: var(--success); margin-top: 0.25rem;">ONLINE</div>
                    </div>
                    <div style="background: rgba(15, 23, 42, 0.4); padding: 1rem; border-radius: 8px; text-align: center; border: 1px solid var(--card-border);">
                        <div style="font-size: 0.75rem; color: var(--text-muted); text-transform: uppercase;">Active Sessions</div>
                        <div style="font-size: 1.5rem; font-weight: 700; color: var(--primary); margin-top: 0.25rem;">12 Active</div>
                    </div>
                </div>

                <div class="info-box" style="margin-top: 1.5rem; margin-bottom: 0;">
                    <h4>⚙️ 수동 인가 검증 분석</h4>
                    <p style="font-size: 0.85rem; color: var(--text-muted); line-height: 1.5;">
                        클라이언트 요청 URI <code>/step03/admin/dashboard</code>를 수신한 <code>AdminServlet</code> 컨트롤러 내부에서 직접 세션 사용자 객체의 <code>role == "ADMIN"</code> 여부를 수동으로 확인한 후 서빙이 완료되었습니다.
                    </p>
                </div>
            </div>
        </div>

    </div>

</body>
</html>
