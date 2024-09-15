package model.bo.client;

import java.util.List;

import model.bean.client.Item_Cart;
import model.dao.client.CartDAO;

public class CartBO {
    private CartDAO cartDAO = new CartDAO();

    public void addToCart(int userId,int productId) {
        cartDAO.insertProductIntoCart(userId,productId);
    }
    public List<Item_Cart> getCartItems(int userId) {
    	return cartDAO.ShowProductCart(userId);
	}
    public boolean removeProduct(int productId) {
        // Logic nghiệp vụ: kiểm tra điều kiện nếu cần thiết trước khi xóa
        if (productId <= 0) {
            System.out.println("ID sản phẩm không hợp lệ!");
            return false;
        }
        return cartDAO.removeProductFromCart(productId);
    }
    
    public boolean deletecart(int userId) {
    	return cartDAO.deleteCartByUserId(userId);
	}
}
