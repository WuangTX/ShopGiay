package model.bo.admin;

import model.bean.admin.ProductBean;
import model.bean.admin.UserBean;
import model.dao.admin.ProductDao;

import java.sql.SQLException;
import java.util.List;

public class ProductBO {
    private ProductDao productDao;

    public ProductBO() throws SQLException, ClassNotFoundException {
        this.productDao = new ProductDao();
    }
    public ProductBean getProductDetails(int productId) {
        try {
            ProductDao productDao = new ProductDao(); // Tạo đối tượng ProductDao
            return productDao.getProductById(productId); // Gọi phương thức
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    // Thêm sản phẩm
    public boolean addProduct(ProductBean product) throws SQLException {
        return productDao.addProduct(product);
    }



    public boolean updateProduct(ProductBean product) throws SQLException {
        return productDao.updateProduct(product);
    }

    public boolean deleteProduct(int id) throws SQLException {
        return productDao.deleteProduct(id);
    }

	public List<ProductBean> getAllProducts() throws SQLException {
		return productDao.getAllProducts();
	}
}
