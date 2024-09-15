package model.bo.admin;

import java.sql.*;
import java.util.*;

import model.bean.admin.OrderBean;
import model.dao.admin.OrderDao;
import model.dao.admin.ProductDao;

public class OrderBO {
    private OrderDao orderDao;

    public OrderBO() throws SQLException, ClassNotFoundException {
        this.orderDao = new OrderDao();
    }

    // Lấy tất cả đơn hàng
    public List<OrderBean> getAllOrders() throws SQLException {
        return orderDao.getAllOrders();
    }

    // Lấy đơn hàng theo ID
    public OrderBean getOrderById(int idBill) throws SQLException {
        return orderDao.getOrderById(idBill);
    }

    // Cập nhật trạng thái đơn hàng
    public boolean updateOrderStatus(int idBill, String status) throws SQLException {
        return orderDao.updateOrderStatus(idBill, status);
    }
}

