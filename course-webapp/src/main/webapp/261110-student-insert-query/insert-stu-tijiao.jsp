<%@ page language="java" import="java.util.*" pageEncoding="UTF-8"%>
<html>
<head>
    <title>添加任意学生的提交页面</title>
</head>
<body>
    <form action="insert-stu.jsp" method="post">
        <table border="0" width="238" height="252">
            <tr>
                <td>学号</td>
                <td><input type="text" name="id"/></td>
            </tr>
            <tr>
                <td>姓名</td>
                <td><input type="text" name="name"/></td>
            </tr>
            <tr>
                <td>性别</td>
                <td><input type="text" name="sex"/></td>
            </tr>
            <tr>
                <td>年龄</td>
                <td><input type="text" name="age"/></td>
            </tr>
            <tr>
                <td>体重</td>
                <td><input type="text" name="weight"/></td>
            </tr>
            <tr>
                <td>身高</td>
                <td><input type="text" name="height"/></td>
            </tr>
            <tr>
                <td colspan="2" align="center">
                    <input type="submit" value="提交" />&nbsp;&nbsp;&nbsp;
                    <input type="reset" value="取消"/>
                </td>
            </tr>
        </table>
    </form>
</body>
</html>
