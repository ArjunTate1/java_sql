<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, model.*, dao.*" %>
<%
  User cu = (User) session.getAttribute("user");
  if (cu == null || !"admin".equals(cu.getRole())) {
    response.sendRedirect(request.getContextPath() + "/login.jsp"); return;
  }
  List<Issue> issues = new IssueDAO().getAllIssues();
  String suc = request.getParameter("success");
  String err = request.getParameter("error");
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Return Book</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
  <style>
    body { background:#f0f4f8; padding:24px; }
    .page-title { font-size:1.3rem; font-weight:700; margin-bottom:20px; }
  </style>
</head>
<body>
  <div class="d-flex justify-content-between align-items-center mb-3">
    <h5 class="page-title"><i class="bi bi-box-arrow-in-left me-2 text-primary"></i>Return Book</h5>
    <a href="adminDashboard.jsp" class="btn btn-sm btn-outline-secondary">
      <i class="bi bi-house"></i> Dashboard</a>
  </div>

  <% if (suc != null) { %>
    <div class="alert alert-success alert-dismissible fade show">
      <i class="bi bi-check-circle me-2"></i><%= suc %>
      <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
  <% } %>
  <% if (err != null) { %>
    <div class="alert alert-danger"><i class="bi bi-exclamation-triangle me-2"></i><%= err %></div>
  <% } %>

  <div class="card shadow-sm">
    <table class="table table-hover mb-0" id="retTable">
      <thead style="background:#1a5276;color:#fff">
        <tr>
          <th>Issue ID</th><th>Student</th><th>Book</th>
          <th>Issue Date</th><th>Due Date</th>
          <th>Status</th><th>Action</th>
        </tr>
      </thead>
      <tbody>
      <% for (Issue i : issues) { %>
        <% if ("issued".equals(i.getStatus())) { %>
        <tr>
          <td><code>#<%= i.getIssueId() %></code></td>
          <td><%= i.getUserName() %></td>
          <td><%= i.getBookTitle() %></td>
          <td><%= i.getIssueDate() %></td>
          <td>
            <% java.sql.Date today = new java.sql.Date(System.currentTimeMillis());
               boolean overdue = today.after(i.getReturnDate()); %>
            <span class="<%= overdue ? "text-danger fw-bold" : "" %>">
              <%= i.getReturnDate() %>
              <% if (overdue) { %> <i class="bi bi-exclamation-circle"></i><% } %>
            </span>
          </td>
          <td><span class="badge bg-warning text-dark">Issued</span></td>
          <td>
            <form action="<%= request.getContextPath() %>/ReturnBookServlet"
                  method="post" style="display:inline">
              <input type="hidden" name="issueId" value="<%= i.getIssueId() %>">
              <button type="submit" class="btn btn-sm btn-danger"
                      onclick="return confirm('Return book and calculate fine?')">
                <i class="bi bi-arrow-return-left"></i> Return
              </button>
            </form>
          </td>
        </tr>
        <% } %>
      <% } %>
      </tbody>
    </table>
  </div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>