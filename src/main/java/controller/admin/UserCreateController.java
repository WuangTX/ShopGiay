package controller.admin;


import java.io.IOException;

import model.bo.admin.UserBO;
import model.bean.admin.UserBean;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
 
@WebServlet("/dashboard/user/create")
public class UserCreateController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        RequestDispatcher dispatcher = request.getRequestDispatcher("/admin/user/create.jsp");
        dispatcher.forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        int role = Integer.parseInt(request.getParameter("role")); // Lấy quyền từ form (1 hoặc 2)

        try {
            // Tạo đối tượng UserBean với thông tin từ form
            UserBean newUser = new UserBean(0, username, password, role);  // ID sẽ tự động tăng khi thêm vào DB

            // Gọi lớp UserBO để thêm người dùng
            UserBO userBO = new UserBO();
            boolean isAdded = userBO.addUser(newUser);

            if (isAdded) {
                response.sendRedirect("/ShopGiay/dashboard/user");  // Chuyển hướng về trang danh sách người dùng
            } else {
                response.sendRedirect("/ShopGiay/dashboard/user?error=true");  // Nếu có lỗi xảy ra
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("/ShopGiay/dashboard/user?error=true");  // Nếu có lỗi xảy ra
        }
    }
}

