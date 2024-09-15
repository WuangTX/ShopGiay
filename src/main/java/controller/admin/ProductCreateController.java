package controller.admin;


import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

import java.io.File;
import java.io.IOException;
import java.sql.SQLException;

import model.bo.admin.ProductBO;

import model.bean.admin.ProductBean;


 
@WebServlet("/dashboard/product/create")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024 * 2, // 2MB
        maxFileSize = 1024 * 1024 * 10,      // 10MB
        maxRequestSize = 1024 * 1024 * 50    // 50MB
)
public class ProductCreateController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final String UPLOAD_DIR = "images";
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        RequestDispatcher dispatcher = request.getRequestDispatcher("/admin/product/create.jsp");
        dispatcher.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            // Lấy thông tin từ form
            String name = request.getParameter("name");
            int idCategory = Integer.parseInt(request.getParameter("id_category"));
            String describe = request.getParameter("describe");
            int price = Integer.parseInt(request.getParameter("price"));

            // Xử lý upload ảnh
            String uploadPath = "C:\\Users\\ASUS-PRO\\eclipse-workspace\\ShopGiay\\src\\main\\webapp\\images";
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) {
                uploadDir.mkdir(); // Tạo thư mục nếu chưa tồn tại
            }
            System.out.println("Upload Path: " + uploadPath);

            String imagePath = null;
            for (Part part : request.getParts()) {	
                if (part.getName().equals("image") && part.getSize() > 0) {
                    String fileName = extractFileName(part);
                    imagePath = UPLOAD_DIR + File.separator + fileName; 
                    part.write(uploadPath + File.separator + fileName); // Lưu ảnh vào thư mục
                }
            }

            if (imagePath == null) {
                throw new IllegalArgumentException("Image is required.");
            }

            // Tạo đối tượng ProductBean
            ProductBean product = new ProductBean(0, name, idCategory, describe, imagePath, price);

            // Sử dụng ProductBo để thêm sản phẩm
            ProductBO productBO = new ProductBO();
            boolean isAdded = productBO.addProduct(product);

            if (isAdded) {
                response.sendRedirect("/ShopGiay/dashboard/product"); // Chuyển hướng nếu thêm thành công
            } else {
                request.setAttribute("errorMessage", "Failed to add product.");
                request.getRequestDispatcher("/ShopGiay/dashboard/product").forward(request, response);
            }

        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
            request.getRequestDispatcher("addProduct.jsp").forward(request, response);
        } catch (IllegalArgumentException e) {
            request.setAttribute("errorMessage", e.getMessage());
            request.getRequestDispatcher("addProduct.jsp").forward(request, response);
        }
    }

    // Lấy tên file từ Part
    private String extractFileName(Part part) {
        String contentDisp = part.getHeader("content-disposition");
        for (String content : contentDisp.split(";")) {
            if (content.trim().startsWith("filename")) {
                return content.substring(content.indexOf("=") + 2, content.length() - 1);
            }
        }
        return null;
    }
}

