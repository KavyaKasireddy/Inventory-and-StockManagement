package com.vcube.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.vcube.model.ProductModel;
import com.vcube.model.StockDTO;
import com.vcube.utility.DBConnection;

public class AdminDAO implements AdminDAOInterface {

   
    public void addProduct(ProductModel p) {
        String sql = "INSERT INTO products (product_name, category, quantity, price, added_by, role_added) "
                   + "VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, p.getProductName());
            ps.setString(2, p.getCategory());
            ps.setInt(3, p.getQuantity());
            ps.setDouble(4, p.getPrice());
            ps.setString(5, p.getAddedBy());    
            ps.setString(6, p.getRoleAdded());

            int rows = ps.executeUpdate();
            System.out.println("Inserted rows: " + rows);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }


    public void addStockForNewProduct(ProductModel p) {
        try (Connection con = DBConnection.getConnection()) {
            PreparedStatement ps1 = con.prepareStatement(
                "SELECT product_id FROM products WHERE product_name = ?"
            );
            ps1.setString(1, p.getProductName());
            ResultSet rs = ps1.executeQuery();

            if (rs.next()) {
                int productId = rs.getInt("product_id");
                PreparedStatement ps2 = con.prepareStatement(
                    "INSERT INTO stock(product_id, quantity) VALUES(?, ?)"
                );
                ps2.setInt(1, productId);
                ps2.setInt(2, 0); 
                ps2.executeUpdate();
            }
        } catch(Exception e) {
            e.printStackTrace();
        }
    }


    public List<ProductModel> getAllProducts() {
        List<ProductModel> list = new ArrayList<>();
        String sql = "SELECT * FROM products";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                ProductModel p = new ProductModel();
                p.setProductId(rs.getInt("product_id"));
                p.setProductName(rs.getString("product_name"));
                p.setCategory(rs.getString("category"));
                p.setQuantity(rs.getInt("quantity"));
                p.setPrice(rs.getDouble("price"));
                p.setAddedBy(rs.getString("added_by"));
                p.setRoleAdded(rs.getString("role_added"));
                list.add(p);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }


