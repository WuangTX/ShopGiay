package model.bean.client;

import java.util.List;

public class Order {
    private int idBill;
    private int user_id;
    private String name;
    private String address;
    private String mobile;
    private String email;
    private String status;
    private double total;
    private String createdAt;
    private List<Item_Cart> products;

   

	public Order(int idBill, int user_id, String name, String address, String mobile, String email, String status,
			double total, String createdAt) {
		super();
		this.idBill = idBill;
		this.user_id = user_id;
		this.name = name;
		this.address = address;
		this.mobile = mobile;
		this.email = email;
		this.status = status;
		this.total = total;
		this.createdAt = createdAt;
	}

	public int getUser_id() {
		return user_id;
	}

	public void setUser_id(int user_id) {
		this.user_id = user_id;
	}

	// Getter và setter
    public int getIdBill() {
        return idBill;
    }

    public void setIdBill(int idBill) {
        this.idBill = idBill;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public String getMobile() {
        return mobile;
    }

    public void setMobile(String mobile) {
        this.mobile = mobile;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public double getTotal() {
        return total;
    }

    public void setTotal(double total) {
        this.total = total;
    }

    public String getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(String createdAt) {
        this.createdAt = createdAt;
    }
    
    public void setProducts(List<Item_Cart> products) {
        this.products = products;
    }

    public List<Item_Cart> getProducts() {
        return products;
    }

}
