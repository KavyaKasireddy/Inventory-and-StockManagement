<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.vcube.model.UserModel" %>

<%
    UserModel user = (UserModel) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/Login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Product</title>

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

    <!-- NAV ITEMS (3 ITEMS ONLY) -->
    <div class="collapse navbar-collapse justify-content-end" id="adminNavbar">
        <ul class="navbar-nav mb-2 mb-lg-0">
            <li class="nav-item">
                <a class="nav-link active" href="AdminDashboard.jsp">Dashboard</a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="AddProduct.jsp">Add Product</a>
            </li>
            <li class="nav-item">
                <a class="nav-link text-light"
                   href="<%=request.getContextPath()%>/LogoutServlet">
                    Logout
                </a>
            </li>
        </ul>
    </div>
</nav>

<select name="category" class="form-select" required>
    <option value="">Select Category</option>
    <option value="Electronics">Electronics</option>
    <option value="Appliances">Appliances</option>
    <option value="Furniture">Furniture</option>
    <option value="Office Supplies">Office Supplies</option>
    <option value="Kitchen Items">Kitchen Items</option>
    <option value="Stationery">Stationery</option>
    <option value="IT Accessories">IT Accessories</option>
    <option value="Storage">Storage</option>
</select>


<div class="container mt-5">
    <div class="row justify-content-center">

        <div class="col-md-6">
            <div class="card shadow-lg">

                <div class="card-header bg-dark text-white text-center">
                    <h4>Add New Product</h4>
                </div>

                <div class="card-body">

                    <form action="<%=request.getContextPath()%>/AddProductServlet" method="post">

                        <div class="mb-3">
                            <label class="form-label">Product Name</label>
                            <input type="text" name="productName" class="form-control" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Category</label>
                            <input type="text" name="category" class="form-control" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Quantity</label>
                            <input type="number" name="quantity" class="form-control" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Price</label>
                            <input type="number" step="0.01" name="price" class="form-control" required>
                        </div>

                        <!-- Hidden values -->
                        <input type="hidden" name="addedBy" value="<%= user.getEmail() %>">
                        <input type="hidden" name="roleAdded" value="<%= user.getRole() %>">

                        <div class="d-grid">
                            <button type="submit" class="btn btn-success">
                                Add Product
                            </button>
                        </div>

                    </form>

                </div>

                <div class="card-footer text-center">
                    <a href="AdminDashboard.jsp" class="btn btn-outline-secondary btn-sm">
                        Back to Dashboard
                    </a>
                </div>

            </div>
        </div>

    </div>
</div>

</body>
</html>
