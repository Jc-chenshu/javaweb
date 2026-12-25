<%@ page language="java" import="java.util.*" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<html>
<head>
    <title>利用Statement对象添加一条记录页面</title>
</head>
<body>
<%
    Class.forName("com.mysql.cj.jdbc.Driver");
    // 新增 allowPublicKeyRetrieval=true
    String strConn="jdbc:mysql://127.0.0.1:3306/student?useSSL=false&serverTimezone=Asia/Shanghai&allowPublicKeyRetrieval=true";
    String strUser="YOUR_DB_USER";
    String strPassword="YOUR_DB_PASSWORD";
    Connection conn=DriverManager.getConnection(strConn,strUser,strPassword);
    request.setCharacterEncoding("UTF-8");
    int id=Integer.parseInt(request.getParameter("id")) ;
    String name=request.getParameter("name");
    String sex=request.getParameter("sex");
    int age=Integer.parseInt(request.getParameter("age")) ;
    float weight=Float.parseFloat(request.getParameter("weight"));
    float height=Float.parseFloat(request.getParameter("height"));
    Statement stmt=conn.createStatement();
    String sql="insert stuInfo values ('"+id+"','"+name+"','"+sex+"','"+age+"','"+weight+"','"+height+"')";
    int n = stmt.executeUpdate(sql);
    if(n>0)
    {
%>
        数据插入成功！<br>
<%
    }
    else
    {
%>
        数据插入失败！<br>
<%
    }
    if(stmt!=null)
    {
        stmt.close();
    }
    if(conn!=null)
    {
        conn.close();
    }
%>
</body>
</html>
