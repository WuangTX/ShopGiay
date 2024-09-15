package model.bo.admin;

import java.sql.Connection;
import java.sql.SQLException;
import java.util.List;

import model.dao.admin.UserDao;
import model.bean.admin.UserBean;

public class UserBO {
    private Connection connection;
    private UserDao userDao;

    // Constructor khởi tạo kết nối và userDao
    public UserBO() throws SQLException, ClassNotFoundException {
        try {
            connection = UserDao.getConnection();
            userDao = new UserDao();  // Khởi tạo userDao sau khi kết nối thành công
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
            throw new SQLException("Database connection error", e);  // Ném lỗi ra ngoài
        }
    }

    // Phương thức lấy tất cả người dùng
    public List<UserBean> getAllUsers() throws SQLException {
        return userDao.getAllUsers();  // Gọi phương thức từ UserDao để lấy danh sách người dùng
    }
    
    public UserBean getUserDetails(int userId) {
        try {
            return userDao.getUserById(userId);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    public boolean updateUser(UserBean user) throws Exception {
        return userDao.updateUser(user);
    }
    public boolean deleteUser(int id) throws SQLException {
        return userDao.deleteUserById(id);
    }
    public boolean addUser(UserBean user) throws SQLException {
        return userDao.addUser(user);
    }
}
