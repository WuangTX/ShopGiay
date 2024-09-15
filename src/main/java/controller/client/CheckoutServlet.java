package controller.client;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import model.bean.client.Item_Cart;
import model.bean.client.UserDetail;
import model.bo.client.CartBO;
import model.bo.client.CheckOutBO;
import model.bo.client.UserDetailBO;

@WebServlet("/Checkout")
public class CheckoutServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	
    	
        // Tạo đối tượng CartBO và UserDetailBO để xử lý nghiệp vụ
        CartBO cartBO = new CartBO();
        UserDetailBO userDetailBO = new UserDetailBO();
        
        // 2. Lấy thông tin người dùng từ Session
        HttpSession session = request.getSession();
        Integer idUser = (Integer) session.getAttribute("id_user");


        // 1. Lấy danh sách sản phẩm trong giỏ hàng
        List<Item_Cart> cartItems = cartBO.getCartItems(idUser);
        if (cartItems == null || cartItems.isEmpty()) {
            // Thêm thông báo giỏ hàng trống
            request.setAttribute("message", "Giỏ hàng của bạn hiện đang trống. Vui lòng thêm sản phẩm vào giỏ.");
            // Chuyển hướng đến trang giỏ hàng rỗng
            RequestDispatcher dispatcher = request.getRequestDispatcher("/client/cart.jsp");
            dispatcher.forward(request, response);
            return;
        }
        request.setAttribute("cartItems", cartItems);

   
        if (idUser != null) {
            // Lấy thông tin chi tiết người dùng từ BO
            List<UserDetail> userDetails = userDetailBO.getUserDetailsById(idUser);
            request.setAttribute("userDetails", userDetails);
        } else {
            // Chuyển hướng về trang đăng nhập nếu chưa đăng nhập
            response.sendRedirect(request.getContextPath() +"/login.jsp");
            return;
        }

        // 3. Chuyển tiếp request tới file JSP để hiển thị checkout
        RequestDispatcher dispatcher = request.getRequestDispatcher("client/checkout.jsp");
        dispatcher.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            // Khởi tạo CartBO để lấy thông tin giỏ hàng
            CartBO cartBO = new CartBO();
            HttpSession session = request.getSession();
            Integer idUser = (Integer) session.getAttribute("id_user");
            
            // 1. Lấy thông tin từ form thanh toán
            String firstName = request.getParameter("firstName");
            String lastName = request.getParameter("lastName");
            String address = request.getParameter("address");
            String mobile = request.getParameter("mobile");
            String email = request.getParameter("emailAddress");
            String fullName = firstName + " " + lastName;

            // Kiểm tra người dùng đã đăng nhập hay chưa
            if (idUser != null) {
                // 2. Lấy các mặt hàng trong giỏ hàng của người dùng
                List<Item_Cart> cartItems = cartBO.getCartItems(idUser);
                request.setAttribute("cartItems", cartItems);
                
                // 3. Tính tổng tiền (subtotal)
                double subtotal = 0.0;
                for (Item_Cart item : cartItems) {
                    double price = item.getPrice();
                    int quantity = item.getQuantity();
                    subtotal += price * quantity;
                }

                // 4. Thêm phí vận chuyển
                double total = subtotal + 3.00; // Shipping fee is $3
                

                // 5. Tạo đối tượng CheckOutBO để xử lý thanh toán
                CheckOutBO checkOutBO = new CheckOutBO();
                boolean isSuccess = checkOutBO.processCheckOut(cartItems, fullName, address, mobile, email, total, idUser);

                // 6. Kiểm tra kết quả thanh toán
                if (isSuccess) {
                    // Thanh toán thành công, chuyển hướng đến trang order success
                    response.sendRedirect(request.getContextPath() + "/client/orderSuccess.jsp");
                    cartBO.deletecart(idUser);
                } else {
                    // Thanh toán thất bại, chuyển hướng về trang lỗi
                    response.sendRedirect(request.getContextPath() + "/checkOutError.jsp");
                }
            } else {
                // Người dùng chưa đăng nhập, chuyển hướng đến trang đăng nhập
                response.sendRedirect(request.getContextPath() + "/login.jsp");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/checkOutError.jsp");
        }
    }

}
           
