<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Library System - Login</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
        rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
        rel="stylesheet">
  <style>
    body {
      background: linear-gradient(135deg, #0f2a47 0%, #1a5276 50%, #2e86c1 100%);
      min-height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
    }
    .login-card {
      border: none;
      border-radius: 20px;
      box-shadow: 0 25px 60px rgba(0,0,0,0.4);
      width: 420px;
      padding: 40px;
    }
    .brand-icon { font-size: 3.5rem; color: #1a5276; }
    .btn-login {
      background: linear-gradient(90deg, #1a5276, #2e86c1);
      border: none;
      border-radius: 10px;
      padding: 12px;
      font-size: 1rem;
      font-weight: 600;
    }
    .btn-login:hover { opacity: 0.9; }
    .form-control { border-radius: 10px; padding: 12px; }
    .form-control:focus { box-shadow: 0 0 0 3px rgba(46,134,193,0.3); }
  </style>
</head>
<body>
  <div class="login-card bg-white">
    <div class="text-center mb-4">
      <i class="bi bi-book-half brand-icon"></i>
      <h3 class="fw-bold mt-2 text-dark">Library System</h3>
      <p class="text-muted small">Sign in to your account</p>
    </div>

    <% String err = request.getParameter("error");
       String suc = request.getParameter("success"); %>
    <% if (err != null) { %>
      <div class="alert alert-danger alert-dismissible fade show" role="alert">
        <i class="bi bi-exclamation-triangle me-2"></i><%= err %>
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
      </div>
    <% } %>
    <% if (suc != null) { %>
      <div class="alert alert-success alert-dismissible fade show" role="alert">
        <i class="bi bi-check-circle me-2"></i><%= suc %>
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
      </div>
    <% } %>

    <form action="<%= request.getContextPath() %>/LoginServlet" method="post">
      <div class="mb-3">
        <label class="form-label fw-semibold">Email Address</label>
        <div class="input-group">
          <span class="input-group-text"><i class="bi bi-envelope"></i></span>
          <input type="email" name="email" class="form-control"
                 placeholder="admin@lib.com" required autofocus>
        </div>
      </div>
      <div class="mb-4">
        <label class="form-label fw-semibold">Password</label>
        <div class="input-group">
          <span class="input-group-text"><i class="bi bi-lock"></i></span>
          <input type="password" name="password" class="form-control"
                 placeholder="Enter password" required>
        </div>
      </div>
      <button type="submit" class="btn btn-login btn-primary w-100 text-white">
        <i class="bi bi-box-arrow-in-right me-2"></i>Login
      </button>
    </form>
    <p class="text-center mt-3 text-muted small">
      New user? <a href="signup.jsp" class="text-decoration-none fw-semibold">Create Account</a>
    </p>
  </div>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>