package com.vcube.Controller;

import java.io.IOException;

import com.vcube.dao.UserDAO;
import com.vcube.model.UserModel;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/LoginServlet")  
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

    	
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        UserDAO dao = new UserDAO();
        UserModel user = dao.login(email, password);

        if (user != null) {

            HttpSession session = request.getSession(true);
            session.setAttribute("user", user);

            if ("admin".equalsIgnoreCase(user.getRole())) {
                response.sendRedirect(request.getContextPath() + "/AdminDashboard.jsp");
            }
            else if ("manager".equalsIgnoreCase(user.getRole())) {
                response.sendRedirect(request.getContextPath() + "/ManagerDashboard.jsp");
            }
            else {
                response.sendRedirect(request.getContextPath() + "/ViewerDashboard.jsp");
            }

        } else {
            response.sendRedirect(request.getContextPath() + "/Login.jsp?error=1");
        }
    }
}
