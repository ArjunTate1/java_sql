<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, model.Payment, model.User, dao.PaymentDAO" %>
<%
  User cu = (User) session.getAttribute("user");
  if (cu == null || !"admin".equals(cu.getRole())) {
    response.sendRedirect(request.getContextPath() + "/login.jsp"); return;
  }
  List<Payment> payments = new PaymentDAO().getAllPayments();
  double totalPending   = new PaymentDAO().totalPendingFine();
  String suc = request.getParameter("success");
  String err = request.getParameter("error");
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Fines and Payments</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
  <style> body { background:#f0f4f8; padding:24px; } </style>
</head>
<body>
  <div class="d-flex justify-content-between align-items-center mb-3">
    <h5 class="fw-bold"><i class="bi bi-cash-stack text-success me-2"></i>Fines &amp; Payments</h5>
    <div class="d-flex gap-2 align-items-center">
      <span class="badge bg-danger fs-6">
        Pending: &#8377;<%= String.format("%.2f", totalPending) %></span>
      <a href="adminDashboard.jsp" class="btn btn-sm btn-outline-secondary">
        <i class="bi bi-house"></i></a>
    </div>
  </div>

  <% if (suc != null) { %>
    <div class="alert alert-success alert-dismissible fade show">
      <i class="bi bi-check-circle me-2"></i><%= suc %>
      <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
  <% } %>
  <% if (err != null) { %>
    <div class="alert alert-danger"><%= err %></div>
  <% } %>

  <!-- Filter -->
  <div class="input-group mb-3" style="max-width:360px">
    <span class="input-group-text"><i class="bi bi-search"></i></span>
    <input type="text" class="form-control" placeholder="Search..." onkeyup="filterFines()">
  </div>

  <div class="card shadow-sm">
    <table class="table table-hover mb-0" id="fineTable">
      <thead style="background:#1a5276;color:#fff">
        <tr>
          <th>Pay ID</th><th>Issue ID</th><th>Student</th>
          <th>Book</th><th>Fine Amount</th><th>Status</th><th>Action</th>
        </tr>
      </thead>
      <tbody>
      <% for (Payment p : payments) { %>
        <tr>
          <td><code>#<%= p.getPaymentId() %></code></td>
          <td><code>#<%= p.getIssueId() %></code></td>
          <td><%= p.getUserName() %></td>
          <td><%= p.getBookTitle() %></td>
          <td class="fw-bold text-danger">&#8377;<%= String.format("%.2f",p.getAmount()) %></td>
          <td>
            <% if ("paid".equals(p.getStatus())) { %>
              <span class="badge bg-success"><i class="bi bi-check2"></i> Paid</span>
            <% } else { %>
              <span class="badge bg-danger"><i class="bi bi-clock"></i> Pending</span>
            <% } %>
          </td>
          <td>
            <% if ("pending".equals(p.getStatus())) { %>
            <form action="<%= request.getContextPath() %>/PaymentServlet"
                  method="post" style="display:inline">
              <input type="hidden" name="issueId" value="<%= p.getIssueId() %>">
              <button class="btn btn-sm btn-success">
                <i class="bi bi-check2-circle"></i> Mark Paid
              </button>
            </form>
            <% } else { %>
              <span class="text-muted small">Cleared</span>
            <% } %>
          </td>
        </tr>
      <% } %>
      </tbody>
    </table>
  </div>
<script>
function filterFines() {
  var q = event.target.value.toUpperCase();
  document.querySelectorAll('#fineTable tbody tr').forEach(function(r) {
    r.style.display = r.innerText.toUpperCase().indexOf(q) > -1 ? '' : 'none';
  });
}
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
