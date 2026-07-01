# 쿠키와 세션을 활용한 상태 관리 및 인증 실습 가이드

이 실습 프로젝트는 HTTP 프로토콜의 무상태성(Stateless)을 극복하고, 클라이언트의 상태를 유지하기 위해 사용되는 **쿠키(Cookie)** 및 **세션(Session)** 의 작동 원리를 배우고, 이를 기반으로 간단한 **인증(Authentication) 및 인가(Authorization)** 를 구현해 보는 실습입니다.

---

## 📌 주요 개념 이해하기

### 1. HTTP 프로토콜의 무상태성 (Stateless)
* HTTP 프로토콜은 요청을 보내고 응답을 받으면 연결을 바로 끊어버리는 비연결성(Connectionless)과 상태를 저장하지 않는 **무상태성(Stateless)** 을 가집니다.
* 즉, 서버는 방금 요청을 보낸 사용자가 이전 요청을 보냈던 사용자와 동일인물인지 구별하지 못합니다.
* 이러한 웹의 한계를 극복하고 상태를 유지하기 위해 **쿠키** 및 **세션** 기술이 사용됩니다.

### 2. 쿠키 vs 세션 비교
쿠키와 세션의 핵심적인 차이점을 표로 확인하면 다음과 같습니다.

| 비교 항목 | 쿠키 (Cookie) | 세션 (Session) |
| :--- | :--- | :--- |
| **저장 위치** | 클라이언트 (웹 브라우저) | 서버 (웹 애플리케이션 메모리 등) |
| **저장 형식** | Text (Key-Value 문자열) | Object (Java 객체 등 모든 타입) |
| **보안성** | 낮음 (클라이언트에 평문 노출 및 위변조 가능) | 높음 (서버 내부 저장소에 안전하게 보관) |
| **속도** | 빠름 (조회 요청 시 별도 서버 탐색 불필요) | 쿠키 대비 느림 (서버 메모리 조회 탐색 비용 필요) |
| **만료 시점** | 생성 시 설정한 만료 기간까지 유지 (브라우저 종료 후에도 유지 가능) | 브라우저 종료 시점 또는 지정된 세션 타임아웃 시간까지 |
| **주요 용도** | 장바구니, 오늘 하루 팝업 닫기, 테마 설정 등 | 로그인 정보(인증 상태), 사용자 역할(인가 정보) 등 중요 데이터 |

---

## 🔄 작동 원리 다이어그램

### 1. 쿠키(Cookie) 동작 메커니즘
쿠키는 서버에서 브라우저로 발급하고, 브라우저가 매 요청마다 자동으로 서버로 전송하는 흐름을 가집니다.

```mermaid
sequenceDiagram
    autonumber
    actor Browser as 브라우저 (클라이언트)
    participant Server as 서버 (Servlet)

    Browser->>Server: 1. 첫 방문 요청 (예: 쿠키 생성 요청)
    Note over Server: 쿠키 객체 생성<br/>new Cookie("theme", "dark")
    Server-->>Browser: 2. 응답 (HTTP 헤더: Set-Cookie: theme=dark)
    Note over Browser: 로컬 쿠키 저장소에<br/>theme=dark 값 보관
    Browser->>Server: 3. 다음 요청 (HTTP 헤더: Cookie: theme=dark 자동 동봉)
    Note over Server: request.getCookies()로<br/>쿠키 값을 읽어와 로직에 반영
    Server-->>Browser: 4. 쿠키 값이 적용된 개인화 화면 응답
```

---

### 2. 세션(Session) 동작 메커니즘
세션은 유일한 식별키인 `JSESSIONID` 쿠키를 매개체로 동작하며, 실제 정보는 안전하게 서버 내부 메모리에서 식별됩니다.

```mermaid
sequenceDiagram
    autonumber
    actor Browser as 브라우저 (클라이언트)
    participant Server as 서버 (Servlet)

    Browser->>Server: 1. 최초 요청 (보낸 쿠키에 JSESSIONID 없음)
    Note over Server: 신규 세션 공간 개설<br/>유일한 식별키 발급 (JSESSIONID=XYZ)
    Server-->>Browser: 2. 응답 (HTTP 헤더: Set-Cookie: JSESSIONID=XYZ)
    Note over Browser: 브라우저에 식별키(XYZ) 보관<br/>(사용자 정보 노출 없음)
    Browser->>Server: 3. 다음 요청 (HTTP 헤더: Cookie: JSESSIONID=XYZ 자동 동봉)
    Note over Server: 전달받은 XYZ 키로<br/>세션 저장소에서 세션 매핑 수행
    Server-->>Browser: 4. 매핑된 사용자 정보를 활용하여 화면 응답
```

---

