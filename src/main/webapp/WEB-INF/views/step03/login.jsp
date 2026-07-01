<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>상태 관리 실습 - 로그인 (Authentication)</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .login-container {
            max-width: 450px;
            margin: 4rem auto;
            width: 100%;
        }
        .demo-credentials {
            margin-top: 1.5rem;
            padding: 1rem;
            background: rgba(255, 255, 255, 0.03);
            border: 1px dashed var(--card-border);
            border-radius: 8px;
            font-size: 0.8rem;
        }
        .demo-title {
            font-weight: 600;
            color: var(--text-muted);
            margin-bottom: 0.5rem;
        }
    </style>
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

        <div class="login-container">
            <!-- 에러 알림 메세지 -->
            <c:if test="${not empty errorMessage}">
                <div class="alert alert-danger">
                    ⚠️ ${errorMessage}
                </div>
            </c:if>

            <!-- 로그아웃/성공 알림 메세지 -->
            <c:if test="${not empty successMessage}">
                <div class="alert alert-success">
                    ✅ ${successMessage}
                </div>
            </c:if>

            <!-- 로그인 카드 -->
            <div class="card">
                <div class="card-title">로그인 인증 (Sign In)</div>
                <form action="${pageContext.request.contextPath}/step03/login" method="post">
                    <div class="form-group">
                        <label for="memberId">사용자 ID</label>
                        <input type="text" id="memberId" name="memberId" class="form-control" placeholder="아이디 입력" required>
                    </div>
                    <div class="form-group">
                        <label for="password">비밀번호</label>
                        <input type="password" id="password" name="password" class="form-control" placeholder="비밀번호 입력" required>
                    </div>
                    <button type="submit" class="btn btn-primary" style="width: 100%; margin-top: 1rem; padding: 0.85rem;">로그인</button>
                </form>

                <!-- 테스트용 계정 가이드 정보 -->
                <div class="demo-credentials">
                    <div class="demo-title">🔑 테스트용 계정 안내 (ID / PW 규칙: ID + '123')</div>
                    <div style="display: flex; justify-content: space-between; margin-bottom: 0.25rem;">
                        <span>일반 회원: <code>user</code> / <code>user123</code></span>
                        <span class="badge badge-outline">Role: USER</span>
                    </div>
                    <div style="display: flex; justify-content: space-between;">
                        <span>관리자 회원: <code>admin</code> / <code>admin123</code></span>
                        <span class="badge badge-primary">Role: ADMIN</span>
                    </div>
                </div>
            </div>
        </div>

    </div>

</body>
</html>
