# 第八章 简答题 —— MVC 模式实现用户登录

## 一、题目要求

编写一个 Web 应用，实现用户登录功能，要求严格遵循 MVC 模式：

- **View（视图层）**：`login.jsp` 登录页面，包含用户名、密码输入框和提交按钮
- **Controller（控制层）**：`LoginServlet`，接收表单数据并进行验证，连接数据库进行验证
- **验证通过**：将用户名存入 request 域，通过请求转发（forward）跳转到 `success.jsp`，显示"欢迎回来，admin！"
- **验证失败**：通过请求转发跳转到 `fail.jsp`，显示"用户名或密码错误"，并提供返回登录页的链接

### 扩展需求（3 个）

| # | 需求 | 实现 |
|---|---|---|
| 1 | **登录成功排行榜** ——"你是第几位成功登录的人" | `LoginServlet` 用 `ServletContext` 存全局计数器，每次登录成功 +1，存入 request 域传给 `success.jsp` |
| 2 | **注册用户列表展示** —— 表格显示 `user` 表所有用户的编号、用户名、昵称 | 新增 `list.jsp`，查 `user` 表渲染成表格 |
| 3 | **按时段问候** —— 6 点前"夜深了"、12 点前"早上好"、14 点前"中午好"、18 点前"下午好"、否则"晚上好" | `success.jsp` 里用 `Calendar` 取当前小时判断 |

## 二、文件清单（共 6 个 + 1 个 SQL）

| 文件 | 角色 | 说明 |
|---|---|---|
| `webapp/login.jsp` | **View** | 登录页，用户名/密码输入框 + 提交按钮 |
| `webapp/success.jsp` | **View** | 登录成功页：欢迎语 + 时段问候 + 登录排名 + 列表入口 |
| `webapp/fail.jsp` | **View** | 登录失败页，显示错误信息 + 返回登录页链接 |
| `webapp/list.jsp` | **View** | **扩展需求2**：注册用户列表表格 |
| `servlet/LoginServlet.java` | **Controller** | 接收表单 → 连库验证 → 记录登录名次 → forward 转发 |
| `webapp/WEB-INF/web.xml` | 配置 | Servlet 4.0 规范（**不可退回 2.3**） |
| `database/建库脚本.sql` | 数据库 | 建库 `jsp_course` + 表 `user` + 测试数据 |

## 三、MVC 流程

```
  login.jsp                    LoginServlet                      MySQL
  (View)                       (Controller)                    jsp_course.user
     │                              │                                │
     │  ① POST username,password    │                                │
     ├─────────────────────────────▶│                                │
     │                              │  ② JDBC 查询验证                │
     │                              ├───────────────────────────────▶│
     │                              │◀───────────────────────────────┤
     │                              │  ③ 查到了 / 没查到              │
     │                              │                                │
     │        ④ forward（地址栏不变）│                                │
     │◀─────────────────────────────┤                                │
     │                              │                                │
  success.jsp  ← 查到了 →  request.setAttribute("username", "admin")
  fail.jsp     ← 没查到 →  request.setAttribute("msg", "用户名或密码错误")
```

**关键：用 forward 转发，不是 sendRedirect 重定向。** 转发时 request 域的数据才能带到目标页面，且浏览器地址栏保持 `/LoginServlet` 不变。

## 四、部署步骤

### 1. 建库
用 MySQL Workbench 打开 `database/建库脚本.sql`，全选执行（⚡ 按钮）。

会创建：
- 数据库 `jsp_course`
- 表 `user(id, username, password, nickname)`
- 3 条测试数据（admin / 123456 / 管理员，等等）

### 2. 放源码
| 本文件夹里的文件 | 放到项目的位置 |
|---|---|
| `servlet/LoginServlet.java` | `src/main/java/servlet/LoginServlet.java` |
| `webapp/login.jsp` | `src/main/webapp/login.jsp` |
| `webapp/success.jsp` | `src/main/webapp/success.jsp` |
| `webapp/fail.jsp` | `src/main/webapp/fail.jsp` |
| `webapp/WEB-INF/web.xml` | `src/main/webapp/WEB-INF/web.xml`（覆盖） |

### 3. 确认 pom.xml 依赖
```xml
<dependency>
    <groupId>com.mysql</groupId>
    <artifactId>mysql-connector-j</artifactId>
    <version>8.4.0</version>
</dependency>
<dependency>
    <groupId>javax.servlet</groupId>
    <artifactId>javax.servlet-api</artifactId>
    <version>4.0.1</version>
    <scope>provided</scope>
</dependency>
```

### 4. 配置 Smart Tomcat
- Tomcat Server：本机 Tomcat 9 安装目录
- Deployment directory：`项目目录\src\main\webapp`
- Context Path：`/untitled`

