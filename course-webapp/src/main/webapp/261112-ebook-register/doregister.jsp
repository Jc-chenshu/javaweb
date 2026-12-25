<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%
    request.setCharacterEncoding("utf-8");
    String name = request.getParameter("name").trim();
    String pwd = request.getParameter("password").trim();
    String phone = request.getParameter("phone").trim();

    String url = "jdbc:mysql://localhost:3306/eBook?useSSL=false&serverTimezone=Asia/Shanghai&characterEncoding=utf-8";
    String user = "YOUR_DB_USER";
    String password = "YOUR_DB_PASSWORD";

    Connection conn = null;
    PreparedStatement pstmt = null;
    ResultSet rs = null;
    try{
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(url, user, password);
        //先查询用户名是否存在
        String checkSql = "select name from user where name=?";
        pstmt = conn.prepareStatement(checkSql);
        pstmt.setString(1,name);
        rs = pstmt.executeQuery();
        if(rs.next()){
            out.print("<h3>❌注册失败：账号已存在！</h3>");
        }else{
            String insertSql = "INSERT INTO user(name,password,phone) VALUES (?,?,?)";
            pstmt = conn.prepareStatement(insertSql);
            pstmt.setString(1,name);
            pstmt.setString(2,pwd);
            pstmt.setString(3,phone);
            pstmt.executeUpdate();
            out.print("<h3>✅注册成功！</h3>");
        }
    }catch(Exception e){
        out.print("<h3>❌异常："+e.getMessage()+"</h3>");
    }finally{
        if(rs!=null) rs.close();
        if(pstmt!=null) pstmt.close();
        if(conn!=null) conn.close();
    }
%>
<br>
<a href="register.jsp">返回注册页</a>
