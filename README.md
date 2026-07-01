# 🍪 Cookie & Session Practice Project

[![Java](https://img.shields.io/badge/Java-17%2B-orange.svg)]()
[![Jakarta EE](https://img.shields.io/badge/Jakarta%20EE-10-blue.svg)]()
[![Servlet](https://img.shields.io/badge/Servlet-6.0-green.svg)]()

이 프로젝트는 웹 애플리케이션 개발에서 필수적인 **쿠키(Cookie)**와 **세션(Session)**을 통한 상태 유지 기법 및 간단한 **인증/인가** 메커니즘을 학습하기 위한 실습 저장소입니다.

---

## 📂 실습 구조 (Steps)

| 단계 | 실습 주제 | 주요 구현체 및 화면 |
| :--- | :--- | :--- |
| **Step 01** | **Cookie 관리** | `CookieCreate/View/DeleteServlet`, `cookieView.jsp` |
| **Step 02** | **Session 관리** | `SessionControllerServlet`, `sessionView.jsp` |
| **Step 03** | **인증 & 인가** | `Member`, `Login/Logout/Dashboard/AdminServlet` 등 |

---

## 🏃‍♂️ 빠른 시작 (Quick Start)

### 1. 빌드 및 패키징
프로젝트 루트 디렉토리에서 메이븐 래퍼를 사용하여 프로젝트를 패키징합니다.
```bash
./mvnw clean package
```

### 2. 웹 컨테이너 배포 및 실행
* 빌드된 `target/*.war` 파일을 Tomcat 등 서블릿 컨테이너에 배포하여 구동합니다.
* 브라우저에서 `http://localhost:8080/cookiesession` (로컬 컨텍스트 경로)으로 접속하여 학습을 진행합니다.

---

## 📖 학습 가이드
상세한 개념 설명 및 시퀀스 다이어그램(Mermaid)을 포함한 전체 실습 흐름은 **[EXERCISE.md](./EXERCISE.md)** 파일에 정리되어 있습니다.
