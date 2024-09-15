package model.dao.guests;

import model.bean.guests.PlaceOrderNoLoginBEAN;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class PlaceOrderNoLoginDAO {
    public int saveOrder(PlaceOrderNoLoginBEAN order) throws SQLException {
        String sql = "INSERT INTO tborder (name, address, mobile, email, total, created_at) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, PreparedStatement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, order.getFullName());
            ps.setString(2, order.getAddress());
            ps.setString(3, order.getMobile());
            ps.setString(4, order.getEmail());
            ps.setDouble(5, order.getTotal());
            ps.setTimestamp(6, order.getCreatedAt());

            ps.executeUpdate();
            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) {
                return rs.getInt(1);
            }
        }
        return 0;
    }
}
