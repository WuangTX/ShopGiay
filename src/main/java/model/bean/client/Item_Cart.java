package model.bean.client;

public class Item_Cart {
    private int id;          // Mã sản phẩm
    private String image;    // URL hình ảnh sản phẩm
    private String name;     // Tên sản phẩm
    private double price;    // Giá sản phẩm
    private int quantity;    // Số lượng sản phẩm trong giỏ
    private double total;    // Tổng tiền (quantity * price)

    // Constructor
    public Item_Cart(int id, String image, String name, double price, int quantity, double total) {
        this.id = id;
        this.image = image;
        this.name = name;
        this.price = price;
        this.quantity = quantity;
        this.total = total;
    }

    // Getters and Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getImage() {
        return image;
    }

    public void setImage(String image) {
        this.image = image;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public double getTotal() {
        return total;
    }

    public void setTotal(double total) {
        this.total = total;
    }

    // Override toString() for easy display
    @Override
    public String toString() {
        return "Item_Cart{" +
                "id=" + id +
                ", image='" + image + '\'' +
                ", name='" + name + '\'' +
                ", price=" + price +
                ", quantity=" + quantity +
                ", total=" + total +
                '}';
    }
}

