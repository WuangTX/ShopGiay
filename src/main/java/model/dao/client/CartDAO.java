package model.dao.client;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import model.bean.client.Item_Cart;

public class CartDAO {
	public void insertProductIntoCart(int userId,int productId) {
	    // Query để thêm sản phẩm vào giỏ hàng và tính toán cột total
	    String query = "INSERT INTO tbcart (user_id,product_id, quantity, total) " +
	                   "VALUES (?,?, 1, (SELECT price FROM tbproduct WHERE id = ?)) " +
	                   "ON DUPLICATE KEY UPDATE " +
	                   "quantity = quantity + 1, " +
	                   "total = quantity * (SELECT price FROM tbproduct WHERE id = ?)";
	    
	    try (Connection conn = DBConnection.getConnection();
	         PreparedStatement ps = conn.prepareStatement(query)) {
	        // Thiết lập product_id và các tham số khác
	    	ps.setInt(1, userId);
	        ps.setInt(2, productId);
	        ps.setInt(3, productId);
	        ps.setInt(4, productId);
	        
	        // Thực thi câu lệnh
	        ps.executeUpdate();
	    } catch (SQLException e) {
	        e.printStackTrace();
	    }
	}

    
	public List<Item_Cart> ShowProductCart(int userId) {
	    // Câu truy vấn với tham số user_id
	    String query = "SELECT p.id, p.image, p.name, p.price, c.quantity, c.total " +
	                   "FROM tbcart c JOIN tbproduct p ON c.product_id = p.id " +
	                   "WHERE c.user_id = ?;";

	    // Tạo danh sách để lưu các sản phẩm trong giỏ hàng
	    List<Item_Cart> cartItems = new ArrayList<>();

	    try (
	        // Kết nối cơ sở dữ liệu
	        Connection conn = DBConnection.getConnection();
	        PreparedStatement ps = conn.prepareStatement(query)
	    ) {
	        // Gán giá trị cho tham số `?` trong câu truy vấn
	        ps.setInt(1, userId);

	        // Thực thi truy vấn
	        try (ResultSet rs = ps.executeQuery()) {
	            // Duyệt qua kết quả truy vấn
	            while (rs.next()) {
	                int id = rs.getInt("id");
	                String image = rs.getString("image");
	                String name = rs.getString("name");
	                double price = rs.getDouble("price");
	                int quantity = rs.getInt("quantity");
	                double total = rs.getDouble("total");

	                // Tạo đối tượng Item_Cart và thêm vào danh sách
	                Item_Cart item = new Item_Cart(id, image, name, price, quantity, total);
	                cartItems.add(item);
	            }
	        }
	    } catch (SQLException e) {
	        e.printStackTrace();
	    }

	    return cartItems;
	}

    
    //xoa san pham ra gio hang
    public boolean removeProductFromCart(int productId) {
        String query = "DELETE FROM tbcart WHERE product_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {

            ps.setInt(1, productId);
            int rowsAffected = ps.executeUpdate();

            return rowsAffected > 0; // Trả về true nếu xóa thành công
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    public boolean deleteCartByUserId(int userId) {
        String sql = "DELETE FROM tbcart WHERE user_id = ?";
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(sql)) {
            
            // Gán giá trị cho tham số
            preparedStatement.setInt(1, userId);
            
            // Thực thi câu lệnh DELETE
            int rowsAffected = preparedStatement.executeUpdate();
            
            // Kiểm tra xem có xóa được bản ghi nào không
            return rowsAffected > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }


}
