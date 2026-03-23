package com.vcube.Controller;

import com.vcube.dao.AdminDAO;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.ServletException;
import java.io.IOException;

@WebServlet("/DeleteProductServlet")
public class DeleteProductServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        AdminDAO dao = new AdminDAO();
        dao.deleteProduct(id);

        response.sendRedirect("AdminDashboard.jsp");
    }
}