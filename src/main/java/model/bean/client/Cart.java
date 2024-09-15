package model.bean.client;

import java.util.ArrayList;
import java.util.List;

public class Cart {
    private int cartId; // Giỏ hàng thuộc về một người dùng cụ thể
    private int userId;
    private List<ProductInCart> products; // Danh sách sản phẩm trong giỏ hàng

    // Constructor
    public Cart(int cartId, int userId) {
        this.cartId = cartId;
        this.userId = userId;
        this.products = new ArrayList<>();
    }

    // Getters and Setters
    public int getCartId() {
        return cartId;
    }

    public void setCartId(int cartId) {
        this.cartId = cartId;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public List<ProductInCart> getProducts() {
        return products;
    }
}
