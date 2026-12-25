package com.minidouyin.dao;

import com.minidouyin.bean.Comment;
import com.minidouyin.util.DBUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

/**
 * 评论表的数据访问类
 */
public class CommentDao {

    /** 插入一条评论，返回影响的行数 */
    public static int insert(Comment comment) {
        String sql = "INSERT INTO comment (video_id, user_id, content) VALUES (?, ?, ?)";
        Connection conn = null;
        PreparedStatement ps = null;
        try {
            conn = DBUtil.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setInt(1, comment.getVideoId());
            ps.setInt(2, comment.getUserId());
            ps.setString(3, comment.getContent());
            return ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
            return 0;
        } finally {
            DBUtil.close(ps, conn);
        }
    }

    /** 查询某条视频的全部评论（新的在前），联表查出评论者昵称 */
    public static List<Comment> findByVideoId(int videoId) {
        String sql = "SELECT c.id, c.video_id, c.user_id, c.content, c.create_time, u.nickname "
                + "FROM comment c JOIN user u ON c.user_id = u.id "
                + "WHERE c.video_id = ? ORDER BY c.create_time DESC";
        List<Comment> list = new ArrayList<>();
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            conn = DBUtil.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setInt(1, videoId);
            rs = ps.executeQuery();
            while (rs.next()) {
                Comment c = new Comment();
                c.setId(rs.getInt("id"));
                c.setVideoId(rs.getInt("video_id"));
                c.setUserId(rs.getInt("user_id"));
                c.setContent(rs.getString("content"));
                c.setNickname(rs.getString("nickname"));
                c.setCreateTime(rs.getTimestamp("create_time"));
                list.add(c);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        return list;
    }
}