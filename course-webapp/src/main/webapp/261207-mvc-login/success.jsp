<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ page import="java.util.Calendar" %>
<%--
    View 视图层：登录成功页
    1. 显示"欢迎回来，admin！"        —— 用户名由 LoginServlet 存入 request 域
    2. 按时段显示问候语                —— 扩展需求3
    3. 显示"你是第几位成功登录的人"     —— 扩展需求1
    4. 提供进入注册用户列表的入口       —— 扩展需求2
--%>
<%
    // ---------- 1. 取登录用户名 ----------
    String username = (String) request.getAttribute("username");
    if (username == null) {
        username = "";
    }

    // ---------- 2. 按时段问候（扩展需求3）----------
    // 6点前"夜深了"、12点前"早上好"、14点前"中午好"、18点前"下午好"、否则"晚上好"
    int hour = Calendar.getInstance().get(Calendar.HOUR_OF_DAY);
    String greeting;
    if (hour < 6) {
        greeting = "夜深了";
    } else if (hour < 12) {
        greeting = "早上好";
    } else if (hour < 14) {
        greeting = "中午好";
    } else if (hour < 18) {
        greeting = "下午好";
    } else {
        greeting = "晚上好";
    }

    // ---------- 3. 第几位成功登录（扩展需求1）----------
    Integer loginOrder = (Integer) request.getAttribute("loginOrder");
    boolean hasOrder = (loginOrder != null);

    // 转成中文数字，读起来更顺（1 → 一，12 → 十二）
    String orderText = "";
    if (hasOrder) {
        String[] digits = {"零", "一", "二", "三", "四", "五", "六", "七", "八", "九"};
        int n = loginOrder;
        if (n < 10) {
            orderText = digits[n];
        } else if (n < 20) {
            orderText = "十" + (n % 10 == 0 ? "" : digits[n % 10]);
        } else if (n < 100) {
            orderText = digits[n / 10] + "十" + (n % 10 == 0 ? "" : digits[n % 10]);
        } else {
            orderText = String.valueOf(n);
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>登录成功</title>
    <style>
        * { box-sizing: border-box; }
        body {
            margin: 0;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 30px 20px;
            background: linear-gradient(135deg, #eafaf1 0%, #f7f9fc 55%, #eef3fb 100%);
            font-family: "Microsoft YaHei", "PingFang SC", Arial, sans-serif;
            color: #23303f;
        }
        .card {
            width: 460px;
            background: #fff;
            border-radius: 16px;
            padding: 40px 38px 34px;
            text-align: center;
            box-shadow: 0 18px 45px rgba(35, 58, 94, .12);
            border: 1px solid #e6ecf5;
        }
        .icon {
            width: 64px; height: 64px;
            margin: 0 auto 16px;
            border-radius: 50%;
            background: #e7f7ee;
            color: #2aa96b;
            font-size: 34px;
            line-height: 64px;
            font-weight: 700;
        }
        h2 { margin: 0 0 8px; font-size: 22px; }

        /* 按时段问候 */
        .greeting {
            font-size: 15px;
            color: #5b6b7f;
            margin: 0 0 14px;
        }
        .greeting strong { color: #4a86e8; }

        /* 欢迎回来 */
        .welcome {
            font-size: 20px;
            color: #2aa96b;
            font-weight: 600;
            margin: 0 0 22px;
        }

        /* 第几位登录 */
        .order {
            background: linear-gradient(135deg, #f2f7ff 0%, #eaf3ff 100%);
            border: 1px dashed #bcd4f6;
            border-radius: 10px;
            padding: 16px 14px;
            margin: 0 0 24px;
        }
        .order .label {
            display: block;
            font-size: 12px;
            color: #7c8ea6;
            margin-bottom: 6px;
            letter-spacing: 1px;
        }
        .order .num {
            font-size: 26px;
            font-weight: 700;
            color: #4a86e8;
            line-height: 1.2;
        }
        .order .num small {
            font-size: 14px;
            font-weight: 400;
            color: #7c8ea6;
            margin-left: 4px;
        }

        /* 按钮区 */
        .actions { display: flex; flex-direction: column; gap: 10px; }
        a.btn {
            display: block;
            padding: 12px 0;
            border-radius: 9px;
            text-decoration: none;
            font-size: 15px;
            transition: background .18s, transform .12s;
        }
        a.btn:active { transform: scale(.99); }
        a.btn.primary { background: #4a86e8; color: #fff; }
        a.btn.primary:hover { background: #3a72cf; }
        a.btn.ghost {
            background: #f2f6fd;
            color: #4a6180;
        }
        a.btn.ghost:hover { background: #e6eefb; }
    </style>
</head>
<body>

<div class="card">
    <div class="icon">&#10003;</div>
    <h2>登录成功</h2>

    <%-- 扩展需求3：按时段问候 --%>
    <p class="greeting"><%= greeting %>，现在 <strong><%= hour %>:00</strong> 左右</p>

    <%-- 基础题要求：欢迎回来，admin！ --%>
    <p class="welcome">欢迎回来，<%= username %>！</p>

    <%-- 扩展需求1：你是第几位成功登录的人 --%>
    <% if (hasOrder) { %>
    <div class="order">
        <span class="label">登 录 排 行 榜</span>
        <div class="num">
            你是第 <%= orderText %> 位成功登录的人
            <small>（累计 <%= loginOrder %> 次）</small>
        </div>
    </div>
    <% } %>

    <div class="actions">
        <%-- 扩展需求2：进入注册用户列表 --%>
        <a class="btn primary" href="${pageContext.request.contextPath}/261207-mvc-login/list.jsp">查看注册用户列表</a>
        <a class="btn ghost" href="${pageContext.request.contextPath}/261207-mvc-login/login.jsp">退出登录</a>
    </div>
</div>

</body>
</html>