### 5. 访问
```
http://localhost:8080/untitled/login.jsp
```

用 **admin / 123456** 登录，应显示「欢迎回来，admin！」。

## 五、验证要点（对照题目逐条检查）

### 基础题（MVC 登录）

| 题目要求 | 实现位置 | 怎么看 |
|---|---|---|
| View：登录页含用户名、密码框、提交按钮 | `login.jsp` | 页面上两个输入框 + 「登 录」按钮 |
| Controller 接收表单数据 | `LoginServlet.doPost` | `request.getParameter("username")` |
| 连接数据库验证 | `LoginServlet.doPost` | `DriverManager.getConnection` + `PreparedStatement` |
| 通过：存 request 域 | `LoginServlet` | `request.setAttribute("username", ...)` |
| 通过：forward 到 success.jsp | `LoginServlet` | `getRequestDispatcher("/success.jsp").forward(...)` |
| 通过：显示「欢迎回来，admin！」 | `success.jsp` | 页面显示 `欢迎回来，admin！` |
| 失败：forward 到 fail.jsp | `LoginServlet` | `getRequestDispatcher("/fail.jsp").forward(...)` |
| 失败：显示「用户名或密码错误」 | `fail.jsp` | 页面显示该提示 |
| 失败：提供返回登录页链接 | `fail.jsp` | 「返回登录页」按钮 → `login.jsp` |

### 扩展需求

| 需求 | 实现位置 | 怎么看 |
|---|---|---|
| **1. 你是第几位成功登录的人** | `LoginServlet.increaseLoginCount()` + `success.jsp` | 成功页蓝色虚线框里显示「你是第 X 位成功登录的人」，连登两次数字递增 |
| **2. 注册用户列表** | `list.jsp` | 成功页点「查看注册用户列表」，表格显示编号/用户名/昵称 |
| **3. 按时段问候** | `success.jsp` 顶部 | 成功页标题下方显示「早上好，现在 10:00 左右」，随系统时间变化 |

### 扩展需求1 的实现思路（答辩可能问）

```java
// ServletContext 存全站共享的计数器（application 作用域）
private static final String LOGIN_COUNT_KEY = "loginCount";

private int increaseLoginCount(HttpServletRequest request) {
    ServletContext context = request.getServletContext();
    synchronized (context) {                    // 加锁，防止并发时跳号
        Integer count = (Integer) context.getAttribute(LOGIN_COUNT_KEY);
        int newCount = (count == null ? 0 : count) + 1;
        context.setAttribute(LOGIN_COUNT_KEY, newCount);
        return newCount;
    }
}
```

- 用 `ServletContext`（application 域）而不是 session，因为排名是**全站共享**的
- 用 `synchronized` 是因为多个用户可能同时登录，不加锁会算错
- **重启 Tomcat 后计数归零**（计数器在内存里，要持久化就得存数据库表）

### 扩展需求3 的分支边界

| 当前小时 | 问候语 |
|---|---|
| 0 ~ 5 | 夜深了 |
| 6 ~ 11 | 早上好 |
| 12 ~ 13 | 中午好 |
| 14 ~ 17 | 下午好 |
| 18 ~ 23 | 晚上好 |

（已用 0/5/6/11/12/13/14/17/18/23 十个边界值实测通过）

## 六、常见问题

**1. 提交后 404，地址栏出现 `$%7BpageContext...`**
`web.xml` 是 Maven 骨架默认的 2.3 版本，EL 被禁用。必须换成 4.0 版本（本文件夹已提供）。

**2. ClassNotFoundException: com.mysql.cj.jdbc.Driver**
Maven 依赖没加载。IDEA 右侧 Maven 面板点刷新，或执行 `mvn clean compile`。

**3. 中文乱码**
`setCharacterEncoding("UTF-8")` 必须写在 `getParameter` **之前**。

**4. 改了 Java 代码没生效**
Tomcat 不热加载 class，必须重启 Tomcat。改 JSP 则只需刷新浏览器。

**5. 数据库连不上**
检查 `LoginServlet` 里的 `DB_PASSWORD` 是否已改成你本机的 MySQL 密码。

**6. 显示「系统异常，请稍后再试」**
失败页会显示异常详情，按提示排查（通常是库名、表名或密码不对）。

## 七、环境

| 项目 | 版本 |
|---|---|
| JDK | 1.8.0_202 |
| Tomcat | 9.0.121 |
| MySQL | 8.0（`localhost:3306`，账号密码已替换为占位符 `YOUR_DB_USER` / `YOUR_DB_PASSWORD`） |
| 数据库 | `jsp_course`，表 `user(id, username, password, nickname)` |
| Servlet API | 4.0.1 |
| MySQL 驱动 | mysql-connector-j 8.4.0 |
