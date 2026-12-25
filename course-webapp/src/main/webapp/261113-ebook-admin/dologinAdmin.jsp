<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%
    request.setCharacterEncoding("utf-8");

    String a_name = request.getParameter("a_name");
    String a_pass = request.getParameter("a_pass");

    a_name = (a_name == null) ? "" : a_name.trim();
    a_pass = (a_pass == null) ? "" : a_pass.trim();

    if (a_name.isEmpty() || a_pass.isEmpty()) {
        out.print("账号或密码不能为空 <a href='loginAdmin.jsp'>返回登录</a>");
        return;
    }

    String url = "jdbc:mysql://localhost:3306/eBook?useUnicode=true&characterEncoding=utf8&serverTimezone=Asia/Shanghai&useSSL=false";
    String user = "YOUR_DB_USER";
    String password = "YOUR_DB_PASSWORD";

    Connection conn = null;
    PreparedStatement pstmt = null;
    ResultSet rs = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(url, user, password);

        String sql = "select * from admin where a_name=? and a_pass=?";
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, a_name);
        pstmt.setString(2, a_pass);
        rs = pstmt.executeQuery();

        if (rs.next()) {
            session.setAttribute("loginName", a_name);
            response.sendRedirect("welcome.jsp");
            return;
        } else {
            out.print("账号密码错误 <a href='loginAdmin.jsp'>返回登录</a>");
        }
    } catch (Exception e) {
        out.print("登录异常，请检查数据库配置。<br>");
        out.print("错误信息：" + e.getMessage());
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