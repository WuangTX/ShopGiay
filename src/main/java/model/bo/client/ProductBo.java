package model.bo.client;

import java.sql.SQLException;
import java.util.List;

import model.bean.client.Product;
import model.dao.client.ProductDAO;

public class ProductBo {

	private ProductDAO productDao = new ProductDAO();

    // Lấy tất cả sản phẩm
    public List<Product> getAllProducts() throws SQLException, ClassNotFoundException {
        return productDao.getAllProducts();
    }
    
    public List<Product> searchProducts(String query) throws SQLException, ClassNotFoundException {
    	
		return productDao.searchProducts(query);
	}
    
    public List<Product> searchProductsByCategory(String query) throws SQLException, ClassNotFoundException {
    	
		return productDao.searchProductsByCategory(query);
	}
    

}
