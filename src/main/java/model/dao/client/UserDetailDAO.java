package model.dao.client;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import model.bean.client.UserDetail;

public class UserDetailDAO {

    // Phương thức lấy thông tin chi tiết người dùng
    public List<UserDetail> getUserDetailsById(int idUser) {
        List<UserDetail> userDetails = new ArrayList<>();
        String sql = "SELECT * FROM tbuserdetail WHERE id_user = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
             
            ps.setInt(1, idUser);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                UserDetail userDetail = new UserDetail();
                userDetail.setFirstName(rs.getString("first_name"));
                userDetail.setLastName(rs.getString("last_name"));
                userDetail.setAdress(rs.getString("adress"));
                userDetail.setMobile(rs.getInt("mobile"));
                userDetail.setEmailAddress(rs.getString("email_address"));
                userDetail.setIdUser(rs.getInt("id_user"));

                userDetails.add(userDetail);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return userDetails;
    }
    
    public boolean updateUserDetails(UserDetail userDetail) {
        // Kiểm tra nếu người dùng đã có thông tin trong CSDL
        String checkSql = "SELECT COUNT(*) FROM tbuserdetail WHERE id_user = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement checkPs = conn.prepareStatement(checkSql)) {
            
            checkPs.setInt(1, userDetail.getIdUser());
            ResultSet rs = checkPs.executeQuery();
            
            if (rs.next() && rs.getInt(1) > 0) {
                // Nếu đã có thông tin, thực hiện UPDATE
                String updateSql = "UPDATE tbuserdetail SET first_name = ?, last_name = ?, adress = ?,  mobile = ?, email_address = ? WHERE id_user = ?";
                
                try (PreparedStatement updatePs = conn.prepareStatement(updateSql)) {
                    updatePs.setString(1, userDetail.getFirstName());
                    updatePs.setString(2, userDetail.getLastName());
                    updatePs.setString(3, userDetail.getAdress());
                    updatePs.setInt(4, userDetail.getMobile());
                    updatePs.setString(5, userDetail.getEmailAddress());
                    updatePs.setInt(6, userDetail.getIdUser());
                    
                    int rowsUpdated = updatePs.executeUpdate();
                    return rowsUpdated > 0;
                }
            } else {
                // Nếu chưa có thông tin, thực hiện INSERT
                String insertSql = "INSERT INTO tbuserdetail (id_user, first_name, last_name, adress, mobile, email_address) VALUES (?, ?, ?, ?, ?, ?)";
                
                try (PreparedStatement insertPs = conn.prepareStatement(insertSql)) {
                    insertPs.setInt(1, userDetail.getIdUser());
                    insertPs.setString(2, userDetail.getFirstName());
                    insertPs.setString(3, userDetail.getLastName());
                    insertPs.setString(4, userDetail.getAdress());
                    insertPs.setInt(5, userDetail.getMobile());
                    insertPs.setString(6, userDetail.getEmailAddress());
                    
                    int rowsInserted = insertPs.executeUpdate();
                    return rowsInserted > 0;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }


}
