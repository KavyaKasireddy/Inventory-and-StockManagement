package com.vcube.dao;

import java.util.List;
import com.vcube.model.ProductModel;
import com.vcube.model.StockDTO;

public interface AdminDAOInterface {
    void addProduct(ProductModel product);
    void addStockForNewProduct(ProductModel product);
    List<ProductModel> getAllProducts();
    List<StockDTO> getStockDetails();
    int getProductCount();
    int getTotalStock();
}