package model.bean.guests;

import java.sql.Timestamp;

public class PlaceOrderNoLoginBEAN {
    private String fullName;
    private String address;
    private String mobile;
    private String email;
    private double total;
    private Timestamp createdAt;

    public PlaceOrderNoLoginBEAN(String fullName, String address, String mobile, String email, double total, Timestamp createdAt) {
        this.fullName = fullName;
        this.address = address;
        this.mobile = mobile;
        this.email = email;
        this.total = total;
        this.createdAt = createdAt;
    }

    // Getters và Setters
    public String getFullName() { return fullName; }
    public String getAddress() { return address; }
    public String getMobile() { return mobile; }
    public String getEmail() { return email; }
    public double getTotal() { return total; }
    public Timestamp getCreatedAt() { return createdAt; }
}
