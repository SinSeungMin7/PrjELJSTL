package net.el;

import java.io.Serializable;

// JavaBean은 보통 Serializable 인터페이스를 구현합니다.
public class UserBean implements Serializable {
    private String name;
    private int age;

    // 1. 기본 생성자 (필수)
    public UserBean() {}

    // 2. Getter / Setter 메서드 (필수)
    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public int getAge() {
        return age;
    }

    public void setAge(int age) {
        this.age = age;
    }
}