package com.vcube.model;

public class ProductModel {

	private int productId;
	private String productName;
	private String category;
	private int quantity;
	private double price;
	private String addedBy;
	private String roleAdded;

	public String getRoleAdded() {
		return roleAdded;
	}

	public void setRoleAdded(String roleAdded) {
		this.roleAdded = roleAdded;
	}

	// getters & setters
	public int getProductId() {
		return productId;
	}

	public void setProductId(int productId) {
		this.productId = productId;
	}

	public String getProductName() {
		return productName;
	}

	public void setProductName(String productName) {
		this.productName = productName;
	}

	public String getCategory() {
		return category;
	}

	public void setCategory(String category) {
		this.category = category;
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

	public String getAddedBy() {
		return addedBy;
	}

	public void setAddedBy(String addedBy) {
		this.addedBy = addedBy;
	}

}
