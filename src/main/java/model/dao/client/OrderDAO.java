package model.dao.client;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import model.bean.client.Item_Cart;
import model.bean.client.Order;
public class OrderDAO {
    private Connection conn;

    // Constructor để kết nối CSDL
    public OrderDAO(Connection conn) {
        this.conn = conn;
    }

    // Lấy danh sách hóa đơn theo user_id
    public List<Order> getOrdersByUserId(int userId) {
        List<Order> orders = new ArrayList<>();
        String sql = "SELECT * FROM tborder WHERE user_id = ?";

        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Order order = new Order(
                    rs.getInt("id_bill"),
                    rs.getInt("user_id"),
                    rs.getString("name"),
                    rs.getString("address"),
                    rs.getString("mobile"),
                    rs.getString("email"),
                    rs.getString("status"),
                    rs.getDouble("total"),
                    rs.getString("created_at")
                );
                orders.add(order);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return orders;
    }

    // Lấy hóa đơn dựa trên idBill và danh sách sản phẩm trong hóa đơn
    public List<Item_Cart> getOrderByIdBill(int idBill) {
        List<Item_Cart> productList = new ArrayList<>();  // Khởi tạo danh sách sản phẩm

        String sql = "SELECT p.id AS product_id, p.image AS product_image, p.name AS product_name, p.price AS product_price, " +
                     "d.quantity AS quantity, d.total AS total_amount " +
                     "FROM tborderdetail d " +
                     "JOIN tbproduct p ON d.nameproduct = p.name " +
                     "JOIN tborder b ON b.id_bill = d.id_bill " +
                     "WHERE d.id_bill = ?;";

        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, idBill);  // Gán idBill vào câu lệnh SQL
            ResultSet rs = ps.executeQuery();

            // Lặp qua các kết quả trả về từ query và tạo các đối tượng Item_Cart
            while (rs.next()) {
                Item_Cart product = new Item_Cart(
                    rs.getInt("product_id"),
                    rs.getString("product_image"),
                    rs.getString("product_name"),
                    rs.getDouble("product_price"),
                    rs.getInt("quantity"),
                    rs.getDouble("total_amount")
                );
                productList.add(product);  // Thêm sản phẩm vào danh sách
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return productList;  // Trả về danh sách sản phẩm
    }

}
