import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class TestMysqlConnect {
    public static void main(String[] args) {
        Connection conn = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            String url = "jdbc:mysql://localhost:3306/school?useSSL=false&serverTimezone=Asia/Shanghai";
            String user = "YOUR_DB_USER";
            String pwd = "YOUR_DB_PASSWORD";
            conn = DriverManager.getConnection(url, user, pwd);
            System.out.println("✅ 连接成功！");
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        } finally {
            if (conn != null) {
                try {
                    conn.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
    }
}
