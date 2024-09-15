package controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/logout")
public class LogoutController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Lấy session hiện tại
        HttpSession session = request.getSession(false); // false để không tạo session mới
        
        // Nếu session tồn tại, hủy session
        if (session != null) {
            session.invalidate(); // Xóa session
        }
        
        // Chuyển hướng về trang đăng nhập
        response.sendRedirect(request.getContextPath() +"/login.jsp"); // Hoặc có thể chuyển hướng về trang chủ (index.jsp)
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response); // Xử lý POST tương tự như GET
    }
}
