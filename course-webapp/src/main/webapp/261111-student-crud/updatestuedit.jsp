<%@ page language="java" import="java.util.*" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<html>
<head>
<title>修改编辑页面</title>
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

session.setAttribute("name",name);
session.setAttribute("sex",sex);

String sql="select * from stu_info where sex='"+sex+"' and name='"+name+"'";
Statement stmt=conn.createStatement();
ResultSet rs=stmt.executeQuery(sql);
if(rs.next()){
%>
<form action="updatestu.jsp" method="post">
<table border="0" width="600">
<tr>
<td>学号</td>
<td><input type="text" name="id" value="<%=rs.getString("id")%>"/></td>
</tr>
<tr>
<td>姓名</td>
<td><input type="text" name="name2" value="<%=rs.getString("name")%>"/></td>
</tr>
<tr>
<td>性别</td>
<td>
<input type="radio" name="sex2" value="M" <%="M".equals(rs.getString("sex"))?"checked":""%> />男
<input type="radio" name="sex2" value="F" <%="F".equals(rs.getString("sex"))?"checked":""%> />女
</td>
</tr>
<tr>
<td>年龄</td>
<td><input type="text" name="age" value="<%=rs.getString("age")%>"/></td>
</tr>
<tr>
<td>体重</td>
<td><input type="text" name="weight" value="<%=rs.getString("weight")%>"/></td>
</tr>
<tr>
<td>身高</td>
<td><input type="text" name="height" value="<%=rs.getString("height")%>"/></td>
</tr>
<tr>
<td colspan="2" align="center">
<input type="submit" value="提交" />&nbsp;&nbsp;&nbsp;&nbsp;
<input type="reset" value="取消"/>
</td>
</tr>
</table>
</form>
<%
}else{
%>
没有找到合适条件的记录！
<%
}
if(rs!=null) rs.close();
if(stmt!=null) stmt.close();
if(conn!=null) conn.close();
%>
</body>
</html>
