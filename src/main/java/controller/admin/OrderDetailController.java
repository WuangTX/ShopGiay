package controller.admin;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import model.bo.admin.OrderBO;
import model.bo.admin.OrderDetailBO;
import model.bean.admin.OrderBean;
import model.bean.admin.OrderDetailBean;

@WebServlet("/dashboard/order/detail/*")
public class OrderDetailController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private OrderBO orderBO;
    private OrderDetailBO orderDetailBO;

    @Override
    public void init() {
        try {
			orderBO = new OrderBO();
		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
        orderDetailBO = new OrderDetailBO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
        	 // Lấy ID đơn hàng từ tham số
        	String pathInfo = request.getPathInfo(); // Lấy phần "/1"
            int idBill = Integer.parseInt(pathInfo.substring(1)); // Lấy ID từ UR
        	
            
            // Lấy thông tin đơn hàng và chi tiết đơn hàng từ cơ sở dữ liệu
            OrderBean order = orderBO.getOrderById(idBill);
            List<OrderDetailBean> orderDetails = orderDetailBO.getOrderDetailsByBillId(idBill);
            
            // Gửi thông tin đơn hàng và chi tiết đến JSP
            request.setAttribute("order", order);
            request.setAttribute("orderDetails", orderDetails);
            
            // Forward đến trang chi tiết đơn hàng
            RequestDispatcher dispatcher = request.getRequestDispatcher("/admin/order/detail.jsp");
            dispatcher.forward(request, response);
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Có lỗi xảy ra khi lấy dữ liệu chi tiết đơn hàng");
        }
    }
}
