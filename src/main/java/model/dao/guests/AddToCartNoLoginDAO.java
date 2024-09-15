package model.dao.guests;

import model.bean.guests.AddToCartNoLoginBEAN;

import java.util.List;
import java.util.Map;

public class AddToCartNoLoginDAO {
    public boolean updateCart(List<Map<String, Object>> cart, AddToCartNoLoginBEAN productBean) {
        boolean exists = false;

        for (Map<String, Object> product : cart) {
            if ((int) product.get("id") == productBean.getId()) {
                // Nếu sản phẩm đã tồn tại, tăng số lượng lên 1
                int quantity = (int) product.getOrDefault("quantity", 1);
                product.put("quantity", quantity + 1);
                exists = true;
                break;
            }
        }

        return exists;
    }

    public void addNewProductToCart(List<Map<String, Object>> cart, AddToCartNoLoginBEAN productBean) {
        // Nếu sản phẩm chưa tồn tại, thêm mới vào giỏ hàng
        Map<String, Object> newProduct = Map.of(
            "id", productBean.getId(),
            "name", productBean.getName(),
            "price", productBean.getPrice(),
            "image", productBean.getImage(),
            "quantity", productBean.getQuantity()
        );
        cart.add(newProduct);
    }
}
