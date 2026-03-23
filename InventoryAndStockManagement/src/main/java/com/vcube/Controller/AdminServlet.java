package com.vcube.Controller;

import java.io.IOException;
import java.util.List;

import com.vcube.dao.AdminDAO;
import com.vcube.dao.AdminDAOInterface;
import com.vcube.model.ProductModel;
import com.vcube.model.StockDTO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AdminServlet")
public class AdminServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        AdminDAOInterface dao = new AdminDAO();

        List<ProductModel> products = dao.getAllProducts();
        req.setAttribute("products", products);

        List<StockDTO> stocks = dao.getStockDetails();
        req.setAttribute("stocks", stocks);

        req.setAttribute("productCount", dao.getProductCount());
        req.setAttribute("totalStock", dao.getTotalStock());

        req.getRequestDispatcher("AdminDashboard.jsp").forward(req, res);
        req.getRequestDispatcher("ManagerDashboard.jsp").forward(req, res);
        
    }
}

