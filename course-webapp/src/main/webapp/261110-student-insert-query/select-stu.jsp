<%@ page language="java" import="java.util.*" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<html>
<head>
    <title>查询学生信息</title>
</head>
<body>
<%
    Class.forName("com.mysql.cj.jdbc.Driver");
    String strConn="jdbc:mysql://127.0.0.1:3306/student?useSSL=false&serverTimezone=Asia/Shanghai&allowPublicKeyRetrieval=true";
    String strUser="YOUR_DB_USER";
    String strPassword="YOUR_DB_PASSWORD";
    Connection conn=DriverManager.getConnection(strConn,strUser,strPassword);
    Statement stmt=conn.createStatement();
    String sql="select * from stuInfo";
    ResultSet rs=stmt.executeQuery(sql);
%>
<table border="1">
    <tr>
        <td>学号</td>
        <td>姓名</td>
        <td>性别</td>
        <td>年龄</td>
        <td>体重</td>
        <td>身高</td>
    </tr>
<%
    while(rs.next()){
%>
    <tr>
        <td><%=rs.getInt("id") %></td>
        <td><%=rs.getString("name") %></td>
        <td><%=rs.getString("sex") %></td>
        <td><%=rs.getInt("age") %></td>
        <td><%=rs.getFloat("weight") %></td>
        <td><%=rs.getFloat("height") %></td>
    </tr>
<%
    }
    if(rs!=null) rs.close();
    if(stmt!=null) stmt.close();
    if(conn!=null) conn.close();
%>
</table>
<br>
<a href="../index.jsp">返回添加页面</a>
</body>
</html>
