<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>ebook注册</title>
</head>
<body>
    <h3>用户注册</h3>
    <form action="doregister.jsp" method="post">
        账号：<input type="text" name="name" required><br><br>
        密码：<input type="password" name="password" required><br><br>
        手机号：<input type="text" name="phone"><br><br>
        <input type="submit" value="注册">
    </form>
</body>
</html>
