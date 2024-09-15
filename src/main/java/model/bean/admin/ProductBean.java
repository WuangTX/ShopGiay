package model.bean.admin;

public class ProductBean {
    private int id;
    private String name;
    private int id_category;
    private String describe;
    private String image;
    private int price;

    public ProductBean(int id, String name, int id_category, String describe, String image, int price) {
        this.id = id;
        this.name = name;
        this.id_category = id_category;
        this.describe = describe;
        this.image = image;
        this.price = price;
    }

    // Getter và setter
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public int getId_category() { return id_category; }
    public void setId_category(int id_category) { this.id_category = id_category; }

    public String getDescribe() { return describe; }
    public void setDescribe(String describe) { this.describe = describe; }

    public String getImage() { return image; }
    public void setImage(String image) { this.image = image; }

    public int getPrice() { return price; }
    public void setPrice(int price) { this.price = price; }
}
