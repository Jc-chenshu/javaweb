<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<html>
<head>
    <title>学生信息表</title>
    <style>
        table{border-collapse: collapse;width: 600px;}
        th,td{border:1px solid #999;padding:6px;text-align:center;}
        th{background:#f5f5f5;}
    </style>
</head>
<body>
<h3>学生信息列表</h3>
<%
    // 修复：characterEncoding=UTF‑8，不要写utf8mb4
    String url = "jdbc:mysql://localhost:3306/student?useSSL=false&serverTimezone=Asia/Shanghai&characterEncoding=UTF-8&allowPublicKeyRetrieval=true";
    String user = "YOUR_DB_USER";
    String pwd = "YOUR_DB_PASSWORD";  // 这里改成你自己MySQL的密码

    Connection conn = null;
    Statement stmt = null;
    ResultSet rs = null;
    try{
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(url,user,pwd);
        stmt = conn.createStatement();
        String sql = "SELECT * FROM stu_info";
        rs = stmt.executeQuery(sql);
%>
<table>
    <tr>
        <th>学号</th>
        <th>姓名</th>
        <th>性别</th>
        <th>年龄</th>
        <th>体重(kg)</th>
        <th>身高(cm)</th>
    </tr>
<%
        while(rs.next()){
%>
    <tr>
        <td><%=rs.getInt("id")%></td>
        <td><%=rs.getString("name")%></td>
        <td><%=rs.getString("sex")%></td>
        <td><%=rs.getInt("age")%></td>
        <td><%=rs.getBigDecimal("weight")%></td>
        <td><%=rs.getBigDecimal("height")%></td>
    </tr>
<%
        }
%>
</table>
<%
    }catch(Exception e){
        out.print("<p style='color:red'>异常："+e.getMessage()+"</p>");
        e.printStackTrace();
    }finally{
        if(rs!=null){rs.close();}
        if(stmt!=null){stmt.close();}
        if(conn!=null){conn.close();}
    }
%>
</body>
</html>
