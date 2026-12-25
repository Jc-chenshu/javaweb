<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>接收表单数据</title>
</head>
<body>
<%
    request.setCharacterEncoding("UTF-8");
    String stuNo = request.getParameter("stuNo");
    String stuName = request.getParameter("stuName");
    String[] hobbies = request.getParameterValues("hobby");
%>
get stuNo:<%=stuNo%><br/>
get stuName:<%=stuName%><br/>
<%
    if (hobbies != null) {
        for (int i = 0; i < hobbies.length; i++) {
%>
<%= hobbies[i] %>
<%
        }
    }
%>
</body>
</html>
