<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.vcube.dao.AdminDAO,com.vcube.model.ProductModel,com.vcube.model.UserModel" %>
<%@ page session="true" %>

<%
    UserModel user = (UserModel) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("Login.jsp");
        return;
    }

    int id = Integer.parseInt(request.getParameter("id"));
    AdminDAO dao = new AdminDAO();
    ProductModel p = dao.getProductById(id);

    if (p == null) {
        response.sendRedirect("AdminDashboard.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Product</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    body {
        background-color: #f4f6f9;
    }
</style>
</head>

<body>
<nav class="navbar navbar-expand-lg navbar-dark px-4"
     style="background: linear-gradient(90deg, #2563eb, #1e40af);">

    <a class="navbar-brand fw-bold" href="#">
        Inventory & Stock Management
    </a>

    <!-- TOGGLER -->
    <button class="navbar-toggler" type="button"
            data-bs-toggle="collapse"
            data-bs-target="#adminNavbar"
            aria-controls="adminNavbar"
            aria-expanded="false"
            aria-label="Toggle navigation">
        <span class="navbar-toggler-icon"></span>
    </button>

    <!-- COLLAPSIBLE MENU -->
    <div class="collapse navbar-collapse" id="adminNavbar">
        <ul class="navbar-nav ms-auto mb-2 mb-lg-0">
            <li class="nav-item">
                <a class="nav-link" href="AdminDashboard.jsp">Dashboard</a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="AddProduct.jsp">Add Product</a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="ContactUs.jsp">Contact Us</a>
            </li>
            <li class="nav-item">
                <a class="nav-link"
                   href="<%=request.getContextPath()%>/LogoutServlet">
                    Logout
                </a>
            </li>
        </ul>
    </div>
</nav>

<div class="container mt-5">
    <div class="row justify-content-center">

        <div class="col-md-6">
            <div class="card shadow-lg">

                <!-- BLUE HEADER -->
                <div class="card-header bg-primary text-white text-center">
                    <h4>Update Product</h4>
                </div>

                <div class="card-body">

                    <form action="<%=request.getContextPath()%>/UpdateProductServlet" method="post">

                        <input type="hidden" name="id" value="<%=p.getProductId()%>">

                        <div class="mb-3">
                            <label class="form-label">Product Name</label>
                            <input type="text" class="form-control"
                                   value="<%=p.getProductName()%>" readonly>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Category</label>
                            <input type="text" name="category" class="form-control"
                                   value="<%=p.getCategory()%>" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Quantity</label>
                            <input type="number" name="quantity" class="form-control"
                                   value="<%=p.getQuantity()%>" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Price</label>
                            <input type="number" step="0.01" name="price"
                                   class="form-control"
                                   value="<%=p.getPrice()%>" required>
                        </div>

                        <!-- Track who updated -->
                        <input type="hidden" name="addedBy" value="<%= user.getEmail() %>">
                        <input type="hidden" name="roleAdded" value="<%= user.getRole() %>">

                        <div class="d-grid">
                            <!-- BLUE BUTTON -->
                            <button type="submit" class="btn btn-primary">
                                Update Product
                            </button>
                        </div>

                    </form>

                </div>

                <div class="card-footer text-center">
                    <a href="<%= "Admin".equalsIgnoreCase(user.getRole()) 
                                ? "AdminDashboard.jsp" 
                                : "ManagerDashboard.jsp" %>"
                       class="btn btn-outline-secondary btn-sm">
                        Cancel
                    </a>
                </div>

            </div>
        </div>

    </div>
</div>

</body>
</html>
