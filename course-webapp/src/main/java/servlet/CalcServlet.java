package servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
@WebServlet("/CalcServlet")
public class CalcServlet extends HttpServlet {
    public CalcServlet() {
        super();
    }

    @Override
    public void init() throws ServletException {
        // 初始化逻辑
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Double num1, num2;
        Double result = 0.0;
        HttpSession session = request.getSession();

        // 获取表单输入的参数
        num1 = Double.parseDouble(request.getParameter("n"));
        num2 = Double.parseDouble(request.getParameter("m"));
        String operator = request.getParameter("op");

        // 根据运算符执行计算
        if ("+".equals(operator)) {
            result = num1 + num2;
        } else if ("-".equals(operator)) {
            result = num1 - num2;
        } else if ("*".equals(operator)) {
            result = num1 * num2;
        } else if ("/".equals(operator)) {
            result = num1 / num2;
        }

        // 将数据存入session
        session.setAttribute("num1", num1);
        session.setAttribute("op", operator);
        session.setAttribute("num2", num2);
        session.setAttribute("result", result);

        // 服务器内部转发到结果页面（地址栏不变，对应教材的转发知识点）
        request.getRequestDispatcher("/261130-servlet-calc/result.jsp").forward(request, response);
    }

    @Override
    public void destroy() {
        super.destroy();
    }
}
