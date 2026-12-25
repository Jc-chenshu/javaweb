<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>登录 - 极简抖音</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<div class="topbar">
    <div class="logo">极简<span>抖音</span></div>
</div>
<div class="container">
    <div class="form-card">
        <h2>登录</h2>
        <%-- EL 表达式显示错误提示 --%>
        <div class="msg">${msg}</div>
        <form action="login" method="post">
            <input type="text" name="username" placeholder="用户名" required>
            <input type="password" name="password" placeholder="密码" required>
            <button type="submit">登 录</button>
        </form>
        <div class="tip">还没有账号？<a href="register.jsp">立即注册</a></div>
    </div>
</div>
</body>
</html>
