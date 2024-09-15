package controller.guests;

import jakarta.servlet.ServletException;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.bean.guests.Product;
import model.dao.guests.ProductDAO;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

@WebServlet("/LoadProductsServlet")
public class LoadProductsServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html; charset=UTF-8");
        PrintWriter out = response.getWriter();
        
        // Lấy id_category từ yêu cầu
        String categoryId = request.getParameter("id_category");
        
        try {
            List<Product> products;
            ProductDAO productDAO = new ProductDAO();
            
            // Nếu categoryId null, lấy tất cả sản phẩm
            if (categoryId == null || categoryId.isEmpty()) {
                products = productDAO.getAllProducts();
            } else {
                int idCategory = Integer.parseInt(categoryId);
                products = productDAO.getProductsByCategory(idCategory);
            }
            
            // Render danh sách sản phẩm ra HTML
            for (Product product : products) {
                out.println("<div class='col-md-6 col-lg-4 col-xl-3'>");
                out.println("    <div class='rounded position-relative fruite-item'>");
                out.println("        <div class='fruite-img'>");
                out.println("            <img src='" + product.getImage() + "' class='img-fluid w-100 rounded-top' alt='" + product.getName() + "'>");
                out.println("        </div>");
                out.println("        <div class='text-white bg-secondary px-3 py-1 rounded position-absolute' style='top: 10px; left: 10px;'>");
                out.println("            " + product.getCategory());
                out.println("        </div>");
                out.println("        <div class='p-4 border border-secondary border-top-0 rounded-bottom'>");
                out.println("            <h4>" + product.getName() + "</h4>");
                out.println("            <p>" + product.getDescribe() + "</p>");
                out.println("            <div class='d-flex justify-content-between flex-lg-wrap'>");
                out.println("                <p class='text-dark fs-5 fw-bold mb-0'>");
                out.println("                   $ " + product.getPrice());
                out.println("   	             </p>");
                out.println("                <a href='#' class='btn border border-secondary rounded-pill px-3 text-primary'>");
                out.println("                    <i class='fa fa-shopping-bag me-2 text-primary'></i> Add to cart");
                out.println("                </a>");
                out.println("            </div>");
                out.println("        </div>");
                out.println("    </div>");
                out.println("</div>");
            }
        } catch (Exception e) {
            e.printStackTrace();
            out.println("<p>Không có sản phẩm nào để hiển thị.</p>");
        }
    }
}
