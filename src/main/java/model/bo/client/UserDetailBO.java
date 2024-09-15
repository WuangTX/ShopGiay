package model.bo.client;

import java.util.List;
import model.bean.client.UserDetail;
import model.dao.client.UserDetailDAO;

public class UserDetailBO {
    private UserDetailDAO userDetailDAO;

    public UserDetailBO() {
        userDetailDAO = new UserDetailDAO();
    }

    // Lấy thông tin chi tiết người dùng dựa trên id_user
    public List<UserDetail> getUserDetailsById(int idUser) {
        return userDetailDAO.getUserDetailsById(idUser);
    }
    
    public boolean updateUserProfile(UserDetail userDetail) {
        return userDetailDAO.updateUserDetails(userDetail);
    }
}
