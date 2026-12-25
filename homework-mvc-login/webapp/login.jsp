<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" isELIgnored="false" %>
<%--
    View 视图层：登录页面
    表单提交到 LoginServlet（POST）
--%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>用户登录</title>
    <style>
        * { box-sizing: border-box; }
        body {
            margin: 0;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            background: linear-gradient(135deg, #e8f0ff 0%, #f7f9fc 60%, #eaf6f3 100%);
            font-family: "Microsoft YaHei", "PingFang SC", Arial, sans-serif;
            color: #23303f;
        }
        .card {
            width: 380px;
            background: #ffffff;
            border-radius: 14px;
            padding: 34px 32px 28px;
            box-shadow: 0 18px 45px rgba(35, 58, 94, .12);
            border: 1px solid #e6ecf5;
        }
        .card h2 {
            margin: 0 0 6px;
            font-size: 22px;
            text-align: center;
        }
        .card p.sub {
            margin: 0 0 24px;
            text-align: center;
            font-size: 13px;
            color: #8b9aad;
        }
        label {
            display: block;
            font-size: 13px;
            color: #5b6b7f;
            margin: 0 0 6px;
        }
        input[type="text"], input[type="password"] {
            width: 100%;
            height: 42px;
            padding: 0 12px;
            margin-bottom: 16px;
            font-size: 14px;
            border: 1px solid #d6dfeb;
            border-radius: 8px;
            outline: none;
            transition: border-color .18s, box-shadow .18s;
        }
        input[type="text"]:focus, input[type="password"]:focus {
            border-color: #4a86e8;
            box-shadow: 0 0 0 3px rgba(74, 134, 232, .15);
        }
        input[type="submit"] {
            width: 100%;
            height: 44px;
            border: none;
            border-radius: 8px;
            background: #4a86e8;
            color: #fff;
            font-size: 15px;
            letter-spacing: 2px;
            cursor: pointer;
            transition: background .18s;
        }
        input[type="submit"]:hover { background: #3a72cf; }
        .tip {
            margin-top: 18px;
            font-size: 12px;
            color: #97a6ba;
            text-align: center;
            line-height: 1.7;
        }
    </style>
</head>
<body>

<div class="card">
    <h2>用户登录</h2>
    <p class="sub">MVC 模式示例 · 第八章</p>

    <form action="${pageContext.request.contextPath}/LoginServlet" method="post" autocomplete="off">
        <label for="username">用户名</label>
        <input type="text" id="username" name="username" placeholder="请输入用户名" required>

        <label for="password">密码</label>
        <input type="password" id="password" name="password" placeholder="请输入密码" required>

        <input type="submit" value="登 录">
    </form>

    <div class="tip">
        测试账号：admin / 123456<br>
        数据来源：jsp_course.user 表
    </div>
</div>

</body>
</html>
