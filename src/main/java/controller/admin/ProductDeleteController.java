package controller.admin;


import java.io.IOException;
import java.sql.SQLException;

import model.bo.admin.ProductBO;
import model.bo.admin.UserBO;
import model.bean.admin.ProductBean;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
 
@WebServlet("/dashboard/product/delete/*")
public class ProductDeleteController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Hiển thị trang xác nhận xóa
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
        	// Lấy ID từ URL
            String pathInfo = request.getPathInfo(); // "/1"
            int productId = Integer.parseInt(pathInfo.substring(1)); // Bỏ dấu "/"
            ProductBO ProductBO = new ProductBO();
            ProductBean product = ProductBO.getProductDetails(productId);  // Lấy thông tin người dùng
            request.setAttribute("product", product);  // Đưa thông tin vào request để hiển thị trên JSP
        } catch (Exception e) {
            e.printStackTrace();
        }
        // Chuyển tiếp đến trang xác nhận xóa
        RequestDispatcher dispatcher = request.getRequestDispatcher("/admin/product/delete.jsp");
        dispatcher.forward(request, response);
    }

    // Xử lý yêu cầu xóa product khi người dùng nhấn "Confirm"
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
        	// Lấy ID từ URL
            String pathInfo = request.getPathInfo(); // "/1"
            int productId = Integer.parseInt(pathInfo.substring(1)); // Bỏ dấu "/"
            ProductBO productBO = new ProductBO();
            boolean isDeleted = productBO.deleteProduct(productId);  // Xóa người dùng

            if (isDeleted) {
                response.sendRedirect("/ShopGiay/dashboard/product");  // Chuyển hướng về danh sách người dùng
            } else {
                response.sendRedirect("/ShopGiay/dashboard/product?success=false");  // Nếu không thành công
            }
        } catch (NumberFormatException | SQLException | ClassNotFoundException e) {
            e.printStackTrace();
            response.sendRedirect("/ShopGiay/dashboard/product?error=true");  // Nếu có lỗi
        }
    }
}
