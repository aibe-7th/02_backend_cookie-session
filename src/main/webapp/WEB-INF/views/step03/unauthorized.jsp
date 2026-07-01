<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>접근 권한 에러 (403 Forbidden)</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .error-card {
            max-width: 550px;
            margin: 5rem auto;
            text-align: center;
            padding: 3rem 2rem;
            border-color: rgba(239, 68, 68, 0.3);
        }
        .error-icon {
            font-size: 4rem;
            margin-bottom: 1.5rem;
            filter: drop-shadow(0 0 10px rgba(239, 68, 68, 0.4));
        }
        .reason-box {
            background: rgba(15, 23, 42, 0.5);
            border: 1px solid var(--card-border);
            border-radius: 8px;
            padding: 1rem;
            margin: 1.5rem 0;
            text-align: left;
            font-size: 0.85rem;
        }
    </style>
</head>
<body>

    <div class="container">
        <div class="card error-card">
            <div class="error-icon">🚫</div>
            <h2 style="color: #f87171; margin-bottom: 0.5rem;">Access Denied (403 Forbidden)</h2>
            <h3 style="margin-bottom: 1rem;">해당 리소스에 대한 접근 권한이 없습니다.</h3>
            <p style="color: var(--text-muted); font-size: 0.95rem; line-height: 1.6;">
                요청하신 관리자 보안 통제 구역은 <code>ADMIN</code> 권한을 요구하지만, 현재 로그인한 사용자의 등급은 요구 조건에 충족되지 않습니다.
            </p>

            <div class="reason-box">
                <div style="font-weight: 600; color: #fca5a5; margin-bottom: 0.5rem;">🔍 인가 거부 원인 분석:</div>
                <div style="display: flex; justify-content: space-between; margin-bottom: 0.25rem;">
                    <span>현재 접속 사용자 계정:</span>
                    <span><code>${loginUser.id} (${loginUser.name})</code></span>
                </div>
                <div style="display: flex; justify-content: space-between; margin-bottom: 0.25rem;">
                    <span>현재 사용자 등급(Role):</span>
                    <td><span class="badge badge-danger">${loginUser.role}</span></td>
                </div>
                <div style="display: flex; justify-content: space-between;">
                    <span>필요 권한 조건:</span>
                    <td><span class="badge badge-primary">ADMIN</span></td>
                </div>
            </div>

            <div style="display: flex; gap: 1rem; justify-content: center; margin-top: 2rem;">
                <!-- 사용자 대시보드로 이동 -->
                <a href="${pageContext.request.contextPath}/step03/user/dashboard" class="btn btn-primary" style="flex: 1;">
                    대시보드로 돌아가기
                </a>
                <!-- 다른 계정 로그인용 로그아웃 -->
                <form action="${pageContext.request.contextPath}/step03/logout" method="post" style="flex: 1;">
                    <button type="submit" class="btn btn-outline" style="width: 100%;">
                        관리자 계정으로 로그인
                    </button>
                </form>
            </div>
        </div>
    </div>

</body>
</html>
