package com.vcube.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.vcube.model.UserModel;
import com.vcube.utility.DBConnection;

public class UserDAO {

   
    public boolean isUserExist(String email) {
        boolean exists = false;
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement("SELECT * FROM users WHERE email=?")) {
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();
            exists = rs.next();
        } catch(Exception e) { 
            e.printStackTrace(); 
        }
        return exists;
    }

    
    public void registerUser(UserModel user) {
        String sql = "INSERT INTO users(name, email, password, role) VALUES(?,?,?,?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setString(1, user.getName());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPassword());
            ps.setString(4, user.getRole());
            
            ps.executeUpdate(); 
            System.out.println("User registered: " + user.getEmail());
            
        } catch(Exception e) { 
            e.printStackTrace(); 
        }
    }

   
    public UserModel login(String email, String password) {
        UserModel user = null;
        String sql = "SELECT * FROM users WHERE email=? AND password=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setString(1, email);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();
            
            if(rs.next()) {
                user = new UserModel();
                user.setId(rs.getInt("id"));
                user.setName(rs.getString("name"));
                user.setEmail(rs.getString("email"));
                user.setRole(rs.getString("role"));
            }
            
        } catch(Exception e) { 
            e.printStackTrace(); 
        }
        return user;
    }
}
