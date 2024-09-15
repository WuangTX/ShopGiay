package model.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import model.bean.client.User;
import model.dao.client.DBConnection;

public class CheckDAO {

    // Kiểm tra người dùng và lấy thông tin
    public User getUser(String username, String password) throws ClassNotFoundException, SQLException {
        String sql = "SELECT u.id, u.username, r.role " +
                     "FROM tbuser u " +
                     "JOIN tbrole r ON u.role = r.id " +
                     "WHERE u.username = ? AND u.password = ?";
        try (
            Connection conn = DBConnection.getConnection();
            PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, username);
            stmt.setString(2, password);
            
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                int id = rs.getInt("id");
                String role = rs.getString("role");
                return new User(id, username, role);
            }
        }
        return null; // Trả về null nếu không tìm thấy người dùng
    }
}
