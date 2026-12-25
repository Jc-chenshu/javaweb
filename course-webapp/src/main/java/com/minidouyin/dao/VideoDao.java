package com.minidouyin.dao;

import com.minidouyin.bean.Video;
import com.minidouyin.util.DBUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

/**
 * 视频表的数据访问类
 */
public class VideoDao {

    /** 查询全部视频（按发布时间倒序），同时联表查出发布者昵称 */
    public static List<Video> findAll() {
        String sql = "SELECT v.id, v.user_id, v.title, v.video_url, v.create_time, u.nickname "
                + "FROM video v JOIN user u ON v.user_id = u.id ORDER BY v.create_time DESC";
        List<Video> list = new ArrayList<>();
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            conn = DBUtil.getConnection();
            ps = conn.prepareStatement(sql);
            rs = ps.executeQuery();
            while (rs.next()) {
                Video video = new Video();
                video.setId(rs.getInt("id"));
                video.setUserId(rs.getInt("user_id"));
                video.setTitle(rs.getString("title"));
                video.setVideoUrl(rs.getString("video_url"));
                video.setNickname(rs.getString("nickname"));
                video.setCreateTime(rs.getTimestamp("create_time"));
                list.add(video);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(rs, ps, conn);
        }
        return list;
    }

    /** 插入一条视频记录，返回影响的行数 */
    public static int insert(Video video) {
        String sql = "INSERT INTO video (user_id, title, video_url) VALUES (?, ?, ?)";
        Connection conn = null;
        PreparedStatement ps = null;
        try {
            conn = DBUtil.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setInt(1, video.getUserId());
            ps.setString(2, video.getTitle());
            ps.setString(3, video.getVideoUrl());
            return ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
            return 0;
        } finally {
            DBUtil.close(ps, conn);
        }
    }
}
