<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>상태 관리 실습 - 세션 (Session)</title>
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
                <a href="${pageContext.request.contextPath}/step02/session" class="active">Session</a>
                <a href="${pageContext.request.contextPath}/step03/login">Auth &amp; Filter</a>
            </nav>
        </header>

        <!-- 세션 개념 가이드 카드 -->
        <div class="card info-box">
            <h4>💡 세션 (Session) 기반 상태 관리 핵심 정리</h4>
            <ul>
                <li><strong>서버 측 저장</strong>: 민감 정보나 데이터 객체 자체를 클라이언트가 아닌 서버(WAS 메모리/DB/Redis)에 유지.</li>
                <li><strong>식별 동작 구조</strong>: 클라이언트 최초 접속 시 서버는 고유 식별값(Session ID)을 발급하여 쿠키(<code>JSESSIONID</code>)로 전달. 이후 요청 헤더에 이 ID만 담겨 서버로 재유입되고 서버는 세션 맵과 대조하여 사용자 식별.</li>
                <li><strong>서버 측 저장 영역 분류</strong>:
                    <ul>
                        <li><code>Standard JVM Session</code>: 톰캣 힙 메모리 적재. 빠르지만 서버 재기동 시 휘발되며 다중 서버 분산 환경(Scale-out)에서 데이터 불일치 야기.</li>
                        <li><code>JDBC Session Store</code>: 공유 DB 적재. WAS 다운 시 유지되고 분산 서버 공유 가능하나, 조회 병목 비용 발생.</li>
                        <li><code>Shared Redis Session</code>: 고속 인메모리 분산 캐시 적재. 분산 환경의 웹 어플리케이션 산업 표준(De facto standard) 활용.</li>
                    </ul>
                </li>
            </ul>
        </div>

        <c:choose>
            <c:when test="${sessionExists}">
                <!-- 세션이 존재하는 경우의 정보 시각화 -->
                <div class="grid">
                    <!-- 세션 메타데이터 카드 -->
                    <div class="card">
                        <div class="card-title">세션 메타데이터 (Metadata)</div>
                        <div class="table-container" style="margin-top: 0;">
                            <table>
                                <tbody>
                                    <tr>
                                        <th>세션 식별 ID</th>
                                        <td style="word-break: break-all; font-size: 0.8rem;"><code>${sessionId}</code></td>
                                    </tr>
                                    <tr>
                                        <th>신규 발급 여부</th>
                                        <td>
                                            <span class="badge ${isNew ? 'badge-danger' : 'badge-success'}">
                                                ${isNew ? 'NEW (최초 생성)' : 'OLD (기존 유지)'}
                                            </span>
                                        </td>
                                    </tr>
                                    <tr>
                                        <th>세션 생성 시점</th>
                                        <td style="font-size: 0.85rem;">${creationTime}</td>
                                    </tr>
                                    <tr>
                                        <th>최종 요청 시점</th>
                                        <td style="font-size: 0.85rem;">${lastAccessedTime}</td>
                                    </tr>
                                    <tr>
                                        <th>만료 대기 시간</th>
                                        <td>${maxInactiveInterval}초 (약 ${maxInactiveInterval / 60}분)</td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>

                        <!-- 타임아웃 변경 폼 -->
                        <form action="${pageContext.request.contextPath}/step02/session" method="post" style="margin-top: 1.5rem;">
                            <input type="hidden" name="action" value="setTimeout">
                            <div class="form-group">
                                <label for="timeout">세션 유효 타임아웃 변경 (초 단위)</label>
                                <div style="display: flex; gap: 0.5rem;">
                                    <input type="number" id="timeout" name="timeout" class="form-control" value="${maxInactiveInterval}" required>
                                    <button type="submit" class="btn btn-primary" style="padding: 0 1rem; white-space: nowrap;">설정</button>
                                </div>
                            </div>
                        </form>

                        <!-- 세션 무효화 버튼 -->
                        <form action="${pageContext.request.contextPath}/step02/session" method="post" style="margin-top: 1rem;">
                            <input type="hidden" name="action" value="invalidate">
                            <button type="submit" class="btn btn-danger" style="width: 100%;">세션 즉시 소멸 (Invalidate)</button>
                        </form>
                    </div>

                    <!-- 세션 데이터 속성 관리 카드 -->
                    <div class="card" style="flex: 1.2;">
                        <div class="card-title">세션 데이터 속성 (Attributes)</div>
                        <p style="font-size: 0.85rem; color: var(--text-muted); margin-bottom: 1rem;">
                            서버 메모리에 보관되어 사용자와 1:1 결합 중인 데이터 목록입니다.
                        </p>

                        <div class="table-container" style="margin-top: 0; max-height: 250px; overflow-y: auto;">
                            <table>
                                <thead>
                                    <tr>
                                        <th>속성 키 (Key)</th>
                                        <th>속성 값 (Value)</th>
                                        <th>제거</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:choose>
                                        <c:when test="${not empty attributesList}">
                                            <c:forEach var="attr" items="${attributesList}">
                                                <tr>
                                                    <td><strong>${attr.key}</strong></td>
                                                    <td>${attr.value}</td>
                                                    <td>
                                                        <form action="${pageContext.request.contextPath}/step02/session" method="post" style="display: inline;">
                                                            <input type="hidden" name="action" value="remove">
                                                            <input type="hidden" name="attrKey" value="${attr.key}">
                                                            <button type="submit" class="btn btn-danger" style="padding: 0.25rem 0.5rem; font-size: 0.75rem;">삭제</button>
                                                        </form>
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                        </c:when>
                                        <c:otherwise>
                                            <tr>
                                                <td colspan="3" style="text-align: center; color: var(--text-muted); padding: 1.5rem 0;">
                                                    바인딩된 속성이 없습니다.
                                                </td>
                                            </tr>
                                        </c:otherwise>
                                    </c:choose>
                                </tbody>
                            </table>
                        </div>

                        <!-- 세션 속성 추가 폼 -->
                        <form action="${pageContext.request.contextPath}/step02/session" method="post" style="margin-top: 1.5rem; border-top: 1px solid var(--card-border); padding-top: 1.5rem;">
                            <input type="hidden" name="action" value="update">
                            <div class="form-group">
                                <label for="attrKey">속성 추가 (Key)</label>
                                <input type="text" id="attrKey" name="attrKey" class="form-control" placeholder="예: userGrade" required>
                            </div>
                            <div class="form-group">
                                <label for="attrValue">속성 값 (Value)</label>
                                <input type="text" id="attrValue" name="attrValue" class="form-control" placeholder="예: VIP" required>
                            </div>
                            <button type="submit" class="btn btn-secondary" style="width: 100%;">속성 추가/변경</button>
                        </form>
                    </div>
                </div>
            </c:when>
            <c:otherwise>
                <!-- 세션이 생성되지 않은 경우 상태 화면 -->
                <div class="card" style="text-align: center; padding: 4rem 2rem;">
                    <div style="font-size: 3rem; margin-bottom: 1.5rem;">🔒</div>
                    <h3 style="margin-bottom: 0.5rem;">현재 활성화된 서버 세션이 없습니다.</h3>
                    <p style="color: var(--text-muted); margin-bottom: 2rem;">
                        무상태 상태입니다. 서버 측 세션을 생성하여 사용자의 식별 공간을 개설하십시오.
                    </p>
                    <form action="${pageContext.request.contextPath}/step02/session" method="post">
                        <input type="hidden" name="action" value="create">
                        <button type="submit" class="btn btn-primary" style="padding: 0.75rem 2.5rem;">신규 세션 생성</button>
                    </form>
                </div>
            </c:otherwise>
        </c:choose>

    </div>

</body>
</html>
