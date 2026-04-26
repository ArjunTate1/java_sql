<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.User" %>
<%
  User cu = (User) session.getAttribute("user");
  if (cu == null || !"admin".equals(cu.getRole())) {
    response.sendRedirect(request.getContextPath() + "/login.jsp"); return;
  }
  String err = request.getParameter("error");
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Add Book</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
  <style>
    body { background:#f0f4f8; }
    .form-card { max-width:560px; margin:60px auto;
      background:#fff; border-radius:16px;
      box-shadow:0 8px 30px rgba(0,0,0,.1); padding:40px; }
    .form-control { border-radius:10px; }
  </style>
</head>
<body>
  <div class="form-card">
    <h5 class="fw-bold mb-1"><i class="bi bi-plus-circle-fill text-primary me-2"></i>Add New Book</h5>
    <p class="text-muted small mb-4">Fill all fields and click Save</p>

    <% if (err != null) { %>
      <div class="alert alert-danger"><i class="bi bi-exclamation-triangle me-2"></i><%= err %></div>
    <% } %>

    <form action="<%= request.getContextPath() %>/AddBookServlet" method="post"
          onsubmit="return validateForm()">
      <div class="mb-3">
        <label class="form-label fw-semibold">Book Title <span class="text-danger">*</span></label>
        <input type="text" name="title" class="form-control" placeholder="e.g. Clean Code" required>
      </div>
      <div class="mb-3">
        <label class="form-label fw-semibold">Author <span class="text-danger">*</span></label>
        <input type="text" name="author" class="form-control" placeholder="e.g. Robert C. Martin" required>
      </div>
      <div class="mb-3">
        <label class="form-label fw-semibold">Category</label>
        <select name="category" class="form-select">
          <option>Programming</option>
          <option>Computer Science</option>
          <option>Software Engineering</option>
          <option>Mathematics</option>
          <option>Physics</option>
          <option>General</option>
        </select>
      </div>
      <div class="mb-3">
        <label class="form-label fw-semibold">ISBN</label>
        <input type="text" name="isbn" class="form-control" placeholder="e.g. 9780132350884">
      </div>
      <div class="mb-4">
        <label class="form-label fw-semibold">Quantity <span class="text-danger">*</span></label>
        <input type="number" name="quantity" class="form-control" min="1" value="1" required>
      </div>
      <div class="d-flex gap-2">
        <button type="submit" class="btn btn-primary flex-fill">
          <i class="bi bi-floppy me-1"></i>Save Book</button>
        <a href="viewBooks.jsp" class="btn btn-outline-secondary flex-fill">Cancel</a>
      </div>
    </form>
  </div>
<script>
function validateForm() {
  var qty = document.querySelector('[name=quantity]').value;
  if (parseInt(qty) < 1) { alert('Quantity must be at least 1'); return false; }
  return true;
}
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>