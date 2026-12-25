<%@ page contentType="text/html;charset=UTF-8" language="java" import="java.sql.*" %>
<%
    // ============================================================
    // TODO 1：登录验证
    String loginName = (String) session.getAttribute("loginName");
    if (loginName == null) {
        response.sendRedirect("loginAdmin.jsp");
        return;
    }

    Connection conn = null;
    PreparedStatement pstmt = null;
    ResultSet rs = null;
%>
<html>
<head>
    <title>eBook 网上书店首页</title>
    <style>
        * { margin: 0; padding: 0; }
        /* 顶部导航栏 */
        .topbar { background: #333; color: #fff; padding: 12px 20px; }
        .topbar a { color: #fff; text-decoration: none; margin-left: 15px; }
        /* 轮播图区域 */
        .banner { width: 800px; height: 300px; position: relative; margin: 20px auto; overflow: hidden; }
        .slide { width: 100%; height: 100%; display: none; }
        .slide.active { display: block; }
        .slide img { width: 100%; height: 100%; object-fit: cover; }
        .btn { position: absolute; top: 50%; transform: translateY(-50%);
               background: rgba(0,0,0,.4); color: #fff; border: none;
               font-size: 24px; padding: 8px 14px; cursor: pointer; }
        .prev { left: 0; }  .next { right: 0; }
    </style>
</head>
<body>

<!-- 顶部导航 -->
<div class="topbar">
    eBook 网上书店
    <span style="float:right">
        欢迎，<%= loginName %>
        <a href="logout.jsp">退出登录</a>
    </span>
</div>

<!-- 轮播图 -->
<div class="banner">
<%
    // ============================================================
    // TODO 2：连接数据库并查询轮播图
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        String url = "jdbc:mysql://localhost:3306/eBook?useUnicode=true&characterEncoding=utf8&serverTimezone=Asia/Shanghai&useSSL=false";
        String strUser = "YOUR_DB_USER";
        String strPassword = "YOUR_DB_PASSWORD";

        conn = DriverManager.getConnection(url, strUser, strPassword);

        String sql = "select link_url, img_path, title from banner where status=1 order by sort asc";
        pstmt = conn.prepareStatement(sql);
        rs = pstmt.executeQuery();

        // ============================================================
        // TODO 3：用 while 循环遍历 rs，输出轮播图 HTML
        boolean isFirst = true;
        while (rs.next()) {
            String link_url = rs.getString("link_url");
            String img_path = rs.getString("img_path");
            String title = rs.getString("title");

            if (link_url == null || link_url.trim().isEmpty()) {
                link_url = "#";
            }
%>
    <div class="slide <%= isFirst ? "active" : "" %>">
        <a href="<%= link_url %>">
            <img src="<%= request.getContextPath() %>/<%= img_path %>" alt="<%= title %>">
        </a>
    </div>
<%
            isFirst = false;
        }
    } catch (Exception e) {
        out.print("<div style='color:red;text-align:center;margin:20px;'>轮播图加载异常：" + e.getMessage() + "</div>");
    } finally {
        if (rs != null) {
            try { rs.close(); } catch (Exception e) { }
        }
        if (pstmt != null) {
            try { pstmt.close(); } catch (Exception e) { }
        }
        if (conn != null) {
            try { conn.close(); } catch (Exception e) { }
        }
    }
%>
    <button class="btn prev" onclick="change(-1)">❮</button>
    <button class="btn next" onclick="change(1)">❯</button>
</div>

<script>
    var slides = document.getElementsByClassName("slide");
    var index = 0;

    function show(n) {
        if (slides.length === 0) {
            return;
        }
        if (n >= slides.length) n = 0;
        if (n < 0) n = slides.length - 1;
        index = n;
        for (var k = 0; k < slides.length; k++) {
            slides[k].classList.remove("active");
        }
        slides[index].classList.add("active");
    }

    function change(step) {
        show(index + step);
    }

    if (slides.length > 1) {
        setInterval(function () {
            change(1);
        }, 3000);
    }
</script>

</body>
</html>