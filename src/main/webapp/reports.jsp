<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, model.Issue, model.User, dao.IssueDAO" %>
<%
  User cu = (User) session.getAttribute("user");
  if (cu == null || !"admin".equals(cu.getRole())) {
    response.sendRedirect(request.getContextPath() + "/login.jsp"); return;
  }
  List<Issue> all = new IssueDAO().getAllIssues();
  int issuedCnt = 0, returnedCnt = 0, overdueCnt = 0;
  for (Issue i : all) {
    if      ("issued"  .equals(i.getStatus())) issuedCnt++;
    else if ("returned".equals(i.getStatus())) returnedCnt++;
    else                                         overdueCnt++;
  }
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Reports</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
  <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
  <style> body { background:#f0f4f8; padding:24px; } </style>
</head>
<body>
  <div class="d-flex justify-content-between mb-4">
    <h5 class="fw-bold"><i class="bi bi-bar-chart-line me-2 text-primary"></i>Issue Reports</h5>
    <a href="adminDashboard.jsp" class="btn btn-sm btn-outline-secondary">
      <i class="bi bi-house"></i></a>
  </div>

  <div class="row g-3 mb-4">
    <div class="col-md-4">
      <div class="card text-white p-4 text-center" style="background:#fd7e14;border-radius:14px">
        <i class="bi bi-box-arrow-up-right fs-2 mb-2"></i>
        <h6>Currently Issued</h6><h1><%= issuedCnt %></h1>
      </div>
    </div>
    <div class="col-md-4">
      <div class="card text-white p-4 text-center" style="background:#28a745;border-radius:14px">
        <i class="bi bi-check2-circle fs-2 mb-2"></i>
        <h6>Returned</h6><h1><%= returnedCnt %></h1>
      </div>
    </div>
    <div class="col-md-4">
      <div class="card text-white p-4 text-center" style="background:#dc3545;border-radius:14px">
        <i class="bi bi-exclamation-triangle fs-2 mb-2"></i>
        <h6>Overdue</h6><h1><%= overdueCnt %></h1>
      </div>
    </div>
  </div>

  <div class="row g-3 mb-4">
    <div class="col-md-6">
      <div class="card p-4 shadow-sm">
        <h6 class="fw-bold mb-3">Issue Status Distribution</h6>
        <canvas id="pie"></canvas>
      </div>
    </div>
    <div class="col-md-6">
      <div class="card p-4 shadow-sm">
        <h6 class="fw-bold mb-3">All Issues Log
          <input type="text" id="rSearch" class="form-control form-control-sm d-inline w-50 ms-3"
                 placeholder="Search..." onkeyup="filterReport()">
        </h6>
        <div style="max-height:320px;overflow-y:auto">
          <table class="table table-sm table-hover" id="rTable">
            <thead class="table-dark">
              <tr><th>ID</th><th>Student</th><th>Book</th><th>Status</th><th>Fine</th></tr>
            </thead>
            <tbody>
            <% for (Issue i : all) { %>
              <tr>
                <td><code>#<%= i.getIssueId() %></code></td>
                <td><%= i.getUserName() %></td>
                <td><%= i.getBookTitle() %></td>
                <td>
                  <% String st = i.getStatus();
                     String cls = "issued".equals(st)?"bg-warning text-dark":
                                  "returned".equals(st)?"bg-success":"bg-danger"; %>
                  <span class="badge <%= cls %>"><%= st %></span>
                </td>
                <td>&#8377;<%= i.getFine() %></td>
              </tr>
            <% } %>
            </tbody>
          </table>
        </div>
      </div>
    </div>
  </div>

<script>
  new Chart(document.getElementById('pie'), {
    type: 'pie',
    data: {
      labels: ['Issued', 'Returned', 'Overdue'],
      datasets: [{
        data: [<%= issuedCnt %>, <%= returnedCnt %>, <%= overdueCnt %>],
        backgroundColor: ['#fd7e14','#28a745','#dc3545'],
        borderWidth: 2
      }]
    }
  });
  function filterReport() {
    var q = document.getElementById('rSearch').value.toUpperCase();
    document.querySelectorAll('#rTable tbody tr').forEach(function(r) {
      r.style.display = r.innerText.toUpperCase().indexOf(q) > -1 ? '' : 'none';
    });
  }
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>