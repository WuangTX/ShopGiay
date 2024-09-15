package controller.admin;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

import model.bo.admin.ProductBO;
import model.bo.admin.UserBO;
import model.bean.admin.ProductBean;
import model.bean.admin.UserBean;

@WebServlet("/dashboard/product/update/*")
public class ProductUpdateController extends HttpServlet {
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
        	// Lấy ID từ URL
            String pathInfo = request.getPathInfo(); // "/1"
            int productId = Integer.parseInt(pathInfo.substring(1)); // Bỏ dấu "/"
        	
            ProductBO productBO = new ProductBO();
            ProductBean product = productBO.getProductDetails(productId);
            request.setAttribute("product", product);
            RequestDispatcher dispatcher = request.getRequestDispatcher("/admin/product/update.jsp");
            dispatcher.forward(request, response);
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
        	 // Lấy ID từ URL
            String pathInfo = request.getPathInfo(); // "/1"
            int productId = Integer.parseInt(pathInfo.substring(1)); // Bỏ dấu "/"
            
            String name = request.getParameter("name");
            int id_category = Integer.parseInt(request.getParameter("id_category"));
            String describe = request.getParameter("describe");
            String image = request.getParameter("image");
            int price = Integer.parseInt(request.getParameter("price"));

            ProductBean product = new ProductBean(productId ,name, id_category, describe, image, price);
            
            
            ProductBO productBO = new ProductBO();
            boolean isUpdated = productBO.updateProduct(product);

            if (isUpdated) {
                // Chuyển hướng về trang danh sách người dùng sau khi cập nhật thành công
                response.sendRedirect("/ShopGiay/dashboard/product");
            } else {
                // Thông báo lỗi nếu cập nhật thất bại
                request.setAttribute("error", "Cập nhật không thành công");
                request.getRequestDispatcher("/ShopGiay/dashboard/product/show.jsp").forward(request, response);
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }
    }
}
