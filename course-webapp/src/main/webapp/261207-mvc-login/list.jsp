<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%--
    View 视图层：注册用户列表页
    需求2：以表格形式显示 user 表中所有注册用户的编号、用户名、昵称
--%>
<%
    // ---------- 数据库连接参数（与老师给的保持一致） ----------
    String url = "jdbc:mysql://localhost:3306/jsp_course?useUnicode=true&"
            + "characterEncoding=utf8&serverTimezone=Asia/Shanghai&allowPublicKeyRetrieval=true";
    String dbUser = "YOUR_DB_USER";
    String dbPassword = "YOUR_DB_PASSWORD";

    // 封装每行数据
    List<String[]> userList = new ArrayList<String[]>();
    String errorMsg = null;

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(url, dbUser, dbPassword);

        // user 是 MySQL 关键字，必须加反引号
        String sql = "SELECT id, username, nickname FROM `user` ORDER BY id";
        ps = conn.prepareStatement(sql);
        rs = ps.executeQuery();

        while (rs.next()) {
            String nickname = rs.getString("nickname");
            userList.add(new String[]{
                    String.valueOf(rs.getInt("id")),
                    rs.getString("username"),
                    (nickname == null ? "" : nickname)
            });
        }
    } catch (Exception e) {
        errorMsg = e.getMessage();
    } finally {
        if (rs != null) { try { rs.close(); } catch (Exception ignored) { } }
        if (ps != null) { try { ps.close(); } catch (Exception ignored) { } }
        if (conn != null) { try { conn.close(); } catch (Exception ignored) { } }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>注册用户列表</title>
    <style>
        body {
            margin: 0;
            min-height: 100vh;
            padding: 40px 20px;
            background: linear-gradient(135deg, #eef3fb 0%, #f7f9fc 60%, #eaf6f3 100%);
            font-family: "Microsoft YaHei", "PingFang SC", Arial, sans-serif;
            color: #23303f;
            box-sizing: border-box;
        }
        .wrap {
            max-width: 760px;
            margin: 0 auto;
            background: #fff;
            border-radius: 14px;
            padding: 32px 36px 36px;
            box-shadow: 0 18px 45px rgba(35, 58, 94, .12);
            border: 1px solid #e6ecf5;
        }
        .head {
            display: flex;
            align-items: baseline;
            justify-content: space-between;
            margin-bottom: 6px;
        }
        h2 { margin: 0; font-size: 22px; }
        .count {
            font-size: 13px;
            color: #8b9aad;
        }
        .sub {
            margin: 0 0 22px;
            font-size: 13px;
            color: #8b9aad;
            border-bottom: 1px solid #eef2f8;
            padding-bottom: 16px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            font-size: 14px;
        }
        thead th {
            background: #f2f6fd;
            color: #4a6180;
            font-weight: 600;
            padding: 12px 14px;
            text-align: left;
            border-bottom: 2px solid #dde7f5;
            white-space: nowrap;
        }
        tbody td {
            padding: 12px 14px;
            border-bottom: 1px solid #eef2f8;
        }
        tbody tr:hover { background: #f8fbff; }
        tbody tr:last-child td { border-bottom: none; }
        .id-cell { color: #8b9aad; width: 90px; }
        .name-cell { font-weight: 600; color: #23303f; }
        .nick-cell { color: #4a86e8; }
        .empty, .error {
            padding: 26px;
            text-align: center;
            font-size: 14px;
            color: #8b9aad;
            background: #f8fafd;
            border-radius: 8px;
        }
        .error { color: #e05252; background: #fdf3f3; }
        .foot {
            margin-top: 24px;
            display: flex;
            gap: 12px;
        }
        a.btn {
            display: inline-block;
            padding: 10px 22px;
            border-radius: 8px;
            background: #4a86e8;
            color: #fff;
            text-decoration: none;
            font-size: 14px;
        }
        a.btn:hover { background: #3a72cf; }
        a.btn.ghost {
            background: #f2f6fd;
            color: #4a6180;
        }
        a.btn.ghost:hover { background: #e6eefb; }
    </style>
</head>
<body>

<div class="wrap">
    <div class="head">
        <h2>注册用户列表</h2>
        <span class="count">共 <%= userList.size() %> 位用户</span>
    </div>
    <p class="sub">数据来源：jsp_course.user 表</p>

    <% if (errorMsg != null) { %>
        <div class="error">数据加载失败：<%= errorMsg %></div>
    <% } else if (userList.isEmpty()) { %>
        <div class="empty">暂无注册用户</div>
    <% } else { %>
        <table>
            <thead>
                <tr>
                    <th>编号</th>
                    <th>用户名</th>
                    <th>昵称</th>
                </tr>
            </thead>
            <tbody>
                <% for (String[] u : userList) { %>
                <tr>
                    <td class="id-cell"><%= u[0] %></td>
                    <td class="name-cell"><%= u[1] %></td>
                    <td class="nick-cell"><%= u[2] %></td>
                </tr>
                <% } %>
            </tbody>
        </table>
    <% } %>

    <div class="foot">
        <a class="btn ghost" href="${pageContext.request.contextPath}/261207-mvc-login/success.jsp">返回欢迎页</a>
        <a class="btn" href="${pageContext.request.contextPath}/261207-mvc-login/login.jsp">返回登录页</a>
    </div>
</div>

</body>
</html>
