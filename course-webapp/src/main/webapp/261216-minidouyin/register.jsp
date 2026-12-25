<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>注册 - 极简抖音</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<div class="topbar">
    <div class="logo">极简<span>抖音</span></div>
</div>
<div class="container">
    <div class="form-card">
        <h2>注册新账号</h2>
        <div class="msg">${msg}</div>
        <form action="register" method="post">
            <input type="text" name="username" placeholder="用户名" required>
            <input type="password" name="password" placeholder="密码" required>
            <input type="text" name="nickname" placeholder="昵称" required>
            <button type="submit">注 册</button>
        </form>
        <div class="tip">已有账号？<a href="login.jsp">去登录</a></div>
    </div>
</div>
</body>
</html>
