package model.bo.guests;

import model.bean.guests.AddToCartNoLoginBEAN;
import model.dao.guests.AddToCartNoLoginDAO;

import java.util.List;
import java.util.Map;

public class AddToCartNoLoginBO {
    private AddToCartNoLoginDAO cartDAO = new AddToCartNoLoginDAO();

    public void addProductToCart(List<Map<String, Object>> cart, AddToCartNoLoginBEAN productBean) {
        boolean exists = cartDAO.updateCart(cart, productBean);
        if (!exists) {
            cartDAO.addNewProductToCart(cart, productBean);
        }
    }
}
