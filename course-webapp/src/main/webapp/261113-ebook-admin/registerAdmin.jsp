<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>管理员注册</title>
</head>
<body>
    <h3>管理员账号注册</h3>
    <form action="doRegisterAdmin.jsp" method="post">
        管理员账号：<input type="text" name="a_name" required><br><br>
        管理员密码：<input type="password" name="a_pass" required><br><br>
        联系电话：<input type="text" name="a_phone"><br><br>
        <input type="submit" value="注册">
    </form>
    <br>
    <a href="loginAdmin.jsp">去登录</a>
</body>
</html>