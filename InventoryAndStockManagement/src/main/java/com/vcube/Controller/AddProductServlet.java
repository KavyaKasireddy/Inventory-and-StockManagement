package com.vcube.Controller;

import com.vcube.dao.AdminDAO;
import com.vcube.model.ProductModel;
import com.vcube.model.UserModel;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.ServletException;
import java.io.IOException;

@WebServlet("/AddProductServlet")
public class AddProductServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

      
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/Login.jsp");
            return;
        }

        UserModel user = (UserModel) session.getAttribute("user");
        if(user == null) {
            response.sendRedirect("Login.jsp");
            return;
        }

        ProductModel p = new ProductModel();
        p.setProductName(request.getParameter("productName"));
        p.setCategory(request.getParameter("category"));
        p.setQuantity(Integer.parseInt(request.getParameter("quantity")));
        p.setPrice(Double.parseDouble(request.getParameter("price")));

   
        p.setAddedBy(user.getEmail());
        p.setRoleAdded(user.getRole());

        AdminDAO dao = new AdminDAO();
        dao.addProduct(p);

        response.sendRedirect(request.getContextPath() + "/AdminDashboard.jsp");


    }
}
