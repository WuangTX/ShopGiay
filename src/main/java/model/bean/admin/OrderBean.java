package model.bean.admin;

public class OrderBean {
    private int idBill;
    private String name;
    private String address;
    private String mobile;
    private String email;
    private String status;
    private double total;
    private String createdAt;

   

	public OrderBean(int idBill, String name, String address, String mobile, String email, String status, double total,
			String createdAt) {
		this.idBill = idBill;
		this.name = name;
		this.address = address;
		this.mobile = mobile;
		this.email = email;
		this.status = status;
		this.total = total;
		this.createdAt = createdAt;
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

}
