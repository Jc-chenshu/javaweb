<%@ page language="java" import="java.util.*" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<html>
<head>
<title>由提交页面获取查询条件并实现查询的页面</title>
</head>
<body>
<center>
<%
Class.forName("com.mysql.cj.jdbc.Driver");
String strConn="jdbc:mysql://127.0.0.1:3306/student?useSSL=false&serverTimezone=Asia/Shanghai";
String strUser="YOUR_DB_USER";
String strPassword="YOUR_DB_PASSWORD";
Connection conn=DriverManager.getConnection(strConn,strUser,strPassword);
request.setCharacterEncoding("UTF-8");

String sex=request.getParameter("sex");
// 把中文男女转成 M F
String dbSex = "";
if("男".equals(sex)){
    dbSex = "M";
}else{
    dbSex = "F";
}

float weight1=Float.parseFloat(request.getParameter("w1"));
float weight2=Float.parseFloat(request.getParameter("w2"));

String sql="select * from stu_info where sex='"+dbSex+"' and weight >= "+weight1+" and weight <= "+weight2;
Statement stmt=conn.createStatement(ResultSet.TYPE_SCROLL_INSENSITIVE,ResultSet.CONCUR_READ_ONLY);
ResultSet rs=stmt.executeQuery(sql);
rs.last();
%>
你要查询的学生数据表中共有 <font size="5" color="red"><%=rs.getRow() %></font>人
<table border="2" bgcolor="cceeee" width="650">
<tr bgcolor="CCCCCC" align="center">
<td>记录条数</td>
<td>学号</td>
<td>姓名</td>
<td>性别</td>
<td>年龄</td>
<td>体重</td>
<td>身高</td>
</tr>
<%
rs.beforeFirst();
while(rs.next())
{
%>
<tr align="center">
<td><%=rs.getRow() %></td>
<td><%=rs.getString("id") %></td>
<td><%=rs.getString("name") %></td>
<td><%= "M".equals(rs.getString("sex")) ? "男":"女" %></td>
<td><%=rs.getString("age") %></td>
<td><%=rs.getString("weight") %></td>
<td><%=rs.getString("height") %></td>
</tr>
<%
}
%>
</table>
<%
if(rs!=null)
{
rs.close();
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
</center>
</body>
</html>
