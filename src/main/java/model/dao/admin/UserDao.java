package model.dao.admin;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.bean.admin.UserBean;

public class UserDao {
    private Connection connection;

    // Constructor khởi tạo kết nối
    public UserDao() throws SQLException, ClassNotFoundException {
        this.connection = getConnection();  // Đảm bảo gọi phương thức kết nối
    }

    // Kết nối Database
    public static Connection getConnection() throws SQLException, ClassNotFoundException {
        // Nếu bạn sử dụng MySQL Connector/J 8.x trở lên, không cần nạp driver
    	Class.forName("com.mysql.jdbc.Driver");


        // Cấu hình chuỗi kết nối
        String url = "jdbc:mysql://localhost:3306/shopgiay?serverTimezone=UTC"; // Đảm bảo thêm ?serverTimezone=UTC
        String user = "root"; // Tên người dùng của bạn
        String password = ""; // Mật khẩu của bạn

        // Tạo kết nối với cơ sở dữ liệu
        return DriverManager.getConnection(url, user, password);
    }

    // Lấy danh sách tất cả người dùng
    public List<UserBean> getAllUsers() throws SQLException {
        List<UserBean> 	userList = new ArrayList<>();
        String sql = "SELECT * FROM tbuser";

        if (connection != null) {
            Statement statement = connection.createStatement();
            ResultSet resultSet = statement.executeQuery(sql);

            while (resultSet.next()) {
                int id = resultSet.getInt("id");
                String username = resultSet.getString("username");
                String password = resultSet.getString("password");
                int role = resultSet.getInt("role");

                UserBean user = new UserBean(id, username, password, role);
                userList.add(user);
            }
        } else {
            System.out.println("Kết nối cơ sở dữ liệu không thành công.");
        }

        return userList;
    }
    
    public UserBean getUserById(int userId) throws SQLException {
        UserBean user = null;
        String sql = "SELECT * FROM tbuser WHERE id = ?";
        if (connection != null) {
            try (PreparedStatement preparedStatement = connection.prepareStatement(sql)) {
                preparedStatement.setInt(1, userId);
                try (ResultSet resultSet = preparedStatement.executeQuery()) {
                    if (resultSet.next()) {
                        int id = resultSet.getInt("id");
                        String username = resultSet.getString("username");
                        String password = resultSet.getString("password");
                        int role = resultSet.getInt("role");
                        user = new UserBean(id, username, password, role);
                    }
                }
            }
        }
        return user;
    }
    
    public boolean updateUser(UserBean user) throws Exception {
        String sql = "UPDATE tbuser SET username = ?, password = ?, role = ? WHERE id = ?";
        PreparedStatement statement = connection.prepareStatement(sql);
        statement.setString(1, user.getUsername());
        statement.setString(2, user.getPassword());
        statement.setInt(3, user.getRole());
        statement.setInt(4, user.getId());

        return statement.executeUpdate() > 0;
    }
    public boolean deleteUserById(int id) throws SQLException {
        String sql = "DELETE FROM tbuser WHERE id = ?";
        if (connection != null) {
            try (PreparedStatement preparedStatement = connection.prepareStatement(sql)) {
                preparedStatement.setInt(1, id);
                int rowsAffected = preparedStatement.executeUpdate();
                return rowsAffected > 0; // Trả về true nếu xóa thành công
            }
        }
        return false;
    }
 // Thêm người dùng mới vào cơ sở dữ liệu
    public boolean addUser(UserBean user) throws SQLException {
        String sql = "INSERT INTO tbuser (username, password, role) VALUES (?, ?, ?)";
        try (PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1, user.getUsername());
            statement.setString(2, user.getPassword());
            statement.setInt(3, user.getRole());

            int rowsAffected = statement.executeUpdate();
            return rowsAffected > 0; // Trả về true nếu thêm thành công
        }
    }
}