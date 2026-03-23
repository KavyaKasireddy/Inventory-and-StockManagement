<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manager Login</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    body {
        background: linear-gradient(135deg, #0f172a, #1e293b);
        min-height: 100vh;
    }
    .login-card {
        border-radius: 15px;
    }
</style>
</head>

<body>

<div class="container d-flex justify-content-center align-items-center" style="min-height:100vh;">
    <div class="card login-card shadow p-4" style="width: 380px;">

        <h3 class="text-center mb-2">Manager Login</h3>
        <p class="text-center text-muted mb-4">
            Access your inventory dashboard
        </p>

        <form action="<%=request.getContextPath()%>/LoginServlet" method="post">

            <div class="mb-3">
                <label class="form-label">Email</label>
                <input type="email" name="email" class="form-control"
                       placeholder="Enter manager email" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Password</label>
                <input type="password" name="password" class="form-control"
                       placeholder="Enter password" required>
            </div>

            <div class="d-grid">
                <button type="submit" class="btn btn-primary">
                    Login
                </button>
            </div>

        </form>

        <!-- Error Message -->
        <%
            if (request.getParameter("error") != null) {
        %>
            <p class="text-danger text-center mt-3">
                Invalid email or password!
            </p>
        <%
            }
        %>

        <hr>

        <p class="text-center mb-0">
            Back to 
            <a href="RoleSelection.jsp" class="text-decoration-none">Role Selection</a>
        </p>

    </div>
</div>

</body>
</html>
