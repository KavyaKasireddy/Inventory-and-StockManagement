package com.vcube.Controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/RoleServlet")
public class RoleServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String role = request.getParameter("role");

        if ("admin".equals(role)) {
            response.sendRedirect("Login.jsp");
        }
        else if ("manager".equals(role)) {
            response.sendRedirect("Login.jsp");
        }
        else if ("viewer".equals(role)) {
            response.sendRedirect("Viewer.jsp");
        }
    }
}
