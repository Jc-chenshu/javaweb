<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.Connection" %>
<%@ page import="java.sql.DriverManager" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="java.sql.Statement" %>
<html>
<head>
    <meta charset="UTF-8">
    <title>学生列表</title>
    <style>
        table{border-collapse: collapse; width: 600px;}
        td,th{border:1px solid #333; padding:6px; text-align:center;}
    </style>
</head>
<body>
<%
    Class.forName("com.mysql.cj.jdbc.Driver");
    String url = "jdbc:mysql://localhost:3306/school?useSSL=false&serverTimezone=Asia/Shanghai&allowPublicKeyRetrieval=true";
    String user = "YOUR_DB_USER";
    String pwd = "YOUR_DB_PASSWORD";
    Connection conn = DriverManager.getConnection(url,user,pwd);
    Statement stmt = conn.createStatement();
    String sql = "select * from student";
    ResultSet rs = stmt.executeQuery(sql);
%>
<h3>学生信息表</h3>
<table>
    <tr>
        <th>学号id</th>
        <th>姓名</th>
        <th>性别</th>
        <th>年龄</th>
        <th>成绩</th>
        <th>生日</th>
        <th>班级</th>
    </tr>
    <% while(rs.next()){ %>
    <tr>
        <td><%=rs.getInt("id")%></td>
        <td><%=rs.getString("name")%></td>
        <td><%=rs.getString("sex")%></td>
        <td><%=rs.getInt("age")%></td>
        <td><%=rs.getDouble("score")%></td>
        <td><%=rs.getDate("birth")%></td>
        <td><%=rs.getString("cls")%></td>
    </tr>
    <% }
    rs.close();
    stmt.close();
    conn.close();
    %>
</table>
</body>
</html>
