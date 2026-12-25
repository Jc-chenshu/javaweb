package com.minidouyin.bean;

import java.util.Date;

/**
 * 视频实体类（JavaBean：私有属性 + 无参构造 + get/set 方法）
 */
public class Video {
    private int id;
    private int userId;
    private String title;
    private String videoUrl;
    private String nickname;   // 发布者的昵称（查询时联表得到，表中不存储）
    private Date createTime;

    public Video() {
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getVideoUrl() {
        return videoUrl;
    }

    public void setVideoUrl(String videoUrl) {
        this.videoUrl = videoUrl;
    }

    public String getNickname() {
        return nickname;
    }

    public void setNickname(String nickname) {
        this.nickname = nickname;
    }

    public Date getCreateTime() {
        return createTime;
    }

    public void setCreateTime(Date createTime) {
        this.createTime = createTime;
    }
}
