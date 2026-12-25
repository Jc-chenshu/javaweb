<%@ page language="java" import="java.util.*" pageEncoding="UTF-8"%>
<html>
<head>
<title>删除条件提交页面</title>
</head>
<body>
请选择删除记录条件 <hr width="100%" size="3">
<form action="delecestu.jsp" method="post">
姓名 :<input type="text" name="name"/><br><br>
性别：男 <input type="radio" value="M" name="sex"/>
女 <input type="radio" value="F" name="sex"/><br><br>
体重范围：<p>
最小 <input type="text" name="w1"><br>
最大 <input type="text" name="w2"></p>
<p>
<input type="submit" value="提交">&nbsp;&nbsp;&nbsp;
<input type="reset" value="取消">
</p>
</form>
</body>
</html>
