<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Contact Us</title>

<link rel="stylesheet"
    href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">

<style>
    body {
        background-color: #f4f6f9;
    }
    .navbar-brand {
        font-weight: bold;
    }
    .contact-box {
        background: white;
        padding: 30px;
        border-radius: 8px;
        margin-top: 40px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.1);
    }
</style>
</head>

<body>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <a class="navbar-brand" href="#">STUDENT PORTAL</a>

    <button class="navbar-toggler" type="button" data-toggle="collapse"
        data-target="#navbarNav">
        <span class="navbar-toggler-icon"></span>
    </button>

    <div class="collapse navbar-collapse" id="navbarNav">
        <ul class="navbar-nav ml-auto">
            <li class="nav-item">
                <a class="nav-link" href="dashboard.jsp">Home</a>
            </li>
            <li class="nav-item active">
                <a class="nav-link" href="contact.jsp">Contact Us</a>
            </li>
            <li class="nav-item">
                <a class="nav-link text-warning" href="LogoutServlet">Logout</a>
            </li>
        </ul>
    </div>
</nav>

<!-- CONTACT CONTENT -->
<div class="container">
    <div class="contact-box text-center">

        <h3>Contact Us</h3>
        <p class="mt-3">
            This is the contact page.
        </p>

        <hr>

        <h5>
            Welcome,
            <span class="text-primary">
                <%= session.getAttribute("un") %>
            </span>
        </h5>

        <p class="mt-3">
            📧 Email: support@studentportal.com<br>
            📞 Phone: +91 98765 43210<br>
            🏢 Address: VCube Software Solutions
        </p>

    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/jquery@3.5.1/dist/jquery.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
