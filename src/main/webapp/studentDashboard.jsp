<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, model.Issue, model.User, model.Book, dao.IssueDAO, dao.BookDAO" %>
<%
  User cu = (User) session.getAttribute("user");
  if (cu == null) {
    response.sendRedirect(request.getContextPath() + "/login.jsp"); return;
  }
  List<Issue>  myIssues = new IssueDAO().getIssuesByUser(cu.getUserId());
  List<Book>   allBooks = new BookDAO().getAllBooks();
  int activeIssues = 0; double totalFine = 0;
  for (Issue i : myIssues) {
    if ("issued".equals(i.getStatus())) activeIssues++;
    totalFine += i.getFine();
  }
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Student Dashboard</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
  <style>
    body { background:#f0f4f8; }
    .topbar { background:#fff; padding:14px 28px;
      box-shadow:0 2px 8px rgba(0,0,0,.08); margin-bottom:28px; }
    .stat-card { border:none; border-radius:14px;
      box-shadow:0 4px 16px rgba(0,0,0,.08); }
  </style>
</head>
<body>
  <div class="topbar d-flex justify-content-between align-items-center">
    <div>
      <h5 class="mb-0 fw-bold">
        <i class="bi bi-mortarboard-fill text-primary me-2"></i>Student Portal
      </h5>
      <small class="text-muted">Welcome, <%= cu.getName() %></small>
    </div>
    <div>
      <span class="badge bg-success me-2">Student</span>
      <a href="<%= request.getContextPath() %>/LogoutServlet"
         class="btn btn-sm btn-outline-danger">
        <i class="bi bi-box-arrow-right"></i> Logout</a>
    </div>
  </div>

  <div class="container-fluid px-4">
    <!-- Stats -->
    <div class="row g-3 mb-4">
      <div class="col-md-4">
        <div class="card stat-card p-4" style="border-left:5px solid #2e86c1">
          <div class="text-muted small">Books Issued</div>
          <div class="h2 fw-bold text-primary mb-0"><%= myIssues.size() %></div>
        </div>
      </div>
      <div class="col-md-4">
        <div class="card stat-card p-4" style="border-left:5px solid #fd7e14">
          <div class="text-muted small">Currently Borrowed</div>
          <div class="h2 fw-bold text-warning mb-0"><%= activeIssues %></div>
        </div>
      </div>
      <div class="col-md-4">
        <div class="card stat-card p-4" style="border-left:5px solid #dc3545">
          <div class="text-muted small">Total Fine</div>
          <div class="h2 fw-bold text-danger mb-0">&#8377;<%= totalFine %></div>
        </div>
      </div>
    </div>

    <!-- My Issues -->
    <div class="card shadow-sm mb-4">
      <div class="card-header fw-bold">
        <i class="bi bi-journal-bookmark me-2"></i>My Issued Books
      </div>
      <table class="table table-hover mb-0">
        <thead class="table-dark">
          <tr><th>Book</th><th>Issue Date</th><th>Due Date</th>
              <th>Status</th><th>Fine</th></tr>
        </thead>
        <tbody>
        <% if (myIssues.isEmpty()) { %>
          <tr><td colspan="5" class="text-center text-muted py-3">
            No books issued yet.</td></tr>
        <% } %>
        <% for (Issue i : myIssues) { %>
          <tr>
            <td class="fw-semibold"><%= i.getBookTitle() %></td>
            <td><%= i.getIssueDate() %></td>
            <td>
              <% java.sql.Date today = new java.sql.Date(System.currentTimeMillis());
                 boolean ov = "issued".equals(i.getStatus()) && today.after(i.getReturnDate()); %>
              <span class="<%= ov ? "text-danger fw-bold" : "" %>"><%= i.getReturnDate() %></span>
              <% if (ov) { %><i class="bi bi-exclamation-circle text-danger"></i><% } %>
            </td>
            <td>
              <% String st = i.getStatus();
                 String cls = "issued".equals(st)  ? "bg-warning text-dark" :
                              "returned".equals(st) ? "bg-success" : "bg-danger"; %>
              <span class="badge <%= cls %>"><%= st %></span>
            </td>
            <td>
              <% if (i.getFine() > 0) { %>
                <span class="text-danger fw-bold">&#8377;<%= i.getFine() %></span>
              <% } else { %>
                <span class="text-success">No fine</span>
              <% } %>
            </td>
          </tr>
        <% } %>
        </tbody>
      </table>
    </div>

    <!-- Browse Books -->
    <div class="card shadow-sm">
      <div class="card-header fw-bold">
        <i class="bi bi-collection me-2"></i>Browse Available Books
        <input type="text" id="bSearch" class="form-control form-control-sm d-inline w-25 ms-3"
               placeholder="Search books..." onkeyup="filterBrowse()">
      </div>
      <table class="table table-hover mb-0" id="browseTable">
        <thead class="table-secondary">
          <tr><th>Title</th><th>Author</th><th>Category</th><th>Available</th></tr>
        </thead>
        <tbody>
        <% for (Book b : allBooks) { %>
          <tr>
            <td><%= b.getTitle() %></td>
            <td><%= b.getAuthor() %></td>
            <td><%= b.getCategory() %></td>
            <td>
              <% if (b.getAvailable() > 0) { %>
                <span class="badge bg-success"><%= b.getAvailable() %> copies</span>
              <% } else { %>
                <span class="badge bg-danger">Unavailable</span>
              <% } %>
            </td>
          </tr>
        <% } %>
        </tbody>
      </table>
    </div>
  </div>

<script>
function filterBrowse() {
  var q = document.getElementById('bSearch').value.toUpperCase();
  document.querySelectorAll('#browseTable tbody tr').forEach(function(r) {
    r.style.display = r.innerText.toUpperCase().indexOf(q) > -1 ? '' : 'none';
  });
}
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
