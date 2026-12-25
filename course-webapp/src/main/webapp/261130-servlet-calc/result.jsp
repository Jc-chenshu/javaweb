<%@ page language="java" import="java.util.*" pageEncoding="UTF-8"%>
<html>
<head>
    <title>计算结果</title>
</head>
<body>
    计算结果：
    <%= session.getAttribute("num1") %>
    <%= session.getAttribute("op") %>
    <%= session.getAttribute("num2") %>
    =
    <%= session.getAttribute("result") %>
</body>
</html>
