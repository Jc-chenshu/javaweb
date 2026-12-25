package com.minidouyin.servlet;

import com.minidouyin.bean.Comment;
import com.minidouyin.bean.User;
import com.minidouyin.dao.CommentDao;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

public class CommentServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        // 未登录不能评论，先检查
        User loginUser = (User) request.getSession().getAttribute("loginUser");
        if (loginUser == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // 1. 接收表单数据
        String videoId = request.getParameter("videoId");
        String content = request.getParameter("content");

        // 2. 封装成 JavaBean
        Comment comment = new Comment();
        comment.setVideoId(Integer.parseInt(videoId));  // String 转 int
        comment.setUserId(loginUser.getId());
        comment.setContent(content);

        // 3. 存入数据库
        CommentDao.insert(comment);

        // 4. 回到首页
        response.sendRedirect("index.jsp");
    }
}