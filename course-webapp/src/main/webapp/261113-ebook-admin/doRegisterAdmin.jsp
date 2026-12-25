<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%
    request.setCharacterEncoding("utf-8");

    String a_name = request.getParameter("a_name");
    String a_pass = request.getParameter("a_pass");
    String a_phone = request.getParameter("a_phone");

    a_name = (a_name == null) ? "" : a_name.trim();
    a_pass = (a_pass == null) ? "" : a_pass.trim();
    a_phone = (a_phone == null) ? "" : a_phone.trim();

    if (a_name.isEmpty() || a_pass.isEmpty()) {
        out.print("<h3>❌注册失败：账号和密码不能为空</h3>");
        out.print("<a href='registerAdmin.jsp'>返回注册</a> ");
        out.print("<a href='loginAdmin.jsp'>去登录</a>");
        return;
    }

    String url = "jdbc:mysql://localhost:3306/eBook?useUnicode=true&characterEncoding=utf8&serverTimezone=Asia/Shanghai&useSSL=false";
    String user = "YOUR_DB_USER";
    String password = "YOUR_DB_PASSWORD";

    Connection conn = null;
    PreparedStatement checkStmt = null;
    PreparedStatement insertStmt = null;
    ResultSet rs = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(url, user, password);

        // 1. 判断账号是否已经存在
        String checkSql = "select a_name from admin where a_name=?";
        checkStmt = conn.prepareStatement(checkSql);
        checkStmt.setString(1, a_name);
        rs = checkStmt.executeQuery();

        if (rs.next()) {
            out.print("<h3>❌注册失败：该管理员账号已存在！</h3>");
        } else {
            // 先关闭查重资源
            rs.close();
            rs = null;
            checkStmt.close();
            checkStmt = null;

            // 2. 插入新管理员
            String insertSql = "INSERT INTO admin(a_name, a_pass, a_phone) VALUES (?, ?, ?)";
            insertStmt = conn.prepareStatement(insertSql);
            insertStmt.setString(1, a_name);
            insertStmt.setString(2, a_pass);
            insertStmt.setString(3, a_phone);
            insertStmt.executeUpdate();

            out.print("<h3>✅注册成功！可以去登录了</h3>");
        }
    } catch (Exception e) {
        out.print("<h3>❌异常：" + e.getMessage() + "</h3>");
    } finally {
        if (rs != null) {
            try { rs.close(); } catch (Exception e) { }
        }
        if (checkStmt != null) {
            try { checkStmt.close(); } catch (Exception e) { }
        }
        if (insertStmt != null) {
            try { insertStmt.close(); } catch (Exception e) { }
        }
        if (conn != null) {
            try { conn.close(); } catch (Exception e) { }
        }
    }
%>
<br>
<a href="registerAdmin.jsp">重新注册</a>
<a href="loginAdmin.jsp">去登录</a>