package com.vcube.Controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/ManagerLoginServlet")
public class ManagerLoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String username = req.getParameter("email");
        String password = req.getParameter("password");

        if("manager".equals(username) && "123".equals(password)) {
            HttpSession session = req.getSession();
            session.setAttribute("manager", username);
            res.sendRedirect("ManagerDashboardServlet");
        } else {
            res.sendRedirect("ManagerLogin.jsp?error=Invalid");
        }
    }
}
