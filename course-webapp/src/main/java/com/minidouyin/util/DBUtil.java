package com.minidouyin.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * 数据库工具类：负责加载驱动、创建连接、关闭资源
 */
public class DBUtil {

    private static final String URL =
            "jdbc:mysql://localhost:3306/minidouyin?useUnicode=true&characterEncoding=utf8&serverTimezone=Asia/Shanghai";
    private static final String USER = "YOUR_DB_USER";       // 改成你的 MySQL 用户名
    private static final String PASSWORD = "YOUR_DB_PASSWORD";   // 本机 MySQL root 密码

    // 静态代码块：类加载时执行一次，加载数据库驱动
    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new ExceptionInInitializerError("MySQL 驱动加载失败，请检查是否导入驱动 jar 包");
        }
    }

    /** 获取数据库连接 */
    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }

    /** 关闭资源（连接、语句、结果集都实现了 AutoCloseable 接口） */
    public static void close(AutoCloseable... resources) {
        if (resources == null) {
            return;
        }
        for (AutoCloseable r : resources) {
            if (r != null) {
                try {
                    r.close();
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        }
    }
}
