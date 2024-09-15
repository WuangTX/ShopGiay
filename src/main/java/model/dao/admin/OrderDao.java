package model.dao.admin;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;


	
import model.bean.admin.OrderBean;

public class OrderDao {
    private Connection connection;

    // Constructor để khởi tạo kết nối
    public OrderDao() throws SQLException, ClassNotFoundException {
        this.connection = getConnection();
    }

    // Phương thức lấy kết nối cơ sở dữ liệu
    private Connection getConnection() throws SQLException, ClassNotFoundException {
        Class.forName("com.mysql.jdbc.Driver"); // Sửa lại driver cho MySQL hiện tại
        String url = "jdbc:mysql://localhost:3306/shopgiay?serverTimezone=UTC";
        String user = "root";
        String password = "";
        return DriverManager.getConnection(url, user, password);
    }

    // Lấy tất cả đơn hàng
    public List<OrderBean> getAllOrders() throws SQLException {
        List<OrderBean> orders = new ArrayList<>();
        String sql = "SELECT * FROM tborder"; // Kiểm tra lại tên bảng tborder có đúng không

        try (PreparedStatement statement = connection.prepareStatement(sql);
             ResultSet resultSet = statement.executeQuery()) {
            while (resultSet.next()) {
                OrderBean order = new OrderBean(
                    resultSet.getInt("id_bill"),
                    resultSet.getString("name"),
                    resultSet.getString("address"),
                    resultSet.getString("mobile"),
                    resultSet.getString("email"),
                    resultSet.getString("status"),
                    resultSet.getDouble("total"),
                    resultSet.getString("created_at")
                );
                orders.add(order);
            }
        }
        return orders;
    }

    // Lấy chi tiết đơn hàng theo ID
    public OrderBean getOrderById(int idBill) throws SQLException {
        OrderBean order = null;
        String query = "SELECT * FROM tborder WHERE id_bill = ?"; // Đảm bảo tên bảng đúng

        try (PreparedStatement stmt = connection.prepareStatement(query)) {
            stmt.setInt(1, idBill);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    order = new OrderBean(
                        rs.getInt("id_bill"),
                        rs.getString("name"),
                        rs.getString("address"),
                        rs.getString("mobile"),
                        rs.getString("email"),
                        rs.getString("status"),
                        rs.getDouble("total"),
                        rs.getString("created_at")
                    );
                }
            }
        }
        return order;
    }

    public boolean updateOrderStatus(int idBill, String status) throws SQLException {
        String query = "UPDATE tborder SET status = ? WHERE id_bill = ?";
        try (PreparedStatement stmt = connection.prepareStatement(query)) {
            stmt.setString(1, status);
            stmt.setInt(2, idBill);
            int rowsAffected = stmt.executeUpdate();
            return rowsAffected > 0; // Trả về true nếu cập nhật thành công
        }
    }
}
