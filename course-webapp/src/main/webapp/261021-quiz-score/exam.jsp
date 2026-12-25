<%@ page language="java" import="java.util.*" pageEncoding="utf-8"%>
<html>
<head>
<title>My JSP 'exam.jsp' starting page</title>
</head>
<body>
<form method="post" action="showresult.jsp">
    <h5>考号<input type="text" name="id"></h5>
    <h5>班级：
        <select name="class">
            <option value="soft1801">软件2501</option>
            <option value="soft1802">软件1802</option>
            <option value="soft1803">软件1803</option>
        </select>
    </h5>
    <h3>一、单项选择题（每题2分）</h3>
    <h5>1、下列哪个方法是获取session中关键词key的对象（）。</h5>
    <h5><input type="radio" name="x" value="A">public void setAttribute(String key,Object obj)</h5>
    <h5><input type="radio" name="x" value="B">public void removeAttribute(String key)</h5>
    <h5><input type="radio" name="x" value="C">public Enumeration getAttributeNames()</h5>
    <h5><input type="radio" name="x" value="D">public Object getAttribute(String key)</h5>

    <h3>二、判断题（每题2分）</h3>
    <h5>1、同一客户在多个Web服务录中，所对应的session对象是互不相同的。</h5>
    <h5><input type="radio" name="r" value="true">true</h5>
    <h5><input type="radio" name="r" value="false">false</h5>

    <input type="submit" name="submit" value="提交答案">
    <input type="reset" name="reset" value="重置">
</form>
</body>
</html>
