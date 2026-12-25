<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>表单输入页面</title>
</head>
<body>
<form action="get.jsp" method="post">
    stuNo: <input type="text" name="stuNo"><br/>
    stuName: <input type="text" name="stuName"><br/>
    select your hobbies:<br/>
    <input type="checkbox" name="hobby" value="sing">sing
    <input type="checkbox" name="hobby" value="dance">dance
    <input type="checkbox" name="hobby" value="rap">rap<br/>
    <input type="submit" value="submit">
</form>
</body>
</html>
