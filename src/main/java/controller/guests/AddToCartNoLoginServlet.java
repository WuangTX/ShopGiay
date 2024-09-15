package controller.guests;

import model.bean.guests.AddToCartNoLoginBEAN;
import model.bo.guests.AddToCartNoLoginBO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

@WebServlet("/AddToCartNoLoginServlet")
public class AddToCartNoLoginServlet extends HttpServlet {
    private AddToCartNoLoginBO cartBO = new AddToCartNoLoginBO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();

        // Lấy thông tin sản phẩm từ request
        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        double price = Double.parseDouble(request.getParameter("price"));
        String image = request.getParameter("image");

        // Tạo đối tượng BEAN cho sản phẩm
        AddToCartNoLoginBEAN productBean = new AddToCartNoLoginBEAN(id, name, price, image, 1);

        // Tạo giỏ hàng nếu chưa tồn tại
        List<Map<String, Object>> cart = (List<Map<String, Object>>) session.getAttribute("cart");
        if (cart == null) {
            cart = new ArrayList<>();
        }

        // Gọi BO để xử lý logic thêm sản phẩm vào giỏ hàng
        cartBO.addProductToCart(cart, productBean);

        // Lưu giỏ hàng vào session
        session.setAttribute("cart", cart);

        // Phản hồi thành công
        response.setContentType("text/plain");
        response.getWriter().write("success");
    }
}
