package model.dao.admin;

import model.bean.admin.ProductBean;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ProductDao {
    private Connection connection;

    public ProductDao() throws SQLException, ClassNotFoundException {
        this.connection = getConnection();
    }

    private Connection getConnection() throws SQLException, ClassNotFoundException {
        Class.forName("com.mysql.jdbc.Driver");
        String url = "jdbc:mysql://localhost:3306/shopgiay?serverTimezone=UTC";
        String user = "root";
        String password = "";
        return DriverManager.getConnection(url, user, password);
    }
    public ProductBean getProductById(int id) throws SQLException {
        String sql = "SELECT * FROM tbproduct WHERE id = ?";
        try (PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setInt(1, id);
            try (ResultSet resultSet = statement.executeQuery()) {
                if (resultSet.next()) {
                    return new ProductBean(
                        resultSet.getInt("id"),
                        resultSet.getString("name"),
                        resultSet.getInt("id_category"),
                        resultSet.getString("describe"),
                        resultSet.getString("image"),
                        resultSet.getInt("price")
                    );
                }
            }
        }
        return null;
    }

 // Thêm sản phẩm
    public boolean addProduct(ProductBean product) throws SQLException {
        String sql = "INSERT INTO tbproduct (name, id_category, `describe`, image, price) VALUES (?, ?, ?, ?, ?)";
        try (PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1, product.getName());
            statement.setInt(2, product.getId_category());
            statement.setString(3, product.getDescribe());
            statement.setString(4, product.getImage()); // Đường dẫn ảnh
            statement.setInt(5, product.getPrice());
            return statement.executeUpdate() > 0;
        }
    }

    // Lấy danh sách sản phẩm
    public List<ProductBean> getAllProducts() throws SQLException {
        List<ProductBean> products = new ArrayList<>();
        String sql = "SELECT * FROM tbproduct";
        try (PreparedStatement statement = connection.prepareStatement(sql);
             ResultSet resultSet = statement.executeQuery()) {

            while (resultSet.next()) {
                ProductBean product = new ProductBean(
                    resultSet.getInt("id"),
                    resultSet.getString("name"),
                    resultSet.getInt("id_category"),
                    resultSet.getString("describe"),
                    resultSet.getString("image"),
                    resultSet.getInt("price")
                );
                products.add(product);
            }
        }
        return products;
    }

    // Sửa sản phẩm
    public boolean updateProduct(ProductBean product) throws SQLException {
        String sql = "UPDATE tbproduct SET name = ?, id_category = ?, `describe` = ?, image = ?, price = ? WHERE id = ?";
        try (PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1, product.getName());
            statement.setInt(2, product.getId_category());
            statement.setString(3, product.getDescribe());
            statement.setString(4, product.getImage());
            statement.setInt(5, product.getPrice());
            statement.setInt(6, product.getId());
            return statement.executeUpdate() > 0;
        }
    }

    // Xóa sản phẩm
    public boolean deleteProduct(int id) throws SQLException {
        String sql = "DELETE FROM tbproduct WHERE id = ?";
        try (PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setInt(1, id);
            return statement.executeUpdate() > 0;
        }
    }
    
}