    public List<StockDTO> getStockDetails() {
        List<StockDTO> list = new ArrayList<>();
        String sql = "SELECT p.product_name, s.quantity FROM products p JOIN stock s ON p.product_id = s.product_id";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while(rs.next()) {
                StockDTO s = new StockDTO();
                s.setProductName(rs.getString("product_name"));
                s.setQuantity(rs.getInt("quantity"));
                list.add(s);
            }

        } catch(Exception e) {
            e.printStackTrace();
        }
        return list;
    }

  
    public int getProductCount() {
        int count = 0;
        String sql = "SELECT COUNT(*) FROM products";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            if(rs.next()) count = rs.getInt(1);

        } catch(Exception e) {
            e.printStackTrace();
        }
        return count;
    }

   
    public int getTotalStock() {
        int total = 0;
        String sql = "SELECT SUM(quantity) FROM stock";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            if(rs.next()) total = rs.getInt(1);

        } catch(Exception e) {
            e.printStackTrace();
        }
        return total;
    }

    
    public void deleteProduct(int id) {
        String sql = "DELETE FROM products WHERE product_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    
    public ProductModel getProductById(int id) {
        ProductModel p = null;
        String sql = "SELECT * FROM products WHERE product_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                p = new ProductModel();
                p.setProductId(rs.getInt("product_id"));
                p.setProductName(rs.getString("product_name"));
                p.setCategory(rs.getString("category"));
                p.setQuantity(rs.getInt("quantity"));
                p.setPrice(rs.getDouble("price"));
                p.setAddedBy(rs.getString("added_by"));
                p.setRoleAdded(rs.getString("role_added"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return p;
    }

  
    public void updateProduct(ProductModel p) {
        String sql = "UPDATE products SET category=?, quantity=?, price=?, added_by=?, role_added=? WHERE product_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, p.getCategory());
            ps.setInt(2, p.getQuantity());
            ps.setDouble(3, p.getPrice());
            ps.setString(4, p.getAddedBy());  
            ps.setString(5, p.getRoleAdded());
            ps.setInt(6, p.getProductId());

            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
        public List<ProductModel> getProductsByManager(String email) {
            List<ProductModel> list = new ArrayList<>();
            String sql = "SELECT * FROM products  WHERE added_by=?";

            try (Connection con = DBConnection.getConnection();
                 PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setString(1, email);
                ResultSet rs = ps.executeQuery();

                while (rs.next()) {
                    ProductModel p = new ProductModel();
                    p.setProductId(rs.getInt("product_id"));
                    p.setProductName(rs.getString("product_name"));
                    p.setCategory(rs.getString("category"));
                    p.setQuantity(rs.getInt("quantity"));
                    p.setPrice(rs.getDouble("price"));
                    p.setAddedBy(rs.getString("added_by"));
                    p.setRoleAdded(rs.getString("role_added"));

                    list.add(p);
                }

            } catch (Exception e) {
                e.printStackTrace();
            }
            return list;
        }

        public List<ProductModel> getProductsByCategory(String category) {
            List<ProductModel> list = new ArrayList<>();
            String sql = "SELECT * FROM products WHERE category=?";

            try (Connection con = DBConnection.getConnection();
                 PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setString(1, category);
                ResultSet rs = ps.executeQuery();

                while (rs.next()) {
                    ProductModel p = new ProductModel();
                    p.setProductId(rs.getInt("product_id"));
                    p.setProductName(rs.getString("product_name"));
                    p.setCategory(rs.getString("category"));
                    p.setQuantity(rs.getInt("quantity"));
                    p.setPrice(rs.getDouble("price"));
                    p.setAddedBy(rs.getString("added_by"));
                    p.setRoleAdded(rs.getString("role_added"));
                    list.add(p);
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
            return list;
        }
        public List<ProductModel> getProductsPaginated(int offset, int limit) {
            List<ProductModel> list = new ArrayList<>();
            String sql = "SELECT * FROM products ORDER BY product_id LIMIT ? OFFSET ?";

            try (Connection con = DBConnection.getConnection();
                 PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setInt(1, limit);
                ps.setInt(2, offset);

                ResultSet rs = ps.executeQuery();
                while (rs.next()) {
                    ProductModel p = new ProductModel();
                    p.setProductId(rs.getInt("product_id"));
                    p.setProductName(rs.getString("product_name"));
                    p.setCategory(rs.getString("category"));
                    p.setQuantity(rs.getInt("quantity"));
                    p.setPrice(rs.getDouble("price"));
                    p.setAddedBy(rs.getString("added_by"));
                    p.setRoleAdded(rs.getString("role_added"));
                    list.add(p);
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
            return list;
        }
        public int getTotalProductCount() {
            int count = 0;
            String sql = "SELECT COUNT(*) FROM products";

            try (Connection con = DBConnection.getConnection();
                 PreparedStatement ps = con.prepareStatement(sql);
                 ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    count = rs.getInt(1);
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
            return count;
        }
        
        public List<ProductModel> getProductsByCategoryPaginated(String category, int offset, int limit) {
            List<ProductModel> list = new ArrayList<>();
            String sql = "SELECT * FROM products WHERE category=? ORDER BY product_id LIMIT ? OFFSET ?";

            try (Connection con = DBConnection.getConnection();
                 PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setString(1, category);
                ps.setInt(2, limit);
                ps.setInt(3, offset);

                ResultSet rs = ps.executeQuery();
                while (rs.next()) {
                    ProductModel p = new ProductModel();
                    p.setProductId(rs.getInt("product_id"));
                    p.setProductName(rs.getString("product_name"));
                    p.setCategory(rs.getString("category"));
                    p.setQuantity(rs.getInt("quantity"));
                    p.setPrice(rs.getDouble("price"));
                    p.setAddedBy(rs.getString("added_by"));
                    p.setRoleAdded(rs.getString("role_added"));
                    list.add(p);
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
            return list;
        }

        public int getTotalProductCountByCategory(String category) {
            int count = 0;
            String sql = "SELECT COUNT(*) FROM products WHERE category=?";

            try (Connection con = DBConnection.getConnection();
                 PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setString(1, category);
                ResultSet rs = ps.executeQuery();
                if (rs.next()) count = rs.getInt(1);

            } catch (Exception e) {
                e.printStackTrace();
            }
            return count;
        }
        public int getLowStockCount(int limit) {
            int count = 0;
            try {
                Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(
                    "SELECT COUNT(*) FROM products WHERE quantity <= ?"
                );
                ps.setInt(1, limit);
                ResultSet rs = ps.executeQuery();
                if (rs.next()) {
                    count = rs.getInt(1);
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
            return count;
        }



}
