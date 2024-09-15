package model.bo.client;

import model.dao.client.CheckOutDAO;
import model.bean.client.Item_Cart;
import java.util.List;

public class CheckOutBO {

    private CheckOutDAO checkOutDAO;

    public CheckOutBO() {
        checkOutDAO = new CheckOutDAO();  // Khởi tạo DAO
    }

    // Phương thức kiểm tra thông tin thanh toán và thực hiện checkout
    public boolean processCheckOut(List<Item_Cart> cart, String fullName, String address, 
                                   String mobile, String email, double total,int user_id) {

        // Kiểm tra giỏ hàng có rỗng hay không
        if (cart == null || cart.isEmpty()) {
            return false;  // Giỏ hàng rỗng
        }
        System.out.println("huhu");

        // Kiểm tra thông tin thanh toán (có thể mở rộng thêm kiểm tra email hợp lệ, số điện thoại hợp lệ...)
        if (fullName == null || fullName.trim().isEmpty() ||
            address == null || address.trim().isEmpty() ||
            mobile == null || mobile.trim().isEmpty() ||
            email == null || email.trim().isEmpty()) {
            return false;  // Các thông tin thanh toán không hợp lệ
        }
        System.out.println("ok");
        

        // Gọi phương thức DAO để thực hiện checkout và lưu thông tin vào cơ sở dữ liệu
        return checkOutDAO.processCheckOut(cart, fullName, address, mobile, email, total, user_id);
    }
}
