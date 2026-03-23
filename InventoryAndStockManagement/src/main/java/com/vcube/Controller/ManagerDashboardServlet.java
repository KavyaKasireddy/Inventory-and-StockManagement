package com.vcube.Controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

import com.vcube.dao.AdminDAO;
import com.vcube.dao.AdminDAOInterface;
import com.vcube.model.ProductModel;
import com.vcube.model.StockDTO;

@WebServlet("/ManagerDashboardServlet")
public class ManagerDashboardServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("managerEmail") == null) {
            res.sendRedirect("ManagerLogin.jsp");
            return;
        }

        AdminDAOInterface dao = new AdminDAO();
        List<ProductModel> products = dao.getAllProducts();
        List<StockDTO> stocks = dao.getStockDetails();

        req.setAttribute("products", products);
        req.setAttribute("stocks", stocks);
        req.setAttribute("productCount", dao.getProductCount());
        req.setAttribute("totalStock", dao.getTotalStock());

        req.getRequestDispatcher("ManagerDashboard.jsp").forward(req, res);
    }
}