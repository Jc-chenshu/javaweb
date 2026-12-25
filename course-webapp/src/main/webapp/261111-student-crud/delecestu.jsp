<%@ page language="java" import="java.util.*" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<html>
<head>
<title>利用提交条件删除记录页面</title>
</head>
<body>
<%
Class.forName("com.mysql.cj.jdbc.Driver");
String strConn="jdbc:mysql://127.0.0.1:3306/student?useSSL=false&serverTimezone=Asia/Shanghai";
String strUser="YOUR_DB_USER";
String strPassword="YOUR_DB_PASSWORD";
Connection conn=DriverManager.getConnection(strConn,strUser,strPassword);
request.setCharacterEncoding("UTF-8");

String name=request.getParameter("name");
String sex=request.getParameter("sex");
float weight1=Float.parseFloat(request.getParameter("w1"));
float weight2=Float.parseFloat(request.getParameter("w2"));

Statement stmt=conn.createStatement();
String sql="delete from stu_info where name='"+name+"' and sex='"+sex+"' and weight>="+weight1+" and weight<="+weight2+"";
int n=stmt.executeUpdate(sql);
if(n>=1)
{
%>
数据删除操作成功！
<%
}
else
{
%>
数据删除失败！
<%
}
if(stmt!=null){stmt.close();}
if(conn!=null){conn.close();}
%>
</body>
</html>
