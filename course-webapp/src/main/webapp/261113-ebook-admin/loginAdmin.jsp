<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>管理员登录</title>
</head>
<body>
    <h3>管理员登录</h3>
    <form action="dologinAdmin.jsp" method="post">
        账号：<input type="text" name="a_name" required><br><br>
        密码：<input type="password" name="a_pass" required><br><br>
        <input type="submit" value="登录">
    </form>
    <br>
    <a href="registerAdmin.jsp">没有账号？去注册</a>
</body>
</html>