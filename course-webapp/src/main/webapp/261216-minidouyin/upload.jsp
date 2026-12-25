<%@ page import="com.minidouyin.bean.User" %>
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%
    // 登录检查
    User loginUser = (User) session.getAttribute("loginUser");
    if (loginUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>发布视频 - 极简抖音</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<div class="topbar">
    <div class="logo">极简<span>抖音</span></div>
    <div>
        <span>你好，<%= loginUser.getNickname() %></span>
        <a href="index.jsp">返回首页</a>
    </div>
</div>
<div class="container">
    <div class="form-card">
        <h2>发布视频</h2>
        <div class="msg">${msg}</div>
        <!-- enctype 必须是 multipart/form-data，否则收不到文件 -->
        <form action="upload" method="post" enctype="multipart/form-data">
            <input type="text" name="title" placeholder="给视频起个标题" required>
            <input type="file" name="video" accept="video/*" required>
            <button type="submit">发 布</button>
        </form>
    </div>
</div>
</body>
</html>
