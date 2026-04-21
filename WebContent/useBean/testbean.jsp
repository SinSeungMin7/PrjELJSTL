<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>jsp:useBean 예제</title>
</head>
<body>

    <h2>1. Bean에 직접 값 설정하기</h2>
    <%-- 
        id: JSP에서 사용할 변수명
        class: 실제 Java Bean 클래스의 전체 경로(패키지 포함)
        scope: 빈의 생명주기 (page, request, session, application)
    --%>
    <jsp:useBean id="user" class="net.el.UserBean" scope="page" />
    <%-- net.el.UserBean  user = new net.el.UserBean(); --%> 

    <%-- setProperty: Bean의 setter 메서드를 호출하여 값을 설정함 --%>
    <jsp:setProperty name="user" property="name" value="홍길동" />
    <jsp:setProperty name="user" property="age" value="25" />

    <p>이름: <jsp:getProperty name="user" property="name" /></p>
    <p>나이: <jsp:getProperty name="user" property="age" /></p>

    <hr>

    <h2>2. 폼(Form) 데이터를 Bean에 자동으로 넣기</h2>
    <form action="testbean.jsp" method="post">
        이름: <input type="text" name="name"><br>
        나이: <input type="text" name="age"><br>
        <input type="submit" value="전송">
    </form>

    <%-- 
        property="*" 라고 쓰면, 
        request parameter의 이름과 Bean의 필드명이 일치할 때 자동으로 
        setter를 호출하여 값을 넣어줍니다. (매우 편리함!)
    --%>
    <jsp:useBean id="formUser" class="net.el.UserBean" scope="request" />
    <jsp:setProperty name="formUser" property="*" />

    <p>입력하신 이름: <jsp:getProperty name="formUser" property="name" /></p>
    <p>입력하신 나이: <jsp:getProperty name="formUser" property="age" /></p>

</body>
</html>







