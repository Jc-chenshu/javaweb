<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
String path = request.getContextPath();
String basePath = request.getScheme()+"://"+request.getServerName()
+":"+request.getServerPort()+path+"/";
%>
<html>
    <head>
        <base href="<%=basePath%>">
        <title>jsp:forward动作Demo</title>
    </head>
    <body>
        <%
        long i= Math.round(Math.random()*10);
        if(i%2==0){
            System.out.println(i+":获得的整数是偶数，即将跳转到偶数页面 even.jsp");
        %>
         <jsp:forward page ="even.jsp"/>
        <%
         System.out.println(i+":获得的整数是奇数，即将跳转到偶数页面 even.jsp");
        }
        else{
         System.out.println(i+":获得的整数是奇数，即将跳转到奇数页面 odd.jsp");
        %>
         <jsp:forward page="odd.jsp"/>
        <%
         System.out.println(i+":我是奇数，已经跳转到奇数页面 even.jsp");
        }
        %>

    </body>
</html>