<%@ page language="java" import="java.util.*" pageEncoding="utf-8"%>
<html>
<head>
<title>My JSP 'score.jsp' starting page</title>
</head>
<body>
<p>您的成绩公布如下: </p>
<table border=1>
    <tr>
        <td>考号 </td>
        <td>成绩 </td>
    </tr>
    <tr>
        <td><%=session.getAttribute("kaohao") %></td>
        <td><%=session.getAttribute("chengji") %></td>
    </tr>
</table>
</body>
</html>
