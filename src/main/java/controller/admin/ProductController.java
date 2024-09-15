package controller.admin;


import java.io.IOException;
import java.util.List;

import model.bo.admin.ProductBO;
import model.bean.admin.ProductBean;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
 
@WebServlet("/dashboard/product")
public class ProductController extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            ProductBO productBO = new ProductBO();
            List<ProductBean> products = productBO.getAllProducts();
            request.setAttribute("products", products);
            request.getRequestDispatcher("/admin/product/show.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("/dashboard?error=true");
        }
    }
}


