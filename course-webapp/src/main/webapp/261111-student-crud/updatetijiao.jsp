<%@ page language="java" import="java.util.*" pageEncoding="UTF-8"%>
<html>
<head>
<title>修改记录的条件提交页面</title>
</head>
<body>
请选择修改记录所满足的条件 <hr width="100%" size="3">
<form action="updatestuedit.jsp" method="post">
姓名 :<input type="text" name="name"/><br><br>
性别：男 <input type="radio" value="M" name="sex" checked/>
女 <input type="radio" value="F" name="sex"/><br><br>
<input type="submit" value="提交"/>
<input type="reset" value="取消"/>
</form>
</body>
</html>
