package controller.admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;


import model.bo.admin.UserBO;
import model.bean.admin.UserBean;


@WebServlet("/dashboard/user/view/*")
public class UserViewController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            // Lấy ID người dùng từ tham số
        	String pathInfo = request.getPathInfo(); // Lấy phần "/1"
            int userId = Integer.parseInt(pathInfo.substring(1)); // Lấy ID từ URL

            // Gọi BO để lấy thông tin người dùng
            UserBO userBO = new UserBO();
            UserBean user = userBO.getUserDetails(userId);

            // Gửi đối tượng UserBean tới JSP
            request.setAttribute("user", user);

            // Chuyển tiếp đến trang JSP
            request.getRequestDispatcher("/admin/user/detail.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
