import java.sql.*;

public class Connector {
    public static void main(String[] args) throws ClassNotFoundException, SQLException {
        // 注册驱动
        Class.forName("com.mysql.cj.jdbc.Driver");
        // public key can not
        // &allowPublicKeyRetrieval=true
        // sqlserver
        // "jdbc:sqlserver://ip:port;DatabaseName=student";
        // "jdbc:mysql://ip:port/student?"
        // useSSL:加密协议，=false
        // serverTimezone=Asia/Shanghai
        // allowPublicKeyRetrieval public key ，允许从服务器获取公钥
        String connSql = "jdbc:mysql://localhost:3306/school?useSSL=false&serverTimezone=Asia/Shanghai&allowPublicKeyRetrieval=true";
        // 用户名
        String user = "YOUR_DB_USER";
        // 密码
        String password = "YOUR_DB_PASSWORD";
        Connection conn = DriverManager.getConnection(connSql, user, password);
        System.out.println(conn);
        // Creates a Statement object for sending SQL statements to the database.
        Statement statement = conn.createStatement();
        String querySql = "select * from student where id = 1;";
        boolean execute = statement.execute(querySql);
        ResultSet resultSet = statement.getResultSet();
        System.out.println(execute);
        System.out.println(resultSet);

        // resultSet我们的SQL结果存储在里面了，怎么拿出来呢？










        //        // Creates a PreparedStatement object for sending parameterized SQL statements to the database.
//        // parameterized参数化
//        PreparedStatement preparedStatement = conn.prepareStatement("");
        conn.close();
    }
}