package model;

public class MenuItem {
    private int id;
    private String name;
    private double price;
    private int prepTime;
    private boolean available;
    
    public MenuItem() {
    	
    }
    
    public MenuItem(String name,double price, int prepTime, boolean available) {
    	this.name = name;
    	this.price = price;
    	this.prepTime = prepTime;
    	this.available = available;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }

    public int getPrepTime() { return prepTime; }
    public void setPrepTime(int prepTime) { this.prepTime = prepTime; }

    public boolean isAvailable() { return available; }
    public void setAvailable(boolean available) { this.available = available; }
}
