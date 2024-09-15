package controller.admin;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

import model.bo.admin.OrderBO;

import model.bean.admin.OrderBean;


@WebServlet("/dashboard/order/updatestatus/*")
public class OrderUpdateController extends HttpServlet {
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
        	// Lấy ID từ URL
            String pathInfo = request.getPathInfo(); // "/1"
            int order_id = Integer.parseInt(pathInfo.substring(1)); // Bỏ dấu "/"
        	
            OrderBO orderBO = new OrderBO();
            OrderBean order = orderBO.getOrderById(order_id);
            request.setAttribute("status", order);
            RequestDispatcher dispatcher = request.getRequestDispatcher("/admin/order/update.jsp");
            dispatcher.forward(request, response);
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
        	 // Lấy ID từ URL
            String pathInfo = request.getPathInfo(); // "/1"
            int idBill = Integer.parseInt(pathInfo.substring(1)); // Bỏ dấu "/"
            
            String status = request.getParameter("status");
            OrderBO orderBO = new OrderBO();
            boolean isUpdated = orderBO.updateOrderStatus(idBill, status);


            if (isUpdated) {
                // Chuyển hướng về trang danh sách người dùng sau khi cập nhật thành công
                response.sendRedirect("/ShopGiay/dashboard/order");
            } else {
                // Thông báo lỗi nếu cập nhật thất bại
                request.setAttribute("error", "Cập nhật không thành công");
                request.getRequestDispatcher("/ShopGiay/dashboard/order/show.jsp").forward(request, response);
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }
    }
}
