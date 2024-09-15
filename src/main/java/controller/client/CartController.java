package controller.client;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.bo.client.CartBO;

@WebServlet("/addToCart")
public class CartController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private CartBO cartBO = new CartBO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Lấy session hiện tại
        HttpSession session = request.getSession();
        
        // Lấy user_id từ session
        Integer userId = (Integer) session.getAttribute("id_user");
        
        // Kiểm tra nếu không có user_id trong session (người dùng chưa đăng nhập)
        if (userId == null) {
            // Chuyển hướng đến trang đăng nhập nếu chưa đăng nhập
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        
        // Nếu đã đăng nhập, tiếp tục xử lý thêm vào giỏ hàng
        int productId = Integer.parseInt(request.getParameter("id"));
        
        System.out.println("prd: "+ productId);
        
        // Gọi phương thức thêm sản phẩm vào giỏ hàng
        cartBO.addToCart(userId,productId);
        request.setAttribute("cartMessage", "Sản phẩm đã được thêm vào giỏ hàng thành công!");
        
        // Chuyển hướng đến danh sách sản phẩm sau khi thêm vào giỏ hàng
        response.sendRedirect(request.getContextPath() + "/productList");
        
    }
}
