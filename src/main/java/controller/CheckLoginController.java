package controller;

import java.io.IOException;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import model.bean.client.User;
import model.bo.CheckBO;

@WebServlet("/CheckLoginServlet")
public class CheckLoginController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private CheckBO checkBO = new CheckBO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Lấy thông tin username và password từ form
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        try {
            // Kiểm tra đăng nhập thông qua CheckBO
            User user = checkBO.checkLogin(username, password);

            if (user != null) {
                String role = user.getRole();

                // Lưu id_user vào Session
                HttpSession session = request.getSession();
                session.setAttribute("id_user", user.getId()); // Giả sử User có phương thức getId()

                if ("admin".equalsIgnoreCase(role)) {
                    response.sendRedirect(request.getContextPath() + "/admin/dashboard/dashboard.jsp"); // Chuyển đến trang admin
                } else if ("user".equalsIgnoreCase(role)) {
                    response.sendRedirect(request.getContextPath() + "/productList"); // Chuyển hướng đến danh sách sản phẩm
                } else {
                    response.sendRedirect(request.getContextPath() + "/errorPage.jsp"); // Trang lỗi cho vai trò không hợp lệ
                }
            } else {
                // Sai thông tin đăng nhập, chuyển về trang login với thông báo lỗi
                response.sendRedirect(request.getContextPath() + "/login.jsp?error=invalid");
            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
            // Lỗi hệ thống, chuyển đến trang lỗi
            response.sendRedirect(request.getContextPath() + "/errorPage.jsp");
        }
    }
}
