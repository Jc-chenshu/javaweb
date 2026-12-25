<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>圆的周长和面积计算</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; }
        .result-box { border: 1px solid #ccc; padding: 20px; width: 400px; background-color: #f9f9f9; margin-top: 20px;}
        .input-box { margin-bottom: 20px; }
    </style>
</head>
<body>
    <h2>JavaBean 练习：计算圆的周长和面积</h2>

    <!-- 1. 添加表单，提交给当前页面 circle.jsp -->
    <div class="input-box">
        <form action="circle.jsp" method="get">
            请输入圆的半径：<input type="number" step="0.01" name="radius" required>
            <input type="submit" value="计算">
        </form>
    </div>

    <!-- 2. 实例化 JavaBean -->
    <jsp:useBean id="circle" class="com.mybean.Circle" scope="page" />

    <!-- 3. 关键修改：使用 param 属性接收表单参数 -->
    <!-- 此时不再写死 value="5.0"，而是把请求参数（param="radius"）赋值给 Bean 的属性 -->
    <jsp:setProperty name="circle" property="radius" param="radius" />

    <!-- 4. 为了防止第一次打开页面没输入半径就显示 0，加一个简单的判断 -->
    <%
        // 只有当半径大于 0 时才显示计算结果
        if (circle.getRadius() > 0) {
    %>
        <div class="result-box">
            <h3>计算结果：</h3>
            <p><strong>指定的半径：</strong> <jsp:getProperty name="circle" property="radius" /></p>
            <p><strong>圆的周长：</strong> <jsp:getProperty name="circle" property="circumference" /></p>
            <p><strong>圆的面积：</strong> <jsp:getProperty name="circle" property="area" /></p>
        </div>
    <%
        } else if (request.getParameter("radius") != null) {
            // 如果用户点提交了，但是参数没传过来或者出错（备用处理）
            out.println("<p style='color:red;'>请输入有效的半径！</p>");
        }
    %>

</body>
</html>