## 🏃‍♂️ 실습 단계 및 학습 포인트

### 1️⃣ Step 01: 쿠키(Cookie) 관리 실습
브라우저에 데이터를 직접 저장해보고 쿠키의 라이프사이클을 이해합니다.
* **관련 서블릿/JSP**: `step01` 패키지 및 JSP 파일
* **실습 순서**:
  1. 메인 홈 화면에서 **Step 01** 링크로 이동합니다.
  2. 쿠키 생성 폼에 원하는 이름(Name)과 값(Value)을 입력하여 등록합니다.
  3. 개발자 도구(`F12` -> `Application` -> `Cookies` -> 현재 도메인)를 열어 실제 추가된 쿠키 정보를 확인합니다.
  4. 쿠키 조회 목록에서 특정 쿠키를 지워본 뒤 브라우저 개발자 도구에서도 해당 쿠키가 즉각 지워졌는지 확인합니다.

### 2️⃣ Step 02: 세션(Session) 관리 실습
서버의 메모리를 활용하여 브라우저 독립적으로 데이터를 바인딩하고 활용해봅니다.
* **관련 서블릿/JSP**: `step02` 패키지 및 JSP 파일
* **실습 순서**:
  1. 메인 홈 화면에서 **Step 02** 링크로 이동합니다.
  2. 세션 속성(Attribute)에 Key와 Value를 바인딩합니다.
  3. 개발자 도구의 `Cookies` 탭을 확인합니다. 세션에 저장한 실제 데이터는 보이지 않고, 서버가 매핑을 위해 자동으로 발급한 `JSESSIONID` 쿠키 하나만 유지되는 것을 확인합니다.
  4. 세션을 완전히 만료(Invalidate)시켜 서버 메모리에서 세션 데이터가 완전히 사라지는 모습을 관찰합니다.

### 3️⃣ Step 03: 로그인 인증 및 권한 인가 실습
쿠키와 세션을 조합하여 회원 등급 기반의 보호 구역 접근 제어를 실습합니다.
* **관련 서블릿/JSP**: `step03` 패키지 및 JSP 파일
* **테스트 계정 정보**:

| 아이디 (ID) | 비밀번호 (PW) | 회원 등급 (Role) | 설명 |
| :--- | :--- | :--- | :--- |
| **user** | 1234 | `USER` | 일반 회원 |
| **admin** | 1234 | `ADMIN` | 관리자 |

#### 🔑 인증 & 인가 체크 흐름도
```mermaid
flowchart TD
    Start([사용자 요청]) --> CheckSession{세션 존재 &<br/>로그인 유저 객체 정보 있음?}
    CheckSession -- "1. 미인증 (loginUser == null)" --> RedirectLogin[로그인 화면으로 강제 이동<br/>/step03/login?error=unauthorized]
    CheckSession -- "2. 인증됨 (loginUser 있음)" --> IsAdminPage{요청한 페이지가<br/>관리자 보호구역인가?}
    
    IsAdminPage -- "아니오 (일반 Dashboard)" --> ViewUser[일반 대시보드 뷰 제공]
    IsAdminPage -- "예 (Admin Page)" --> CheckAdminRole{사용자 등급 권한이<br/>ADMIN인가?}
    
    CheckAdminRole -- "아니오 (USER 등급)" --> RedirectUnauthorized[권한 없음 페이지로 강제 이동<br/>/step03/unauthorized]
    CheckAdminRole -- "예 (ADMIN 등급)" --> ViewAdmin[관리자 뷰 제공]
```

* **실습 순서**:
  1. 메인 홈 화면에서 **Step 03** 링크로 이동합니다.
  2. **일반 사용자** 계정(`user`/`1234`)으로 로그인해봅니다.
  3. 일반 사용자용 보호 구역인 **Dashboard**는 정상 접근이 되지만, 관리자용 **Admin Page**를 클릭하거나 직접 주소(`/step03/admin/dashboard`)를 입력하여 진입을 시도할 때 권한 없음(`unauthorized`) 페이지로 강제 차단(인가 검증)되는지 확인합니다.
  4. 로그아웃한 상태 또는 로그인하지 않은 상태에서 대시보드나 관리자 페이지에 접근하려고 할 때 로그인 화면으로 리다이렉트(인증 검증) 되는지 확인합니다.

---

## 🛠 실행 방법
1. 프로젝트 루트 폴더에서 Maven 명령어로 패키징 및 실행합니다:
   ```bash
   ./mvnw clean package
   ```
2. 로컬 서블릿 컨테이너(예: Tomcat)에 배포하여 실행 후 브라우저에서 `http://localhost:8080/cookiesession` (포트 및 컨텍스트 경로는 로컬 설정에 따름)으로 접속하여 실습을 진행합니다.
