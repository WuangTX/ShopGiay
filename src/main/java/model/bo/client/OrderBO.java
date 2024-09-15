package model.bo.client;

import java.sql.Connection;
import java.util.List;

import model.bean.client.Item_Cart;
import model.bean.client.Order;
import model.dao.client.DBConnection;
import model.dao.client.OrderDAO;

public class OrderBO {
    private OrderDAO orderDAO;

    public OrderBO() {
        // Kết nối đến cơ sở dữ liệu
        Connection conn = DBConnection.getConnection();
        this.orderDAO = new OrderDAO(conn);
    }

    // Lấy danh sách hóa đơn theo user_id
    public List<Order> getOrdersByUserId(int userId) {
        return orderDAO.getOrdersByUserId(userId);
    }
    
    public List<Item_Cart> getOrderByIdBill(int idBill) {
    	return orderDAO.getOrderByIdBill(idBill);	
	}
}
