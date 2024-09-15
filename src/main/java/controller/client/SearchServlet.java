package controller.client;

import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.annotation.WebServlet;
import model.bean.client.Item_Cart;
import model.bean.client.Order;
import model.bean.client.Product;
import model.bo.client.ProductBo;


@WebServlet("/searchServlet")
public class SearchServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String query = request.getParameter("query"); // Lấy từ khóa tìm kiếm từ request
        String action = request.getParameter("action"); // Lấy hành động tìm kiếm (nếu có)
        ProductBo productBo = new ProductBo();
        List<Product> productList = null;

        try {
            if ("nike".equals(action)) {
                // Tìm kiếm sản phẩm theo danh mục "nike"
                productList = productBo.searchProductsByCategory("nike");
            } else if ("adidas".equals(action)) {
                // Tìm kiếm sản phẩm theo danh mục "adidas"
                productList = productBo.searchProductsByCategory("adidas");
            } else {
                // Tìm kiếm sản phẩm chung theo từ khóa
                productList = productBo.searchProducts(query);
            }

            // Gắn danh sách sản phẩm vào request
            request.setAttribute("productList", productList);

            // Chuyển tiếp tới trang kết quả
            request.getRequestDispatcher("/client/index.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            // Gửi lỗi nếu xảy ra ngoại lệ
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Error occurred while searching products.");
        }
    }
}
