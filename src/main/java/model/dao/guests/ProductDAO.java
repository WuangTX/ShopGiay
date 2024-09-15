package model.dao.guests;

import model.bean.guests.Product;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ProductDAO {
	
    // Lấy tất cả sản phẩm
    public List<Product> getAllProducts() throws SQLException, ClassNotFoundException {
        List<Product> productList = new ArrayList<>();
        String sql = "SELECT p.id, p.name, p.price, p.image, p.describe, c.name AS category " +
                     "FROM tbproduct p " +
                     "JOIN tbcategory c ON p.id_category = c.id";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                int id = rs.getInt("id");
                String name = rs.getString("name");
                double price = rs.getDouble("price");
                String image = rs.getString("image");
                String describe = rs.getString("describe");
                String category = rs.getString("category");

                Product product = new Product(id, name, price, image, describe, category);
                productList.add(product);
            }
        }
        return productList;
    }

    // Lấy sản phẩm theo danh mục (id_category)
    public List<Product> getProductsByCategory(int idCategory) throws SQLException, ClassNotFoundException {
        List<Product> productList = new ArrayList<>();
        String sql = "SELECT p.id, p.name, p.price, p.image, p.describe, c.name AS category " +
                     "FROM tbproduct p " +
                     "JOIN tbcategory c ON p.id_category = c.id " +
                     "WHERE p.id_category = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, idCategory);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    int id = rs.getInt("id");
                    String name = rs.getString("name");
                    double price = rs.getDouble("price");
                    String image = rs.getString("image");
                    String describe = rs.getString("describe");
                    String category = rs.getString("category");

                    Product product = new Product(id, name, price, image, describe, category);
                    productList.add(product);
                }
            }
        }
        return productList;
    }
}
