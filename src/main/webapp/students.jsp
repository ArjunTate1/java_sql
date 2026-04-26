<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, model.User, dao.UserDAO" %>
<%
  User cu = (User) session.getAttribute("user");
  if (cu == null || !"admin".equals(cu.getRole())) {
    response.sendRedirect(request.getContextPath() + "/login.jsp"); return;
  }
  List<User> students = new UserDAO().getAllStudents();
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Students</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
  <style> body { background:#f0f4f8; padding:24px; } </style>
</head>
<body>
  <div class="d-flex justify-content-between align-items-center mb-3">
    <h5 class="fw-bold">
      <i class="bi bi-people-fill text-primary me-2"></i>Registered Students
      <span class="badge bg-secondary ms-2"><%= students.size() %></span>
    </h5>
    <a href="adminDashboard.jsp" class="btn btn-sm btn-outline-secondary">
      <i class="bi bi-house"></i></a>
  </div>

  <div class="input-group mb-3" style="max-width:360px">
    <span class="input-group-text"><i class="bi bi-search"></i></span>
    <input type="text" id="sSearch" class="form-control"
           placeholder="Search students..." onkeyup="filterStudents()">
  </div>

  <div class="card shadow-sm">
    <table class="table table-hover mb-0" id="stuTable">
      <thead style="background:#1a5276;color:#fff">
        <tr><th>#</th><th>Name</th><th>Email</th><th>Phone</th><th>Joined</th></tr>
      </thead>
      <tbody>
      <% for (User s : students) { %>
        <tr>
          <td><%= s.getUserId() %></td>
          <td class="fw-semibold">
            <i class="bi bi-person-circle text-secondary me-1"></i><%= s.getName() %></td>
          <td><%= s.getEmail() %></td>
          <td><%= s.getPhone() != null ? s.getPhone() : "-" %></td>
          <td><span class="badge bg-light text-dark">Active</span></td>
        </tr>
      <% } %>
      </tbody>
    </table>
  </div>
<script>
function filterStudents() {
  var q = document.getElementById('sSearch').value.toUpperCase();
  document.querySelectorAll('#stuTable tbody tr').forEach(function(r) {
    r.style.display = r.innerText.toUpperCase().indexOf(q) > -1 ? '' : 'none';
  });
}
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
