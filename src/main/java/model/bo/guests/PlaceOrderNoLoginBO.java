package model.bo.guests;

import model.bean.guests.PlaceOrderNoLoginBEAN;
import model.dao.guests.PlaceOrderNoLoginDAO;

import java.sql.SQLException;

public class PlaceOrderNoLoginBO {
    private PlaceOrderNoLoginDAO orderDAO = new PlaceOrderNoLoginDAO();

    public int placeOrder(PlaceOrderNoLoginBEAN order) throws SQLException {
        return orderDAO.saveOrder(order);
    }
}
