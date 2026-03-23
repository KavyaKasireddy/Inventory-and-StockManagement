<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Create Account</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    body {
        background: linear-gradient(135deg, #2563eb, #1e40af);
        min-height: 100vh;
    }
    .register-card {
        border-radius: 15px;
    }
</style>
</head>

<body>

<div class="container d-flex justify-content-center align-items-center" style="min-height:100vh;">
    <div class="card register-card shadow p-4" style="width: 400px;">

        <h3 class="text-center mb-2">Create an Account</h3>
        <p class="text-center text-muted mb-4">
            Inventory & Stock Management
        </p>

        <form action="<%=request.getContextPath()%>/RegisterServlet" method="post">

            <div class="mb-3">
                <label class="form-label">Full Name</label>
                <input type="text" name="name" class="form-control"
                       placeholder="Enter your name" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Email Address</label>
                <input type="email" name="email" class="form-control"
                       placeholder="Enter your email" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Password</label>
                <input type="password" name="password" class="form-control"
                       placeholder="Create a password" required>
            </div>

            <div class="d-grid">
                <button type="submit" class="btn btn-primary">
                    Register
                </button>
            </div>

        </form>

        <hr>

        <p class="text-center mb-0">
            Already have an account?
            <a href="Login.jsp" class="text-decoration-none">Login here</a>
        </p>

    </div>
</div>

</body>
</html>
