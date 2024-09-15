package controller.admin;

import java.io.IOException;
import java.util.List;

import model.bean.admin.OrderBean;
import model.bo.admin.OrderBO;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/dashboard/order")
public class OrderController extends HttpServlet {


    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
        	OrderBO OrderBO = new OrderBO();
        	// Lấy danh sách đơn hàng từ cơ sở dữ liệu
        	List<OrderBean> orders = OrderBO.getAllOrders();
         // Gửi danh sách đơn hàng đến JSP
            request.setAttribute("orders", orders);
            request.getRequestDispatcher("/admin/order/show.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("/dashboard?error=true");
		}
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}
