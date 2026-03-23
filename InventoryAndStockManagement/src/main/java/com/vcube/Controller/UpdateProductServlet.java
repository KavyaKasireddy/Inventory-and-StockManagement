package com.vcube.Controller;

import java.io.IOException;

import com.vcube.dao.AdminDAO;
import com.vcube.model.ProductModel;
import com.vcube.model.UserModel;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/UpdateProductServlet")
public class UpdateProductServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session == null || session.getAttribute("user") == null) {

			response.sendRedirect(request.getContextPath() + "/Login.jsp");
			return;
		}

		UserModel user = (UserModel) session.getAttribute("user");

		int productId = Integer.parseInt(request.getParameter("id"));
		String category = request.getParameter("category");
		int quantity = Integer.parseInt(request.getParameter("quantity"));
		double price = Double.parseDouble(request.getParameter("price"));

		ProductModel product = new ProductModel();
		product.setProductId(productId);
		product.setCategory(category);
		product.setQuantity(quantity);
		product.setPrice(price);
		product.setAddedBy(user.getEmail());

		AdminDAO dao = new AdminDAO();
		dao.updateProduct(product);

		if ("admin".equalsIgnoreCase(user.getRole())) {
			response.sendRedirect(request.getContextPath() + "/AdminDashboard.jsp");
		} else if ("manager".equalsIgnoreCase(user.getRole())) {
			response.sendRedirect(request.getContextPath() + "/ManagerDashboard.jsp");
		} else {
			response.sendRedirect(request.getContextPath() + "/Login.jsp");
		}
	}
}
