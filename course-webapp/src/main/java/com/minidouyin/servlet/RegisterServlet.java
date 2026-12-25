package com.minidouyin.servlet;

import com.minidouyin.bean.User;
import com.minidouyin.dao.UserDao;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

public class RegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // 解决 POST 请求中文乱码
        request.setCharacterEncoding("UTF-8");

        // 1. 获取表单数据
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String nickname = request.getParameter("nickname");

        // 2. 用 JavaBean 封装数据
        User user = new User();
        user.setUsername(username);
        user.setPassword(password);
        user.setNickname(nickname);

        // 3. 检查用户名是否已被注册
        if (UserDao.findByUsername(username) != null) {
            request.setAttribute("msg", "用户名已被注册，请换一个");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }

        // 4. 插入数据库
        int rows = UserDao.insert(user);
        if (rows > 0) {
            // 注册成功，重定向到登录页
            response.sendRedirect("login.jsp");
        } else {
            request.setAttribute("msg", "注册失败，请稍后重试");
            request.getRequestDispatcher("register.jsp").forward(request, response);
        }
    }
}
