package controller.guests;

import model.bean.guests.PlaceOrderNoLoginBEAN;
import model.bo.guests.PlaceOrderNoLoginBO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.Timestamp;

@WebServlet("/PlaceOrderNoLoginServlet")
public class PlaceOrderNoLoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            HttpSession session = request.getSession();

            // Lấy thông tin từ form
            String firstName = request.getParameter("firstName");
            String lastName = request.getParameter("lastName");
            String address = request.getParameter("address");
            String mobile = request.getParameter("mobile");
            String email = request.getParameter("email");
            String fullName = firstName + " " + lastName;

            double total = 100.0; // Ví dụ tổng tiền (tùy chỉnh)

            // Tạo đối tượng BEAN
            PlaceOrderNoLoginBEAN order = new PlaceOrderNoLoginBEAN(fullName, address, mobile, email, total, new Timestamp(System.currentTimeMillis()));

            // Gọi BO để xử lý logic
            PlaceOrderNoLoginBO orderBO = new PlaceOrderNoLoginBO();
            int orderId = orderBO.placeOrder(order);

            if (orderId > 0) {
                session.removeAttribute("cart");
                response.sendRedirect("orderSuccess.jsp");
            } else {
                response.sendRedirect("checkOutNoLogin.jsp?error=true");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("checkOutNoLogin.jsp?error=true");
        }
    }
}
