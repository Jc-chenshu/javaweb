<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" isELIgnored="false" %>
<%--
    View 视图层：登录失败页
    错误信息由 LoginServlet 存入 request 域（msg）后转发过来
--%>
<%
    String msg = (String) request.getAttribute("msg");
    if (msg == null || msg.trim().isEmpty()) {
        msg = "用户名或密码错误";
    }
    String detail = (String) request.getAttribute("detail");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>登录失败</title>
    <style>
        body {
            margin: 0;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            background: linear-gradient(135deg, #fdeeee 0%, #f7f9fc 70%);
            font-family: "Microsoft YaHei", "PingFang SC", Arial, sans-serif;
            color: #23303f;
        }
        .card {
            width: 420px;
            background: #fff;
            border-radius: 14px;
            padding: 40px 36px;
            text-align: center;
            box-shadow: 0 18px 45px rgba(35, 58, 94, .12);
            border: 1px solid #e6ecf5;
        }
        .icon {
            width: 64px; height: 64px;
            margin: 0 auto 18px;
            border-radius: 50%;
            background: #fdecec;
            color: #e05252;
            font-size: 34px;
            line-height: 64px;
            font-weight: 700;
        }
        h2 { margin: 0 0 10px; font-size: 22px; }
        .msg { font-size: 16px; color: #e05252; margin: 0 0 8px; }
        .detail {
            font-size: 12px;
            color: #98a6b8;
            background: #f7f9fc;
            border-radius: 6px;
            padding: 10px;
            margin: 0 0 22px;
            text-align: left;
            word-break: break-all;
        }
        a.back {
            display: inline-block;
            padding: 10px 26px;
            border-radius: 8px;
            background: #4a86e8;
            color: #fff;
            text-decoration: none;
            font-size: 14px;
        }
        a.back:hover { background: #3a72cf; }
    </style>
</head>
<body>

<div class="card">
    <div class="icon">!</div>
    <h2>登录失败</h2>
    <p class="msg"><%= msg %></p>
    <% if (detail != null) { %>
    <p class="detail">异常详情：<%= detail %></p>
    <% } %>
    <a class="back" href="${pageContext.request.contextPath}/261207-mvc-login/login.jsp">返回登录页</a>
</div>

</body>
</html>
