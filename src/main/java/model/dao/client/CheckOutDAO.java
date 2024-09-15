package model.dao.client;

import java.sql.*;
import java.util.List;

import model.bean.client.Item_Cart;

public class CheckOutDAO {

    // Phương thức thực hiện checkout và lưu thông tin đơn hàng
    public boolean processCheckOut(List<Item_Cart> cart, String fullName, String address, 
                                   String mobile, String email, double total,int user_id) {
        Connection conn = null;
        PreparedStatement psBill = null;
        PreparedStatement psBillDetail = null;
        ResultSet rs = null;

        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false); // Bắt đầu transaction

            // 3. Thêm thông tin vào bảng tbbill
            String sqlBill = "INSERT INTO tborder (user_id, name, address, mobile, email, total, created_at) VALUES (?, ?, ?, ?, ?, ?, ?)";
            psBill = conn.prepareStatement(sqlBill, PreparedStatement.RETURN_GENERATED_KEYS);
            psBill.setInt(1, user_id);
            psBill.setString(2, fullName);
            psBill.setString(3, address);
            psBill.setString(4, mobile);
            psBill.setString(5, email);
            psBill.setDouble(6, total);
            psBill.setTimestamp(7, new Timestamp(System.currentTimeMillis()));
            psBill.executeUpdate();

            // Lấy idBill được tạo ra
            rs = psBill.getGeneratedKeys();
            int idBill = 0;
            if (rs.next()) {
                idBill = rs.getInt(1);
            }

            // 4. Thêm thông tin sản phẩm vào bảng tbbilldetail
            String sqlBillDetail = "INSERT INTO tborderdetail (id_bill, nameproduct, price, quantity, total) VALUES (?, ?, ?, ?, ?)";
            psBillDetail = conn.prepareStatement(sqlBillDetail);

            for (Item_Cart product : cart) {
                String nameProduct = product.getName();
                double price = product.getPrice();
                int quantity = product.getQuantity();
                double productTotal = price * quantity;

                psBillDetail.setInt(1, idBill);
                psBillDetail.setString(2, nameProduct);
                psBillDetail.setDouble(3, price);
                psBillDetail.setInt(4, quantity);
                psBillDetail.setDouble(5, productTotal);
                psBillDetail.addBatch();
            }

            // Thực hiện batch insert
            psBillDetail.executeBatch();

            // 5. Commit transaction sau khi thực hiện xong
            conn.commit();
            return true;

        } catch (SQLException e) {
            e.printStackTrace();
            try {
                if (conn != null) {
                    conn.rollback(); // Rollback nếu có lỗi
                }
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
            return false;

        } finally {
            try {
                if (rs != null) rs.close();
                if (psBill != null) psBill.close();
                if (psBillDetail != null) psBillDetail.close();
                if (conn != null) conn.close(); // Đảm bảo đóng connection
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}
