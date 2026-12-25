package servlet;

import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

/**
 * Controller（控制层）
 *
 * 职责：
 * 1. 接收 login.jsp 提交的用户名和密码
 * 2. 连接数据库验证账号密码
 * 3. 验证通过：用户名存入 request 域，forward 转发到 success.jsp
 * 4. 验证失败：错误信息存入 request 域，forward 转发到 fail.jsp
 *
 * 使用 forward（转发）而非 sendRedirect（重定向），地址栏保持 /LoginServlet 不变。
 */
@WebServlet(name = "LoginServlet", urlPatterns = "/LoginServlet")
public class LoginServlet extends HttpServlet {

    /** 数据库连接参数（与老师给的保持一致） */
    private static final String URL =
            "jdbc:mysql://localhost:3306/jsp_course?useUnicode=true&" +
                    "characterEncoding=utf8&serverTimezone=Asia/Shanghai&allowPublicKeyRetrieval=true";
    private static final String DB_USER = "YOUR_DB_USER";
    private static final String DB_PASSWORD = "YOUR_DB_PASSWORD";

    /**
     * 扩展需求：登录成功排行榜计数器
     * 用 ServletContext 存全站共享的计数器，所有用户共用；
     * 用 synchronized 保证多线程并发时不重复、不跳号。
     */
    private static final String LOGIN_COUNT_KEY = "loginCount";

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new ExceptionInInitializerError("MySQL 驱动加载失败：" + e);
        }
    }

    /** 登录成功后让计数器 +1，返回当前用户是第几位 */
    private int increaseLoginCount(HttpServletRequest request) {
        ServletContext context = request.getServletContext();
        synchronized (context) {
            Integer count = (Integer) context.getAttribute(LOGIN_COUNT_KEY);
            int newCount = (count == null ? 0 : count) + 1;
            context.setAttribute(LOGIN_COUNT_KEY, newCount);
            return newCount;
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // 直接访问 /LoginServlet 时回到登录页
        response.sendRedirect(request.getContextPath() + "/261207-mvc-login/login.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. 解决 POST 中文乱码（必须在 getParameter 之前调用）
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        // 2. 接收表单数据
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        // 3. 参数非空校验（前端 required 只是体验优化，后端必须再校验）
        if (username == null || username.trim().isEmpty()
                || password == null || password.trim().isEmpty()) {
            request.setAttribute("msg", "用户名和密码不能为空！");
            request.getRequestDispatcher("/261207-mvc-login/fail.jsp").forward(request, response);
            return;
        }

        username = username.trim();
        password = password.trim();

        // 4. 连接数据库验证
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            conn = DriverManager.getConnection(URL, DB_USER, DB_PASSWORD);

            // 表名 user 是 MySQL 关键字，必须加反引号；用占位符 ? 防止 SQL 注入
            String sql = "SELECT username FROM `user` WHERE username = ? AND password = ?";
            ps = conn.prepareStatement(sql);
            ps.setString(1, username);
            ps.setString(2, password);
            rs = ps.executeQuery();

            if (rs.next()) {
                // 验证通过：用户名存入 request 域，转发到成功页
                request.setAttribute("username", rs.getString("username"));

                // 扩展需求1：记录这是第几位成功登录的人
                request.setAttribute("loginOrder", increaseLoginCount(request));

                request.getRequestDispatcher("/261207-mvc-login/success.jsp").forward(request, response);
            } else {
                // 验证失败：错误信息存入 request 域，转发到失败页
                request.setAttribute("msg", "用户名或密码错误");
                request.getRequestDispatcher("/261207-mvc-login/fail.jsp").forward(request, response);
            }

        } catch (Exception e) {
            // 数据库异常（驱动缺失 / 密码错误 / 服务未启动等）
            log("登录时数据库异常", e);
            request.setAttribute("msg", "系统异常，请稍后再试。");
            request.setAttribute("detail", e.getMessage());
            request.getRequestDispatcher("/261207-mvc-login/fail.jsp").forward(request, response);
        } finally {
            if (rs != null) { try { rs.close(); } catch (Exception ignored) { } }
            if (ps != null) { try { ps.close(); } catch (Exception ignored) { } }
            if (conn != null) { try { conn.close(); } catch (Exception ignored) { } }
        }
    }
}
