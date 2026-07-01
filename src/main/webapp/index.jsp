<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>쿠키와 세션 &amp; 인증과 인가 실습 메인</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .hero {
            padding: 3rem 2rem;
            text-align: center;
            background: linear-gradient(135deg, rgba(99, 102, 241, 0.1) 0%, rgba(236, 72, 153, 0.1) 100%);
            border: 1px solid var(--card-border);
            border-radius: 24px;
            margin-bottom: 3rem;
            backdrop-filter: var(--glass-blur);
        }
        .hero h2 {
            font-size: 2.25rem;
            font-weight: 800;
            margin-bottom: 1rem;
            background: linear-gradient(90deg, #a5b4fc, #fbcfe8);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        .hero p {
            font-size: 1.1rem;
            color: var(--text-muted);
            max-width: 700px;
            margin: 0 auto;
            line-height: 1.6;
        }
    </style>
</head>
<body>

    <div class="container">
        <!-- 상단 네비게이션 바 -->
        <header>
            <h1>Cookie &amp; Session</h1>
            <nav>
                <a href="${pageContext.request.contextPath}/" class="active">Home</a>
                <a href="${pageContext.request.contextPath}/step01/cookie/view">Cookie</a>
                <a href="${pageContext.request.contextPath}/step02/session">Session</a>
                <a href="${pageContext.request.contextPath}/step03/login">Auth &amp; Filter</a>
            </nav>
        </header>

        <!-- 히어로 배너 (HTTP 무상태성 안내) -->
        <div class="hero">
            <h2>HTTP Statelessness &amp; State Management</h2>
            <p>
                HTTP 프로토콜은 서버가 클라이언트의 상태를 보존하지 않는 무상태성(Stateless)과 비연결성(Connectionless)을 가집니다.
                이러한 한계를 극복하고 상태를 유지하기 위한 핵심 기술인 쿠키, 세션, 필터를 통한 인증 및 인가 메커니즘을 실습할 수 있습니다.
            </p>
        </div>

        <!-- 3단계 실습 영역 카드 링크 -->
        <div class="nav-card-grid">
            <!-- 1단계: 쿠키 -->
            <a href="${pageContext.request.contextPath}/step01/cookie/view" class="nav-card">
                <span class="badge badge-success" style="margin-bottom: 0.75rem;">Step 01</span>
                <h3>Cookie (클라이언트 상태 저장)</h3>
                <p>
                    브라우저에 키-값 텍스트로 보존되는 쿠키 생성 및 관리를 실습합니다. HttpOnly, Secure, SameSite 등 핵심 보안 옵션을 이해합니다.
                </p>
            </a>

            <!-- 2단계: 세션 -->
            <a href="${pageContext.request.contextPath}/step02/session" class="nav-card">
                <span class="badge badge-primary" style="margin-bottom: 0.75rem;">Step 02</span>
                <h3>Session (서버 상태 저장)</h3>
                <p>
                    서버 메모리(Standard JVM Session)에 객체를 안전하게 바인딩하고 JSESSIONID 쿠키와 맵핑하여 사용자를 구별하는 기술을 실습합니다.
                </p>
            </a>

            <!-- 3단계: 인증 & 인가 -->
            <a href="${pageContext.request.contextPath}/step03/login" class="nav-card">
                <span class="badge badge-danger" style="margin-bottom: 0.75rem;">Step 03</span>
                <h3>Auth &amp; Control (인증 / 인가)</h3>
                <p>
                    회원 로그인 정보 및 권한 등급(ADMIN, USER)별 보호 자원 제어 및 흐름 제어(PRG 패턴)를 학습합니다.
                </p>
            </a>
        </div>
    </div>

</body>
</html>