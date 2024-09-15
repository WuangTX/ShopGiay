package controller.client;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import model.bean.client.Item_Cart;
import model.bo.client.CartBO;

import java.io.IOException;
import java.util.List;

@WebServlet("/ShowCart")
public class ShowCart extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public ShowCart() {
        super();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Lấy session hiện tại
        HttpSession session = request.getSession();
        
        // Lấy user_id từ session
        Integer userId = (Integer) session.getAttribute("id_user");
        
        // Kiểm tra nếu không có user_id trong session (người dùng chưa đăng nhập)
        if (userId == null) {
            // Chuyển hướng đến trang đăng nhập nếu chưa đăng nhập
            response.sendRedirect(request.getContextPath() +"/login.jsp");
            return;
        }
        
        // Nếu đã đăng nhập, tiếp tục lấy thông tin giỏ hàng
        CartBO cartBO = new CartBO();
        
        // Lấy danh sách sản phẩm trong giỏ hàng của người dùng
        List<Item_Cart> cartItems = cartBO.getCartItems(userId); // Thêm tham số userId vào phương thức nếu cần
        
        // Đặt danh sách vào request để gửi sang JSP
        request.setAttribute("cartItems", cartItems);

        // Chuyển tiếp request tới file JSP để hiển thị giỏ hàng
        RequestDispatcher dispatcher = request.getRequestDispatcher("client/cart.jsp");
        dispatcher.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response); // Xử lý POST tương tự GET
    }
}
