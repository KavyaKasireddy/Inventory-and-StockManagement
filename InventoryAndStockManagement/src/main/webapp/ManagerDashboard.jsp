<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.*,com.vcube.dao.AdminDAO,com.vcube.model.ProductModel,com.vcube.model.UserModel" %>
<%@ page session="true" %>




<%
    UserModel user = (UserModel) session.getAttribute("user");
    if (user == null || !"Manager".equalsIgnoreCase(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/ManagerLogin.jsp");
        return;
    }
%>

<%
    AdminDAO dao = new AdminDAO();
    String category = request.getParameter("category");
    
    

    int recordsPerPage = 10;
    int currentPage = 1;
    
    int lowStockLimit = 5;   // change if you want (e.g. 3, 10)
    int lowStockCount = dao.getLowStockCount(lowStockLimit);


    if (request.getParameter("page") != null) {
        currentPage = Integer.parseInt(request.getParameter("page"));
    }

    int offset = (currentPage - 1) * recordsPerPage;

    List<ProductModel> products;
    int totalRecords;

    if (category != null && !category.isEmpty()) {
        products = dao.getProductsByCategoryPaginated(category, offset, recordsPerPage);
        totalRecords = dao.getTotalProductCountByCategory(category);
    } else {
        products = dao.getProductsPaginated(offset, recordsPerPage);
        totalRecords = dao.getTotalProductCount();
    }

    int totalPages = (int) Math.ceil(totalRecords * 1.0 / recordsPerPage);
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manager Dashboard</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    body {
        background-color: #f4f6f9;
    }
    .sidebar {
        min-height: 100vh;
        background: #0f172a;
    }
    .sidebar a {
        color: #cbd5e1;
        text-decoration: none;
        display: block;
        padding: 12px;
        border-radius: 8px;
    }
    .sidebar a:hover {
        background: #1e293b;
        color: #fff;
    }
</style>
</head>

<body>
<nav class="navbar navbar-expand-lg navbar-dark px-4"
     style="background: linear-gradient(90deg, #2563eb, #1e40af);">

    <a class="navbar-brand fw-bold" href="#">
        Inventory & Stock Management
    </a>

    <button class="navbar-toggler" type="button"
            data-bs-toggle="collapse"
            data-bs-target="#adminNavbar">
        <span class="navbar-toggler-icon"></span>
    </button>

    <div class="collapse navbar-collapse" id="adminNavbar">
        <ul class="navbar-nav ms-auto">
            <li class="nav-item"><a class="nav-link" href="AdminDashboard.jsp">Dashboard</a></li>
            <li class="nav-item"><a class="nav-link" href="AddProduct.jsp">Add Product</a></li>
            <li class="nav-item"><a class="nav-link" href="ContactUs.jsp">Contact Us</a></li>
            <li class="nav-item">
                <a class="nav-link" href="<%=request.getContextPath()%>/LogoutServlet">Logout</a>
            </li>
        </ul>
    </div>
</nav>
<div class="container-fluid">
    <div class="row">

        <!-- ================= SIDEBAR ================= -->
        <div class="col-md-2 sidebar p-3">
            <h4 class="text-white text-center mb-3">Manager Panel</h4>

            <a href="ManagerDashboard.jsp"
               class="<%= (category == null) ? "active" : "" %>">
               All Products
            </a>

            <hr style="border-color:#334155">

            <p class="text-light fw-bold mb-2">Categories</p>

            <a href="ManagerDashboard.jsp?category=Electronics"
               class="<%= "Electronics".equals(category) ? "active" : "" %>">Electronics</a>

            <a href="ManagerDashboard.jsp?category=Appliances"
               class="<%= "Appliances".equals(category) ? "active" : "" %>">Appliances</a>

            <a href="ManagerDashboard.jsp?category=Furniture"
               class="<%= "Furniture".equals(category) ? "active" : "" %>">Furniture</a>

            <a href="ManagerDashboard.jsp?category=Office Supplies"
               class="<%= "Office Supplies".equals(category) ? "active" : "" %>">Office Supplies</a>

            <a href="ManagerDashboard.jsp?category=Kitchen Items"
               class="<%= "Kitchen Items".equals(category) ? "active" : "" %>">Kitchen Items</a>

            <a href="ManagerDashboard.jsp?category=Stationery"
               class="<%= "Stationery".equals(category) ? "active" : "" %>">Stationery</a>

            <a href="ManagerDashboard.jsp?category=IT Accessories"
               class="<%= "IT Accessories".equals(category) ? "active" : "" %>">IT Accessories</a>

            <a href="ManagerDashboard.jsp?category=Storage"
               class="<%= "Storage".equals(category) ? "active" : "" %>">Storage</a>

            <hr style="border-color:#334155">

            <a href="<%=request.getContextPath()%>/LogoutServlet" class="text-danger">
                Logout
            </a>
        </div>


        <!-- MAIN CONTENT -->
        <div class="col-md-10 p-4">

            <h3 class="mb-4">Manager Dashboard</h3>
            
            <div class="row mb-4">


          
    <!-- TOTAL PRODUCTS -->
    <div class="col-md-3">
        <div class="card shadow-sm border-0">
            <div class="card-body text-center">
                <h6 class="text-muted">Total Products</h6>
                <h2 class="fw-bold text-primary"><%= totalRecords %></h2>
            </div>
        </div>
    </div>

<!-- LOW STOCK ALERT -->
<div class="col-md-3">
    <div class="card shadow-sm border-0">
        <div class="card-body text-center">
            <h6 class="text-muted">Low Stock Products</h6>
            <h2 class="fw-bold text-primary"><%= lowStockCount %></h2>
        </div>
    </div>
</div>
            


                    <h6 class="mb-4 text-muted">
    <% if(category != null) { %>
        Category: <span class="text-primary"><%= category %></span>
    <% } else { %>
        All Products
    <% } %>
</h6>

                    <table class="table table-hover table-bordered align-middle">
                        <thead class="table-dark">
                            <tr>
                                <th>ID</th>
                                <th>Name</th>
                                <th>Category</th>
                                <th>Qty</th>
                                <th>Price</th>
                                <th>Added by</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>

                        <% if(products.isEmpty()) { %>
                            <tr>
                                <td colspan="6" class="text-center text-muted">
                                    No Products Added Yet
                                </td>
                            </tr>
                        <% } else {
                            for(ProductModel p : products) { %>

                            <tr>
                                <td><%= p.getProductId() %></td>
                                <td><%= p.getProductName() %></td>
                                <td><%= p.getCategory() %></td>
                                <td><%= p.getQuantity() %></td>
                                <td>₹ <%= p.getPrice() %></td>
                                <td><%= p.getAddedBy() %></td>
                                <td>
                                    <a href="UpdateProduct.jsp?id=<%=p.getProductId()%>"
                                       class="btn btn-sm btn-warning">
                                        Update
                                    </a>
                                </td>
                            </tr>

                        <% } } %>

                        </tbody>
                    </table>
                    
                    <nav class="mt-4">
<ul class="pagination justify-content-center">

<li class="page-item <%= (currentPage==1)?"disabled":"" %>">
<a class="page-link"
   href="ManagerDashboard.jsp?<%= (category!=null?"category="+category+"&":"") %>page=<%=currentPage-1%>">
&laquo;
</a>
</li>

<% for(int i=1;i<=totalPages;i++){ %>
<li class="page-item <%= (i==currentPage)?"active":"" %>">
<a class="page-link"
   href="ManagerDashboard.jsp?<%= (category!=null?"category="+category+"&":"") %>page=<%=i%>">
<%=i%>
</a>
</li>
<% } %>

<li class="page-item <%= (currentPage==totalPages)?"disabled":"" %>">
<a class="page-link"
   href="ManagerDashboard.jsp?<%= (category!=null?"category="+category+"&":"") %>page=<%=currentPage+1%>">
&raquo;
</a>
</li>

</ul>
</nav>
                    

                </div>
            </div>

        </div>
    </div>
</div>

</body>
</html>
