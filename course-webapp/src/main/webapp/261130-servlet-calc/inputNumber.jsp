<%@ page language="java" import="java.util.*" pageEncoding="UTF-8"%>
<html>
<head>
    <title>My JSP 'inputNumber.jsp' starting page</title>
</head>
<body>
<form action="CalcServlet" method="post">
    <p>输入运算数、选择运算符号：</p>
    <input type="text" name="n" size="6"/>
    <select name="op">
        <option>+</option>
        <option>-</option>
        <option>*</option>
        <option>/</option>
    </select>
    <input type="text" name="m" size="6"/> <br>
    <input type="submit" value="计算结果"/>
</form>
</body>
</html>
