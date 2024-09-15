package model.bo.admin;

import java.sql.*;
import java.util.*;

import model.bean.admin.OrderDetailBean;
import model.dao.admin.OrderDetailDao;

public class OrderDetailBO {
    private OrderDetailDao orderDetailDao;

    public OrderDetailBO() {
        // Đảm bảo khởi tạo đúng lớp DAO
        try {
			this.orderDetailDao = new OrderDetailDao();
		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
    }

    // Lấy chi tiết đơn hàng theo ID
    public List<OrderDetailBean> getOrderDetailsByBillId(int idBill) throws SQLException {
        return orderDetailDao.getOrderDetailsByBillId(idBill);
    }
}
