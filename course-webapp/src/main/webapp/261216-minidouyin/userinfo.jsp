<%@ page import="com.minidouyin.bean.User" %>
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%!
    // JSP 声明：声明页面级方法
    String fmt(java.util.Date d) {
        return new java.text.SimpleDateFormat("yyyy-MM-dd HH:mm").format(d);
    }
%>
<html>
<head>
    <meta charset="UTF-8">
    <title>个人中心 - 极简抖音</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<div class="topbar">
    <div class="logo">极简<span>抖音</span></div>
    <div>
        <a href="index.jsp">返回首页</a>
        <a href="logout">退出登录</a>
    </div>
</div>
<div class="container">
    <div class="form-card">
        <h2>个人中心</h2>
        <!-- 从 session 中取出登录用户（JavaBean） -->
        <jsp:useBean id="loginUser" class="com.minidouyin.bean.User" scope="session" />
        <p>用户名：<jsp:getProperty name="loginUser" property="username" /></p>
        <p>昵称：<jsp:getProperty name="loginUser" property="nickname" /></p>
        <p>注册时间：<%= fmt(loginUser.getCreateTime()) %></p>
        <hr style="border-color:#3a3b47;">
        <p style="color:#999;font-size:13px;">演示 jsp:setProperty：提交后昵称会被改回页面显示（仅本次会话有效）</p>
        <form action="userinfo.jsp" method="post">
            <input type="text" name="nickname" placeholder="输入新昵称">
            <button type="submit">修改昵称</button>
        </form>
        <jsp:setProperty name="loginUser" property="nickname" param="nickname" />
    </div>
</div>
</body>
</html>
