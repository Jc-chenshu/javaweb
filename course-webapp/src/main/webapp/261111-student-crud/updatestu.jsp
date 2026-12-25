<%@ page language="java" import="java.util.*" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<html>
<head>
<title>执行修改</title>
</head>
<body>
<%
Class.forName("com.mysql.cj.jdbc.Driver");
String strConn="jdbc:mysql://127.0.0.1:3306/student?useSSL=false&serverTimezone=Asia/Shanghai";
String strUser="YOUR_DB_USER";
String strPassword="YOUR_DB_PASSWORD";
Connection conn=DriverManager.getConnection(strConn,strUser,strPassword);
request.setCharacterEncoding("UTF-8");

int id=Integer.parseInt(request.getParameter("id"));
String name2=request.getParameter("name2");
String sex2=request.getParameter("sex2");
int age=Integer.parseInt(request.getParameter("age"));
float weight=Float.parseFloat(request.getParameter("weight"));
float height=Float.parseFloat(request.getParameter("height"));

String name=(String)session.getAttribute("name");
String sex=(String)session.getAttribute("sex");

Statement stmt=conn.createStatement();
String sql="update stu_info set name='"+name2+"',sex='"+sex2+"',age="+age+",weight="+weight+",height="+height+" where id="+id;
int n=stmt.executeUpdate(sql);
if(n>=1){
%>
修改数据成功！
<%
}else{
%>
修改数据失败！
<%
}
if(stmt!=null) stmt.close();
if(conn!=null) conn.close();
%>
</body>
</html>
