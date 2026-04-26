<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Library System - Sign Up</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
        rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
        rel="stylesheet">
  <style>
    body {
      background: linear-gradient(135deg, #0f2a47, #2e86c1);
      min-height: 100vh;
      display: flex; align-items: center; justify-content: center;
    }
    .signup-card {
      border: none; border-radius: 20px;
      box-shadow: 0 25px 60px rgba(0,0,0,0.35);
      width: 480px; padding: 40px;
    }
    .form-control, .form-select { border-radius: 10px; padding: 11px; }
    .role-card {
      border: 2px solid #dee2e6; border-radius: 12px;
      padding: 16px; cursor: pointer; transition: all .2s;
    }
    .role-card:hover, .role-card.active { border-color: #2e86c1; background:#EBF5FB; }
  </style>
</head>
<body>
  <div class="signup-card bg-white">
    <div class="text-center mb-4">
      <i class="bi bi-person-plus-fill" style="font-size:2.8rem;color:#1a5276"></i>
      <h4 class="fw-bold mt-2">Create Account</h4>
    </div>

    <% String err = request.getParameter("error"); %>
    <% if (err != null) { %>
      <div class="alert alert-danger"><i class="bi bi-exclamation-triangle me-2"></i><%= err %></div>
    <% } %>

    <form action="<%= request.getContextPath() %>/SignupServlet" method="post">
      <div class="mb-3">
        <label class="form-label fw-semibold">Full Name</label>
        <input type="text" name="name" class="form-control" placeholder="John Doe" required>
      </div>
      <div class="mb-3">
        <label class="form-label fw-semibold">Email Address</label>
        <input type="email" name="email" class="form-control" placeholder="john@example.com" required>
      </div>
      <div class="mb-3">
        <label class="form-label fw-semibold">Password</label>
        <input type="password" name="password" class="form-control"
               placeholder="Minimum 6 characters" required minlength="6">
      </div>
      <div class="mb-3">
        <label class="form-label fw-semibold">Phone Number</label>
        <input type="tel" name="phone" class="form-control" placeholder="9900001234">
      </div>
      <div class="mb-4">
        <label class="form-label fw-semibold">Register As</label>
        <select name="role" class="form-select">
          <option value="student">Student</option>
          <option value="admin">Admin</option>
        </select>
      </div>
      <button type="submit" class="btn btn-primary w-100 py-2 fw-bold">
        <i class="bi bi-person-check me-2"></i>Register
      </button>
    </form>
    <p class="text-center mt-3 text-muted small">
      Already have an account? <a href="login.jsp" class="text-decoration-none fw-semibold">Login</a>
    </p>
  </div>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>