<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.Book, model.User, dao.BookDAO" %>
<%
  User cu = (User) session.getAttribute("user");
  if (cu == null || !"admin".equals(cu.getRole())) {
    response.sendRedirect(request.getContextPath() + "/login.jsp"); return;
  }
  int id = Integer.parseInt(request.getParameter("id"));
  Book b = new BookDAO().getBookById(id);
  if (b == null) {
    response.sendRedirect(request.getContextPath() + "/viewBooks.jsp?error=Book+not+found");
    return;
  }
  String err = request.getParameter("error");
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Edit Book</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
  <style>
    body { background: #f0f4f8; }
    .form-card {
      max-width: 560px; margin: 60px auto;
      background: #fff; border-radius: 16px;
      box-shadow: 0 8px 30px rgba(0,0,0,.1); padding: 40px;
    }
    .form-control, .form-select { border-radius: 10px; }
  </style>
</head>
<body>
  <div class="form-card">
    <h5 class="fw-bold mb-1">
      <i class="bi bi-pencil-square text-warning me-2"></i>Edit Book
    </h5>
    <p class="text-muted small mb-4">Modify the book details and click Save</p>

    <% if (err != null) { %>
      <div class="alert alert-danger"><i class="bi bi-exclamation-triangle me-2"></i><%= err %></div>
    <% } %>

    <form action="<%= request.getContextPath() %>/UpdateBookServlet" method="post"
          onsubmit="return validateForm()">
      <input type="hidden" name="bookId" value="<%= b.getBookId() %>">

      <div class="mb-3">
        <label class="form-label fw-semibold">Book Title <span class="text-danger">*</span></label>
        <input type="text" name="title" class="form-control"
               value="<%= b.getTitle() %>" required>
      </div>
      <div class="mb-3">
        <label class="form-label fw-semibold">Author <span class="text-danger">*</span></label>
        <input type="text" name="author" class="form-control"
               value="<%= b.getAuthor() %>" required>
      </div>
      <div class="mb-3">
        <label class="form-label fw-semibold">Category</label>
        <select name="category" class="form-select">
          <% String[] cats = {"Programming","Computer Science","Software Engineering","Mathematics","Physics","General"};
             for (String c : cats) { %>
            <option <%= c.equals(b.getCategory()) ? "selected" : "" %>><%= c %></option>
          <% } %>
        </select>
      </div>
      <div class="mb-3">
        <label class="form-label fw-semibold">ISBN</label>
        <input type="text" name="isbn" class="form-control"
               value="<%= b.getIsbn() %>">
      </div>
      <div class="mb-3">
        <label class="form-label fw-semibold">Total Quantity <span class="text-danger">*</span></label>
        <input type="number" name="quantity" class="form-control"
               min="1" value="<%= b.getQuantity() %>" required>
      </div>
      <div class="mb-4">
        <label class="form-label fw-semibold">Available Copies <span class="text-danger">*</span></label>
        <input type="number" name="available" class="form-control"
               min="0" max="<%= b.getQuantity() %>" value="<%= b.getAvailable() %>" required>
        <div class="form-text">Must not exceed Total Quantity.</div>
      </div>
      <div class="d-flex gap-2">
        <button type="submit" class="btn btn-warning flex-fill fw-semibold">
          <i class="bi bi-floppy me-1"></i>Save Changes
        </button>
        <a href="viewBooks.jsp" class="btn btn-outline-secondary flex-fill">Cancel</a>
      </div>
    </form>
  </div>
<script>
function validateForm() {
  var qty  = parseInt(document.querySelector('[name=quantity]').value);
  var avl  = parseInt(document.querySelector('[name=available]').value);
  if (qty < 1)   { alert('Quantity must be at least 1'); return false; }
  if (avl > qty) { alert('Available cannot exceed Quantity'); return false; }
  if (avl < 0)   { alert('Available cannot be negative'); return false; }
  return true;
}
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
