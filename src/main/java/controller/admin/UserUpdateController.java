package controller.admin;


import java.io.IOException;

import model.bo.admin.UserBO;
import model.bean.admin.UserBean;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
 
@WebServlet("/dashboard/user/update/*")
public class UserUpdateController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            // Lấy ID từ URL
            String pathInfo = request.getPathInfo(); // "/1"
            int userId = Integer.parseInt(pathInfo.substring(1)); // Bỏ dấu "/"

            // Gọi BO để lấy thông tin người dùng
            UserBO userBO = new UserBO();	
            UserBean user = userBO.getUserDetails(userId);

            // Đặt User vào request
            request.setAttribute("user", user);

            // Chuyển tiếp tới trang edit.jsp
            request.getRequestDispatcher("/admin/user/update.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Lỗi khi lấy thông tin người dùng");
        }
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            // Lấy ID từ URL
            String pathInfo = request.getPathInfo(); // "/1"
            int userId = Integer.parseInt(pathInfo.substring(1)); // Bỏ dấu "/"

            // Lấy thông tin từ form
            String username = request.getParameter("username");
            String password = request.getParameter("password");
            int role = Integer.parseInt(request.getParameter("role"));

            // Tạo UserBean từ dữ liệu
            UserBean user = new UserBean(userId, username, password, role);

            // Gọi BO để cập nhật người dùng
            UserBO userBO = new UserBO();
            boolean isUpdated = userBO.updateUser(user);

            if (isUpdated) {
                // Chuyển hướng về trang danh sách người dùng sau khi cập nhật thành công
                response.sendRedirect("/ShopGiay/dashboard/user");
            } else {
                // Thông báo lỗi nếu cập nhật thất bại
                request.setAttribute("error", "Cập nhật không thành công");
                request.getRequestDispatcher("/ShopGiay/dashboard/user/show.jsp").forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Lỗi khi cập nhật người dùng");
        }
    }
}

///WEB-INF/view/admin/user/update.jsp