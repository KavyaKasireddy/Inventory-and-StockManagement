<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Choose Your Access</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Google Font -->
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">

<style>
    body {
        font-family: 'Poppins', sans-serif;
        min-height: 100vh;
        background: radial-gradient(circle at top, #1d2671, #0f2027);
        display: flex;
        align-items: center;
        justify-content: center;
        color: #fff;
    }

    .glass-box {
        background: rgba(255, 255, 255, 0.15);
        backdrop-filter: blur(15px);
        border-radius: 20px;
        padding: 50px;
        max-width: 900px;
        width: 100%;
        box-shadow: 0 20px 40px rgba(0,0,0,0.3);
    }

    .role-tile {
        border-radius: 18px;
        padding: 35px 25px;
        text-align: center;
        background: rgba(255,255,255,0.2);
        transition: all 0.4s ease;
        cursor: pointer;
        height: 100%;
    }

    .role-tile:hover {
        transform: scale(1.08);
        background: rgba(255,255,255,0.35);
        box-shadow: 0 15px 30px rgba(0,0,0,0.4);
    }

    .role-icon {
        font-size: 55px;
        margin-bottom: 15px;
    }

    .role-title {
        font-weight: 600;
        font-size: 22px;
    }

    .role-desc {
        font-size: 14px;
        opacity: 0.9;
    }

    .page-title {
        font-weight: 600;
        letter-spacing: 1px;
    }
</style>
</head>

<body>

<div class="glass-box">
    <div class="text-center mb-5">
        <h1 class="page-title">Inventory Control Portal</h1>
        <p class="opacity-75">Select your access level to continue</p>
    </div>

    <div class="row g-4">

        <!-- Admin -->
        <div class="col-md-4">
            <form action="<%=request.getContextPath()%>/RoleServlet" method="post">
                <input type="hidden" name="role" value="admin">
                <div class="role-tile" onclick="this.closest('form').submit()">
                    <div class="role-icon">🛡️</div>
                    <div class="role-title">Administrator</div>
                    <div class="role-desc">System control, users & reports</div>
                </div>
            </form>
        </div>

        <!-- Manager -->
        <div class="col-md-4">
            <form action="<%=request.getContextPath()%>/RoleServlet" method="post">
                <input type="hidden" name="role" value="manager">
                <div class="role-tile" onclick="this.closest('form').submit()">
                    <div class="role-icon">📊</div>
                    <div class="role-title">Inventory Manager</div>
                    <div class="role-desc">Stock, orders & products</div>
                </div>
            </form>
        </div>

        <!-- Viewer -->
        <div class="col-md-4">
            <form action="<%=request.getContextPath()%>/RoleServlet" method="post">
                <input type="hidden" name="role" value="viewer">
                <div class="role-tile" onclick="this.closest('form').submit()">
                    <div class="role-icon">🔍</div>
                    <div class="role-title">Viewer</div>
                    <div class="role-desc">Read-only access to inventory</div>
                </div>
            </form>
        </div>

    </div>
</div>

</body>
</html>
