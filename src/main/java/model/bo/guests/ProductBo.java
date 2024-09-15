package model.bo.guests;

import java.sql.SQLException;

import java.util.List;

import model.bean.guests.Product;
import model.dao.guests.ProductDAO;

public class ProductBo {
    private ProductDAO productDao = new ProductDAO();

    // Lấy tất cả sản phẩm
    public List<Product> getAllProducts() throws SQLException, ClassNotFoundException {
        return productDao.getAllProducts();
    }
}
