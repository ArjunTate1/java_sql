<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, model.Book, model.User, dao.BookDAO" %>
<%
  User cu = (User) session.getAttribute("user");
  if (cu == null) { response.sendRedirect(request.getContextPath()+"/login.jsp"); return; }
  List<Book> books = new BookDAO().getAllBooks();
  String suc = request.getParameter("success");
  String err = request.getParameter("error");
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>View Books</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
  <style>
    body { background: #f0f4f8; }
    .page-header { background: linear-gradient(90deg,#1a5276,#2e86c1);
      color: #fff; padding: 20px 28px; border-radius: 0 0 16px 16px; margin-bottom: 24px; }
    .table-hover tbody tr:hover { background: #EBF5FB; }
    .badge-avail { background: #d4edda; color: #155724; border-radius: 8px; padding: 4px 10px; }
    .badge-none  { background: #f8d7da; color: #721c24; border-radius: 8px; padding: 4px 10px; }
  </style>
</head>
<body>
  <div class="page-header d-flex justify-content-between align-items-center">
    <div>
      <h4 class="mb-0"><i class="bi bi-collection-fill me-2"></i>Book Catalog</h4>
      <small><%= books.size() %> books in library</small>
    </div>
    <div class="d-flex gap-2">
      <a href="addBook.jsp" class="btn btn-light btn-sm fw-semibold">
        <i class="bi bi-plus-circle me-1"></i>Add Book</a>
      <a href="adminDashboard.jsp" class="btn btn-outline-light btn-sm">
        <i class="bi bi-house"></i></a>
    </div>
  </div>

  <div class="container-fluid px-4">
    <% if (suc != null) { %>
      <div class="alert alert-success alert-dismissible fade show">
        <i class="bi bi-check-circle me-2"></i><%= suc %>
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
      </div>
    <% } %>
    <% if (err != null) { %>
      <div class="alert alert-danger alert-dismissible fade show">
        <i class="bi bi-exclamation-triangle me-2"></i><%= err %>
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
      </div>
    <% } %>

    <!-- Live search -->
    <div class="card shadow-sm mb-3 p-3">
      <div class="input-group">
        <span class="input-group-text bg-white"><i class="bi bi-search"></i></span>
        <input type="text" id="searchBox" class="form-control"
               placeholder="Search by title, author, category, ISBN..."
               onkeyup="filterBooks()">
      </div>
    </div>

    <div class="card shadow-sm">
      <table class="table table-hover mb-0" id="bookTable">
        <thead style="background:#1a5276; color:#fff;">
          <tr>
            <th>#</th><th>Title</th><th>Author</th><th>Category</th>
            <th>ISBN</th><th>Qty</th><th>Available</th>
            <% if ("admin".equals(cu.getRole())) { %><th>Actions</th><% } %>
          </tr>
        </thead>
        <tbody>
        <% for (Book b : books) { %>
          <tr>
            <td><%= b.getBookId() %></td>
            <td class="fw-semibold"><%= b.getTitle() %></td>
            <td><%= b.getAuthor() %></td>
            <td><span class="badge bg-secondary"><%= b.getCategory() %></span></td>
            <td><code><%= b.getIsbn() %></code></td>
            <td><%= b.getQuantity() %></td>
            <td>
              <% if (b.getAvailable() > 0) { %>
                <span class="badge-avail"><i class="bi bi-check2"></i> <%= b.getAvailable() %></span>
              <% } else { %>
                <span class="badge-none">Out of Stock</span>
              <% } %>
            </td>
            <% if ("admin".equals(cu.getRole())) { %>
            <td>
              <a href="editBook.jsp?id=<%= b.getBookId() %>"
                 class="btn btn-sm btn-outline-primary me-1">
                <i class="bi bi-pencil"></i></a>
              <a href="<%= request.getContextPath() %>/DeleteBookServlet?id=<%= b.getBookId() %>"
                 class="btn btn-sm btn-outline-danger"
                 onclick="return confirm('Delete: <%= b.getTitle() %>?')">
                <i class="bi bi-trash"></i></a>
            </td>
            <% } %>
          </tr>
        <% } %>
        </tbody>
      </table>
    </div>
  </div>

<script>
function filterBooks() {
  var q = document.getElementById('searchBox').value.toUpperCase();
  var rows = document.querySelectorAll('#bookTable tbody tr');
  rows.forEach(function(row) {
    row.style.display = row.innerText.toUpperCase().indexOf(q) > -1 ? '' : 'none';
  });
}
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
