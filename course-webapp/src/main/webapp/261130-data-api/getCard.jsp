<%@ page contentType="application/json;charset=utf-8" %>
<%@ page import="java.sql.*" %>
<%
    Connection conn = null;
    Statement stmt = null;
    ResultSet rs = null;
    StringBuilder json = new StringBuilder("[");
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        String url = "jdbc:mysql://localhost:3306/grid_db?useSSL=false&serverTimezone=Asia/Shanghai&allowPublicKeyRetrieval=true";
        conn = DriverManager.getConnection(url, "YOUR_DB_USER", "YOUR_DB_PASSWORD");
        stmt = conn.createStatement();
        rs = stmt.executeQuery("select * from grid_card order by id");

        boolean first = true;
        while (rs.next()) {
            if (!first) json.append(",");
            first = false;

            String title  = esc(rs.getString("title"));
            String unit   = esc(rs.getString("unit"));
            String yoy    = esc(rs.getString("yoy"));
            String mom    = esc(rs.getString("mom"));
            String trend  = esc(rs.getString("trend"));
            String detail = esc(rs.getString("detail"));

            json.append("{")
                .append("\"id\":").append(rs.getInt("id")).append(",")
                .append("\"title\":\"").append(title).append("\",")
                .append("\"value\":").append(rs.getBigDecimal("value")).append(",")
                .append("\"unit\":\"").append(unit).append("\",")
                .append("\"yoy\":\"").append(yoy).append("\",")
                .append("\"mom\":\"").append(mom).append("\",")
                .append("\"trend\":\"").append(trend).append("\",")
                .append("\"detail\":\"").append(detail).append("\"")
                .append("}");
        }
    } catch (Exception e) {
        e.printStackTrace();
        json = new StringBuilder("[{\"error\":\"").append(esc(e.getMessage())).append("\"}]");
    } finally {
        if (rs != null) rs.close();
        if (stmt != null) rs.close();
        if (conn != null) conn.close();
    }
    json.append("]");
    out.print(json);
%>

<%!
    // 转义 JSON 字符串里的特殊字符，避免拼出来的 JSON 非法
    String esc(String s) {
        if (s == null) return "";
        StringBuilder sb = new StringBuilder();
        for (char c : s.toCharArray()) {
            switch (c) {
                case '"':  sb.append("\\\""); break;
                case '\\': sb.append("\\\\"); break;
                case '\n': sb.append("\\n"); break;
                case '\r': sb.append("\\r"); break;
                case '\t': sb.append("\\t"); break;
                default:   sb.append(c);
            }
        }
        return sb.toString();
    }
%>
