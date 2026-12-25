<%@ page language="java" import="java.util.*" pageEncoding="UTF-8"%>
<%@ page import="com.mybean.LoginBean" %>
<jsp:useBean id="login" scope="page" class="com.mybean.LoginBean">
    <jsp:setProperty name="login" property="*" />
</jsp:useBean>

<%
boolean result = login.check();
if(result){
%>
    <h2>欢迎<%=login.getUsername() %>进入Global在线购物网站！</h2>
<%
}
if(!result){
%>
    <h2>登录失败！单击 <a href="loginjsp.html">这里重新登录！</h2>
<%
}
%>
