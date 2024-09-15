package controller.client;

import model.bean.client.Product;
import model.bo.client.ProductBo;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;

import jakarta.servlet.annotation.WebServlet;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
@WebServlet("/productList")
public class ProductController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ProductBo productBO = new ProductBo();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	 HttpSession session = request.getSession();
         Integer idUser = (Integer) session.getAttribute("id_user");
         System.out.println(idUser);
         
         if (idUser != null) {
        	 try {
                 // Lấy danh sách sản phẩm từ Business Object (BO)
                 List<Product> productList = productBO.getAllProducts();
                 
                 
                 // Kiểm tra danh sách sản phẩm có null hoặc rỗng không
                 if (productList == null || productList.isEmpty()) {
                     System.out.println("Không có sản phẩm.");
                 }
                 // Đưa danh sách sản phẩm vào request attribute
                 request.setAttribute("productList", productList);
                 

                 // Chuyển tiếp tới trang index.jsp để hiển thị sản phẩm
                 request.getRequestDispatcher("/client/index.jsp").forward(request, response);
             } catch (SQLException | ClassNotFoundException e) {
                 e.printStackTrace();
                 response.sendRedirect("errorPage.jsp"); // Điều hướng đến trang lỗi nếu có vấn đề
             }
             
         } else {
             // Chuyển hướng về trang đăng nhập nếu chưa đăng nhập
             response.sendRedirect(request.getContextPath() +"/login.jsp");
             return;
         }
    	
    }
}
