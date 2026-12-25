<%@ page language="java" import="java.util.*" pageEncoding="utf-8"%>
<html>
<head>
<title>My JSP 'showresult.jsp' starting page</title>
</head>
<body>
<%
    int score = 0;
    String a=request.getParameter("id");
    String b=request.getParameter("x");
    String c=request.getParameter("r");
    // 判断题目答案是否正确
    if(b.equals("D")){
        //选择题回答正确，+1分
        score = score+1;
    }
    if(c.equals("false")){
        //判断题回答正确
        score = score+1;
    }
    //将考号和成绩传递到下一页
    session.setAttribute("kaohao",a);//kaohao = a;
    session.setAttribute("chengji",score);//chengji = score
%>
<form method="post" action="score.jsp">
    <p>您的考号是: <%=a%><br>
    <p>一、单项选择题（每题2分）<br>
    <p>1、<%=b %><br>
    <p>二、判断题（每题2分）<br>
    <p>1、<%= c %><br>
    <input type="submit" value="确认完毕"><a href="exam.jsp">重新答题</a>
</form>
</body>
</html>
