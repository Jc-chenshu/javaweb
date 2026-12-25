package com.minidouyin.servlet;

import com.minidouyin.bean.User;
import com.minidouyin.bean.Video;
import com.minidouyin.dao.VideoDao;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.util.Arrays;
import java.util.List;

public class UploadServlet extends HttpServlet {

    // 允许上传的视频后缀
    private static final List<String> ALLOW_EXT = Arrays.asList(".mp4", ".webm", ".ogg");

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        // 1. 获取表单字段（注意：表单是 multipart 类型，文字字段也用 getParameter 获取）
        String title = request.getParameter("title");
        Part filePart = request.getPart("video");

        // 2. 取出原始文件名，并取后缀
        String originalName = filePart.getSubmittedFileName();
        if (originalName == null || originalName.lastIndexOf('.') < 0) {
            request.setAttribute("msg", "请选择要上传的视频文件");
            request.getRequestDispatcher("upload.jsp").forward(request, response);
            return;
        }
        String ext = originalName.substring(originalName.lastIndexOf('.')).toLowerCase();
        if (!ALLOW_EXT.contains(ext)) {
            request.setAttribute("msg", "只允许上传 mp4 / webm / ogg 格式的视频");
            request.getRequestDispatcher("upload.jsp").forward(request, response);
            return;
        }

        // 3. 生成新文件名（时间戳 + 随机数），避免重名和中文乱码
        String newName = System.currentTimeMillis() + "_" + (int) (Math.random() * 100000) + ext;

        // 4. 确定保存目录（webapp/261216-minidouyin/uploads），不存在则创建
        String saveDir = getServletContext().getRealPath("/261216-minidouyin/uploads");
        File dir = new File(saveDir);
        if (!dir.exists()) {
            dir.mkdirs();
        }

        // 5. 把文件写入磁盘
        filePart.write(saveDir + File.separator + newName);

        // 6. 把视频信息写入数据库
        User loginUser = (User) request.getSession().getAttribute("loginUser");
        Video video = new Video();
        video.setUserId(loginUser.getId());
        video.setTitle(title);
        video.setVideoUrl("uploads/" + newName);
        VideoDao.insert(video);

        // 7. 回到首页
        response.sendRedirect("index.jsp");
    }
}
