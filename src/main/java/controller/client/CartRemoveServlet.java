package controller.client;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.bo.client.CartBO;


@WebServlet("/cart/remove")
public class CartRemoveServlet extends HttpServlet {

    private CartBO cartBO;

    @Override
    public void init() throws ServletException {
        super.init();
        cartBO = new CartBO(); // Khởi tạo BO
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        // Lấy id sản phẩm từ tham số request
        String productIdParam = request.getParameter("id");
        boolean isRemoved = false;

        try {
            int productId = Integer.parseInt(productIdParam); // Chuyển đổi tham số thành số nguyên
            isRemoved = cartBO.removeProduct(productId); // Sử dụng BO để xử lý logic nghiệp vụ
        } catch (NumberFormatException e) {
            e.printStackTrace();
        }

        response.sendRedirect(request.getContextPath() +"/ShowCart");
    }
}
