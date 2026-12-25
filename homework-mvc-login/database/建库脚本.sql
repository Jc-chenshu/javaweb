-- 1. 创建数据库
CREATE DATABASE IF NOT EXISTS jsp_course
DEFAULT CHARACTER SET utf8mb4
DEFAULT COLLATE utf8mb4_general_ci;

-- 2. 切换到该数据库
USE jsp_course;

-- 3. 创建用户表
CREATE TABLE IF NOT EXISTS `user` (
    id       INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50)  NOT NULL UNIQUE COMMENT '登录用户名',
    password VARCHAR(255) NOT NULL COMMENT '登录密码',
    nickname VARCHAR(50)  DEFAULT NULL COMMENT '昵称'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- 4. 插入测试数据
INSERT INTO `user` (username, password, nickname) VALUES
('admin',    '123456', '管理员'),
('zhangsan', 'abc123', '张三'),
('lisi',     '111111', '李四');