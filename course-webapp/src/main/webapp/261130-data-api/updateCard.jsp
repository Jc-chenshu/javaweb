<%@ page contentType="application/json;charset=utf-8" %>
<%@ page import="java.sql.*" %>
<%
    request.setCharacterEncoding("UTF-8");

    int id      = Integer.parseInt(request.getParameter("id"));
    String title = request.getParameter("title");
    double value = Double.parseDouble(request.getParameter("value"));
    String unit  = request.getParameter("unit");
    String yoy   = request.getParameter("yoy");
    String mom   = request.getParameter("mom");
    String trend = request.getParameter("trend");
    String detail = request.getParameter("detail");

    Connection conn = null;
    PreparedStatement ps = null;
    int res = 0;
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        String url = "jdbc:mysql://localhost:3306/grid_db?useSSL=false&serverTimezone=Asia/Shanghai&allowPublicKeyRetrieval=true";
        conn = DriverManager.getConnection(url, "YOUR_DB_USER", "YOUR_DB_PASSWORD");
        String sql = "update grid_card set title=?,value=?,unit=?,yoy=?,mom=?,trend=?,detail=? where id=?";
        ps = conn.prepareStatement(sql);
        ps.setString(1, title);
        ps.setDouble(2, value);
        ps.setString(3, unit);
        ps.setString(4, yoy);
        ps.setString(5, mom);
        ps.setString(6, trend);
        ps.setString(7, detail);
        ps.setInt(8, id);
        res = ps.executeUpdate();
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        if (ps != null) ps.close();
        if (conn != null) conn.close();
    }

    out.print("{\"success\":" + (res > 0 ? "true" : "false") + "}");
%>
