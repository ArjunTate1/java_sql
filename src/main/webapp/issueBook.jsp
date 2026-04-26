<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, model.*, dao.*" %>
<%
  User cu = (User) session.getAttribute("user");
  if (cu == null || !"admin".equals(cu.getRole())) {
    response.sendRedirect(request.getContextPath() + "/login.jsp"); return;
  }
  List<Book> books    = new BookDAO().getAllBooks();
  List<User> students = new UserDAO().getAllStudents();
  String suc = request.getParameter("success");
  String err = request.getParameter("error");
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Issue Book</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
  <style>
    body { background:#f0f4f8; }
    .form-card { max-width:580px; margin:50px auto;
      background:#fff; border-radius:16px;
      box-shadow:0 8px 30px rgba(0,0,0,.1); padding:40px; }
    .form-control, .form-select { border-radius:10px; }
  </style>
</head>
<body>
  <div class="form-card">
    <h5 class="fw-bold mb-1">
      <i class="bi bi-box-arrow-up-right text-success me-2"></i>Issue Book to Student
    </h5>
    <p class="text-muted small mb-4">Fine: &#8377;5 per day after due date</p>

    <% if (suc != null) { %>
      <div class="alert alert-success"><i class="bi bi-check-circle me-2"></i><%= suc %></div>
    <% } %>
    <% if (err != null) { %>
      <div class="alert alert-danger"><i class="bi bi-exclamation-triangle me-2"></i><%= err %></div>
    <% } %>

    <form action="<%= request.getContextPath() %>/IssueBookServlet" method="post">
      <div class="mb-3">
        <label class="form-label fw-semibold">Select Student</label>
        <select name="userId" class="form-select" required>
          <option value="" disabled selected>-- Choose Student --</option>
          <% for (User s : students) { %>
            <option value="<%= s.getUserId() %>">
              <%= s.getName() %> (<%= s.getEmail() %>)
            </option>
          <% } %>
        </select>
      </div>
      <div class="mb-3">
        <label class="form-label fw-semibold">Select Book</label>
        <select name="bookId" class="form-select" required>
          <option value="" disabled selected>-- Choose Book --</option>
          <% for (Book b : books) { %>
            <% if (b.getAvailable() > 0) { %>
              <option value="<%= b.getBookId() %>">
                <%= b.getTitle() %> by <%= b.getAuthor() %>
                (Available: <%= b.getAvailable() %>)
              </option>
            <% } %>
          <% } %>
        </select>
      </div>
      <div class="mb-4">
        <label class="form-label fw-semibold">Return Due Date</label>
        <input type="date" name="returnDate" class="form-control"
               min="<%= new java.sql.Date(System.currentTimeMillis()) %>" required>
      </div>
      <div class="d-flex gap-2">
        <button type="submit" class="btn btn-success flex-fill">
          <i class="bi bi-check2-circle me-1"></i>Issue Book</button>
        <a href="adminDashboard.jsp" class="btn btn-outline-secondary flex-fill">Cancel</a>
      </div>
    </form>
  </div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>