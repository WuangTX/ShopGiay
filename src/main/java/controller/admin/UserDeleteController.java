package controller.admin;


import java.io.IOException;
import java.sql.SQLException;

import model.bo.admin.UserBO;
import model.bean.admin.UserBean;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
 
@WebServlet("/dashboard/user/delete/*")
public class UserDeleteController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Hiển thị trang xác nhận xóa
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
        	// Lấy ID từ URL
            String pathInfo = request.getPathInfo(); // "/1"
            int userId = Integer.parseInt(pathInfo.substring(1)); // Bỏ dấu "/"
            UserBO userBO = new UserBO();
            UserBean user = userBO.getUserDetails(userId);  // Lấy thông tin người dùng
            request.setAttribute("user", user);  // Đưa thông tin vào request để hiển thị trên JSP
        } catch (Exception e) {
            e.printStackTrace();
        }
        // Chuyển tiếp đến trang xác nhận xóa
        RequestDispatcher dispatcher = request.getRequestDispatcher("/admin/user/delete.jsp");
        dispatcher.forward(request, response);
    }

    // Xử lý yêu cầu xóa người dùng khi người dùng nhấn "Confirm"
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
        	// Lấy ID từ URL
            String pathInfo = request.getPathInfo(); // "/1"
            int userId = Integer.parseInt(pathInfo.substring(1)); // Bỏ dấu "/"
            UserBO userBO = new UserBO();
            boolean isDeleted = userBO.deleteUser(userId);  // Xóa người dùng

            if (isDeleted) {
                response.sendRedirect("/ShopGiay/dashboard/user");  // Chuyển hướng về danh sách người dùng
            } else {
                response.sendRedirect("/ShopGiay/dashboard/user?success=false");  // Nếu không thành công
            }
        } catch (NumberFormatException | SQLException | ClassNotFoundException e) {
            e.printStackTrace();
            response.sendRedirect("/ShopGiay/dashboard/user?error=true");  // Nếu có lỗi
        }
    }
}
