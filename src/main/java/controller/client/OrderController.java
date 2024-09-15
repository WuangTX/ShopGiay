package controller.client;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.bean.client.Item_Cart;
import model.bean.client.Order;
import model.bo.client.OrderBO;

@WebServlet("/checkorder")
public class OrderController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private OrderBO orderBO;

    public OrderController() {
        this.orderBO = new OrderBO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        // Lấy userId từ session
        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("id_user");

        // Kiểm tra nếu userId là null, điều hướng đến trang đăng nhập
        if (userId == null) {
            // Redirect to login page if the user is not logged in
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;  // Dừng thực thi tiếp
        }

        if ("viewAll".equals(action)) {
            List<Order> orders = orderBO.getOrdersByUserId(userId);
            request.setAttribute("orders", orders);
            request.getRequestDispatcher("client/orders.jsp").forward(request, response);
        } else if ("viewDetails".equals(action)) {
            List<Order> orders = orderBO.getOrdersByUserId(userId);
            request.setAttribute("orders", orders);
            System.out.println("aaaa");
            int idBill = Integer.parseInt(request.getParameter("idBill"));
            System.out.println(idBill+"NÈ");
            List<Item_Cart> order = orderBO.getOrderByIdBill(idBill);
            request.setAttribute("order_item", order);
            request.getRequestDispatcher("client/orders.jsp").forward(request, response);
        }
    }

}
