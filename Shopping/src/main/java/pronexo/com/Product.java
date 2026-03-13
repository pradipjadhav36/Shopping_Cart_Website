package pronexo.com;

public class Product {
    private int id;
    private String name;
    private String description;
    private double price;
    private String image;

    public Product() {
    	//
    }

    public Product(int id, String name, String description, double price, String image) {
        this.id = id; 
        this.name = name; 
        this.description = description; 
        this.price = price; 
        this.image = image;
    }

    // getters / setters
    public int getId() {
    	return id; 
    }
    public void setId(int id) {
    	this.id = id; 
    }
    public String getName() {
    	return name; 
    }
    public void setName(String n) {
    	name = n; 
    }
    public String getDescription() { 
    	return description; 
    }
    public void setDescription(String d) {
    	description = d; 
    }
    public double getPrice() {
    	return price; 
    }
    public void setPrice(double p) {
    	price = p; 
    }
    public String getImage() {
    	return image; 
    }
    public void setImage(String i) { 
    	image = i; 
    }
}

