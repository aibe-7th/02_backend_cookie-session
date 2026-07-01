package com.example.cookiesession.step03;

import java.io.Serializable;

/**
 * 사용자 정보 모델 클래스 (Member)
 * - 세션 바인딩을 위해 직렬화(Serializable) 인터페이스 구현
 * - 사용자 식별 ID, 실명, 인가 역할(Role) 필드 관리
 */
public class Member implements Serializable {
    private static final long serialVersionUID = 1L;

    private String id;       // 사용자 로그인 아이디
    private String name;     // 사용자 한글 성명
    private String role;     // 인가용 역할 (ADMIN, USER)

    public Member() {}

    public Member(String id, String name, String role) {
        this.id = id;
        this.name = name;
        this.role = role;
    }

    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getRole() {
        return role;
    }

    public void setRole(String role) {
        this.role = role;
    }

    @Override
    public String toString() {
        return "Member{id='" + id + "', name='" + name + "', role='" + role + "'}";
    }
}
