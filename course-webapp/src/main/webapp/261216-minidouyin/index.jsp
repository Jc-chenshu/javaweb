<%@ page import="com.minidouyin.bean.User" %>
<%@ page import="com.minidouyin.bean.Video" %>
<%@ page import="com.minidouyin.bean.Comment" %>
<%@ page import="com.minidouyin.dao.VideoDao" %>
<%@ page import="com.minidouyin.dao.CommentDao" %>
<%@ page import="java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%
    // 登录检查
    User loginUser = (User) session.getAttribute("loginUser");
    if (loginUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<Video> videos = VideoDao.findAll();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>首页 - 极简抖音</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<div class="topbar">
    <div class="logo">极简<span>抖音</span></div>
    <div>
        <span>你好，<%= loginUser.getNickname() %></span>
        <a href="upload.jsp">发布视频</a>
        <a href="userinfo.jsp">个人中心</a>
        <a href="logout">退出登录</a>
    </div>
</div>
<div class="container">
    <p style="color:#999;font-size:13px;">现在时间：<%= new java.util.Date() %></p>
    <a class="btn-upload" href="upload.jsp">+ 发布我的视频</a>
    <%
        if (videos.isEmpty()) {
    %>
        <div class="empty">还没有视频，快去发布第一条吧！</div>
    <%
        } else {
            for (Video video : videos) {
                // 每循环到一条视频，就查出它的全部评论
                List<Comment> comments = CommentDao.findByVideoId(video.getId());
    %>
        <div class="video-card">
            <div class="title"><%= video.getTitle() %></div>
            <video controls src="<%= request.getContextPath() %>/261216-minidouyin/<%= video.getVideoUrl() %>"></video>
            <% out.print("<div class=\"author\">发布者：" + video.getNickname()
                    + " ｜ 发布时间：" + video.getCreateTime() + "</div>"); %>
            <div class="comments">
                <%
                    for (Comment c : comments) {
                %>
                <div class="comment">
                    <b><%= c.getNickname() %>：</b><%= c.getContent() %>
                </div>
                <%
                    }
                %>
                <form action="comment" method="post" class="comment-form">
                    <input type="hidden" name="videoId" value="<%= video.getId() %>">
                    <input type="text" name="content" placeholder="说点什么..." required>
                    <button type="submit">评论</button>
                </form>
            </div>
        </div>
    <%
            }
        }
    %>
</div>
<%
    Integer total = (Integer) application.getAttribute("total");
    if (total == null) {
        total = 0;
    }
    total = total + 1;
    application.setAttribute("total", total);
%>
<footer style="text-align:center;color:#777;padding:16px 0;">本站已被访问 <%= total %> 次</footer>
</body>
</html>