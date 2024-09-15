package model.dao.admin;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import model.bean.admin.OrderDetailBean;

public class OrderDetailDao {

    private Connection connection;

    // Constructor để khởi tạo kết nối
    public OrderDetailDao() throws SQLException, ClassNotFoundException {
        this.connection = getConnection();
    }

    // Phương thức lấy kết nối cơ sở dữ liệu
    private Connection getConnection() throws SQLException, ClassNotFoundException {
        Class.forName("com.mysql.jdbc.Driver"); // Sửa driver MySQL cho phiên bản hiện tại
        String url = "jdbc:mysql://localhost:3306/shopgiay?serverTimezone=UTC";
        String user = "root";
        String password = "";
        return DriverManager.getConnection(url, user, password);
    }

    // Lấy chi tiết sản phẩm trong đơn hàng
    public List<OrderDetailBean> getOrderDetailsByBillId(int idBill) throws SQLException {
        List<OrderDetailBean> orderDetails = new ArrayList<>();
        String sql = "SELECT * FROM tborderdetail WHERE id_bill = ?"; // Kiểm tra lại tên bảng tborderdetail

        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setInt(1, idBill);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    OrderDetailBean detail = new OrderDetailBean(
                        rs.getInt("id_bill"),
                        rs.getString("nameproduct"),
                        rs.getInt("quantity"),
                        rs.getDouble("price"),
                        rs.getDouble("total")
                    );
                    orderDetails.add(detail);
                }
            }
        }
        return orderDetails;
    }
}
