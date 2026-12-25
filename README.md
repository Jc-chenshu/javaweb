# JavaWeb 练习与课程项目（JSP / Servlet / MVC）

JavaWeb 课程学习过程中完成的 Maven Web 项目：涵盖 JSP 基础语法、表单处理、JDBC 学生管理 CRUD、JavaBean、Servlet + MVC 登录，以及一个「迷你抖音」小项目。

```
javaweb/
├── course-webapp/        Maven JavaWeb 项目（原 untitled）：src/main/java + src/main/webapp 14 个实验目录
└── homework-mvc-login/   作业《第八章 MVC 模式实现用户登录》（独立可运行，带 README 与建库脚本）
```

## course-webapp

**技术栈**：JDK 8 · Servlet 4.0（`javax.servlet`，Tomcat 9 及以下）· JSP + JSTL · MySQL 8 + JDBC · Maven（war 打包）

### 实验目录（`src/main/webapp/`）

| 目录 | 内容 | 入口页 |
|---|---|---|
| `260920-include-test` | JSP 静态包含 `<%@ include %>`：footer 定义变量、test 直接输出 | `test.jsp` |
| `260921-jsp-forward` | `<jsp:forward>` 按条件跳转到 `even.jsp` / `odd.jsp` | `Sample4-6.jsp` |
| `261019-form-submit` | 表单 `input.jsp` POST → `get.jsp` 接收参数 | `input.jsp` |
| `261021-quiz-score` | 在线答题 exam → showresult 判分 → score 交卷 | `exam.jsp` |
| `261110-student-insert-query` | JDBC 入门：插入学生（Statement）+ 查询 | `insert-stu-tijiao.jsp` / `select-stu.jsp` |
| `261111-student-crud` | 学生增删改查（提交页 + 执行页两组文件） | `*tijiao.jsp` |
| `261112-ebook-register` | 电子书商城前台注册（写入 eBook 库） | `register.jsp` |
| `261113-ebook-admin` | 管理员登录 / 注册 / 退出、首页轮播（banner 表） | `loginAdmin.jsp` |
| `261118-javabean-login` | `<jsp:useBean>` 调用 `com.mybean.LoginBean` | `loginjsp.html` |
| `261123-circle-area` | 表单提交自身，计算圆周长与面积 | `circle.jsp` |
| `261130-data-api` | 输出 JSON 的接口（`getCard.jsp` / `updateCard.jsp`）+ fetch 前端页面 | `grid-demo.html` |
| `261130-servlet-calc` | 表单 → `CalcServlet` → `result.jsp` 转发 | `inputNumber.jsp` |
| `261207-mvc-login` | MVC 登录：`login.jsp` → `LoginServlet` → `success.jsp` / `fail.jsp`；`list.jsp` 用户列表 | `login.jsp` |
| `261216-minidouyin` | 「迷你抖音」前台页面（配合 `com.minidouyin` 的 Servlet 使用） | `minidouyin` 页面 |

### Java 代码（`src/main/java/`）

| 包 / 文件 | 说明 |
|---|---|
| `com.minidouyin.bean` | `User` / `Video` / `Comment` 实体类 |
| `com.minidouyin.dao` | `UserDao` / `VideoDao` / `CommentDao` 数据访问层 |
| `com.minidouyin.servlet` | `LoginServlet` / `RegisterServlet` / `LogoutServlet` / `CommentServlet` / `UploadServlet`（操作 `minidouyin` 库） |
| `com.minidouyin.util.DBUtil` | 数据库连接工具类 |
| `com.mybean` | `LoginBean`（JavaBean 登录）、`Circle` |
| `servlet` | `LoginServlet`（`jsp_course` 库 MVC 登录）、`CalcServlet`、`FirstServlet` |
| `TestMysqlConnect`、`resources/Connector.java` | JDBC 连接测试 / 课堂笔记 |

### 运行方式

1. **建库**：MySQL 8 执行 `homework-mvc-login/database/建库脚本.sql` 创建 `jsp_course` 库；`eBook`、`student`、`minidouyin` 等库按代码中的表结构自行创建。
2. **配置数据库账号**：把 `DBUtil.java`、`LoginServlet.java` 及各 JSP 顶部的占位符 `YOUR_DB_USER` / `YOUR_DB_PASSWORD` 改成你本机的 MySQL 账号密码。
3. **部署**：用 IDEA 以 Maven 项目打开 `course-webapp`，配置 Tomcat 9 运行（项目使用 `javax.servlet` 4.0，需 Tomcat 9 及以下）。`WEB-INF/lib` 已自带 `mysql-connector-j-8.4.0.jar` 与 `jstl-1.2.jar`。

## homework-mvc-login

作业《第八章 简答题 —— MVC 模式实现用户登录》：View（`login.jsp` / `success.jsp` / `fail.jsp` / `list.jsp`）+ Controller（`LoginServlet`）+ Model（`user` 表），并实现了三个扩展需求（登录排名、注册用户列表、按时段问候）。详细的题目要求、实现说明与排错步骤见 [homework-mvc-login/README.md](homework-mvc-login/README.md)。
