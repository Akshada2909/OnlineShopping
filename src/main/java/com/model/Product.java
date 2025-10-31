
package com.model;

public class Product {
    private int id;
    private int categoryId;
    private String name;
    private double price;
    private String image;
    
    private String description;
    private int quantity; // ✅ New field

    // ✅ Default constructor (important for DAO use)
    public Product() {}

    
    
 // Constructor without quantity (for database fetch)
    public Product(int productId, int categoryId, String productName, double price, String image, String description) {
        this.id = productId;
        this.categoryId = categoryId;
        this.name = productName;
        this.price = price;
        this.image = image;
        this.description = description;
        this.quantity = 1;  // default 1
    } 
    
    
    // ✅ Parameterized constructor
    public Product(int id, int categoryId, String name, double price, String image,  String description, int quantity) {
        this.id = id;
        this.categoryId = categoryId;
        this.name = name;
        this.price = price;
        this.image = image;
       
        this.description = description;
        this.quantity = quantity;
    }

    


	

	// ✅ Getters
    public int getId() { return id; }
    public int getCategoryId() { return categoryId; }
    public String getName() { return name; }
    public double getPrice() { return price; }
    public String getImage() { return image; }
   public int getQuantity() {
        return quantity;
    }

    
    public String getDescription() { return description; }

    // ✅ Setters
    public void setId(int id) { this.id = id; }
    public void setCategoryId(int categoryId) { this.categoryId = categoryId; }
    public void setName(String name) { this.name = name; }
    public void setPrice(double price) { this.price = price; }
    public void setImage(String image) { this.image = image; }
    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }
    public void setDescription(String description) { this.description = description; }
}
