package model.bean.admin;

public class OrderDetailBean {
    private int idBill;
    private String nameproduct;
    private int quantity;
    private double price;
    private double total;

    

	public OrderDetailBean(int idBill, String nameproduct, int quantity, double price, double total) {
		this.idBill = idBill;
		this.nameproduct = nameproduct;
		this.quantity = quantity;
		this.price = price;
		this.total = total;
	}

	// Getter và setter
    public int getIdBill() {
        return idBill;
    }

    public void setIdBill(int idBill) {
        this.idBill = idBill;
    }

    public String getNameproduct() {
        return nameproduct;
    }

    public void setNameproduct(String nameproduct) {
        this.nameproduct = nameproduct;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public double getTotal() {
        return total;
    }

    public void setTotal(double total) {
        this.total = total;
    }
}

