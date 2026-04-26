<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.User, dao.BookDAO, dao.UserDAO, dao.IssueDAO, dao.PaymentDAO" %>

<%
User currentUser = (User) session.getAttribute("user");
if (currentUser == null || !"admin".equals(currentUser.getRole())) {
    response.sendRedirect(request.getContextPath() + "/login.jsp");
    return;
}

BookDAO bDao = new BookDAO();
UserDAO uDao = new UserDAO();
IssueDAO iDao = new IssueDAO();
PaymentDAO pDao = new PaymentDAO();

int totalBooks = bDao.countBooks();
int available = bDao.countAvailable();
int students = uDao.countStudents();
int issued = iDao.countIssued();
int overdue = iDao.countOverdue();
double pending = pDao.totalPendingFine();
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Admin Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<style>
:root { --sidebar-width: 240px; }

body {
  margin: 0;
  background: #f0f4f8;
  font-family: 'Segoe UI', sans-serif;
}

body.dark {
  background: #121212 !important;
  color: #e0e0e0 !important;
}

body.dark .main-content { background: #1e1e1e !important; }
body.dark .card { background: #2d2d2d !important; color: #e0e0e0 !important; }
body.dark .sidebar { background: #0d1b2e !important; }

/* SIDEBAR */
.sidebar {
  width: var(--sidebar-width);
  min-height: 100vh;
  background: linear-gradient(180deg, #0f2a47, #1a5276);
  position: fixed;
  top: 0;
  left: 0;
  display: flex;
  flex-direction: column;
  z-index: 100;
}

.sidebar-brand {
  padding: 24px 20px 16px;
  color: #fff;
  font-size: 1.1rem;
  font-weight: 700;
  border-bottom: 1px solid rgba(255,255,255,0.1);
  text-align: center;
}

.nav-link {
  color: #aed6f1 !important;
  padding: 12px 20px;
  border-radius: 0;
  transition: background .2s;
  font-size: 0.9rem;
}

.nav-link:hover,
.nav-link.active {
  background: rgba(255,255,255,0.12) !important;
  color: #fff !important;
}

.nav-link i {
  width: 20px;
  margin-right: 8px;
}

/* MAIN */
.main-content {
  margin-left: var(--sidebar-width);
  min-height: 100vh;
  background: #f0f4f8;
}

.topbar {
  background: #fff;
  padding: 14px 28px;
  box-shadow: 0 2px 8px rgba(0,0,0,.08);
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.stat-card {
  border: none;
  border-radius: 16px;
  box-shadow: 0 4px 16px rgba(0,0,0,.08);
  transition: transform .2s;
}

.stat-card:hover {
  transform: translateY(-4px);
}
</style>
</head>

<body>

<!-- SIDEBAR -->
<div class="sidebar">
  <div class="sidebar-brand">
    <i class="bi bi-book-half me-2"></i>LibraryMS
  </div>

  <nav class="nav flex-column pt-2">
    <a class="nav-link active" href="adminDashboard.jsp">
      <i class="bi bi-speedometer2"></i>Dashboard</a>

    <a class="nav-link" href="addBook.jsp">
      <i class="bi bi-plus-circle"></i>Add Book</a>

    <a class="nav-link" href="viewBooks.jsp">
      <i class="bi bi-collection-fill"></i>View Books</a>

    <a class="nav-link" href="issueBook.jsp">
      <i class="bi bi-box-arrow-up-right"></i>Issue Book</a>

    <a class="nav-link" href="returnBook.jsp">
      <i class="bi bi-box-arrow-in-left"></i>Return Book</a>

    <a class="nav-link" href="students.jsp">
      <i class="bi bi-people-fill"></i>Students</a>

    <a class="nav-link" href="fine.jsp">
      <i class="bi bi-cash-stack"></i>Fines</a>

    <a class="nav-link" href="reports.jsp">
      <i class="bi bi-bar-chart-line"></i>Reports</a>

    <div class="mt-auto p-3">
      <a href="<%= request.getContextPath() %>/LogoutServlet"
         class="btn btn-outline-light btn-sm w-100">
        <i class="bi bi-box-arrow-right me-1"></i>Logout</a>
    </div>
  </nav>
</div>

<!-- MAIN -->
<div class="main-content">

<!-- TOPBAR -->
<div class="topbar">
  <div>
    <h5 class="mb-0 fw-bold">Dashboard</h5>
    <small class="text-muted">Welcome, <%= currentUser.getName() %></small>
  </div>

  <div class="d-flex align-items-center gap-3">
    <button onclick="toggleDark()" class="btn btn-sm btn-outline-secondary">
      <i class="bi bi-moon-stars-fill"></i> Dark Mode
    </button>
    <span class="badge bg-danger rounded-pill">Admin</span>
  </div>
</div>

<div class="p-4">

<!-- STAT CARDS -->
<div class="row g-3 mb-4">

<div class="col-xl-2 col-md-4 col-6">
<div class="card stat-card p-3" style="border-left:5px solid #2e86c1">
<div class="text-muted small">Total Books</div>
<div class="h3 fw-bold text-primary mb-0"><%= totalBooks %></div>
</div>
</div>

<div class="col-xl-2 col-md-4 col-6">
<div class="card stat-card p-3" style="border-left:5px solid #28a745">
<div class="text-muted small">Available</div>
<div class="h3 fw-bold text-success mb-0"><%= available %></div>
</div>
</div>

<div class="col-xl-2 col-md-4 col-6">
<div class="card stat-card p-3" style="border-left:5px solid #fd7e14">
<div class="text-muted small">Issued</div>
<div class="h3 fw-bold text-warning mb-0"><%= issued %></div>
</div>
</div>

<div class="col-xl-2 col-md-4 col-6">
<div class="card stat-card p-3" style="border-left:5px solid #dc3545">
<div class="text-muted small">Overdue</div>
<div class="h3 fw-bold text-danger mb-0"><%= overdue %></div>
</div>
</div>

<div class="col-xl-2 col-md-4 col-6">
<div class="card stat-card p-3" style="border-left:5px solid #6f42c1">
<div class="text-muted small">Students</div>
<div class="h3 fw-bold mb-0" style="color:#6f42c1"><%= students %></div>
</div>
</div>

<div class="col-xl-2 col-md-4 col-6">
<div class="card stat-card p-3" style="border-left:5px solid #20c997">
<div class="text-muted small">Pending Fine</div>
<div class="h3 fw-bold mb-0" style="color:#20c997">₹<%= pending %></div>
</div>
</div>

</div>

<!-- CHARTS -->
<div class="row g-3">
<div class="col-md-7">
<div class="card shadow-sm p-4">
<h6 class="fw-bold mb-3">Library Overview</h6>
<canvas id="barChart"></canvas>
</div>
</div>

<div class="col-md-5">
<div class="card shadow-sm p-4">
<h6 class="fw-bold mb-3">Book Status</h6>
<canvas id="donut"></canvas>
</div>
</div>
</div>

</div>
</div>

<script>
// Bar Chart
new Chart(document.getElementById('barChart'), {
type: 'bar',
data: {
labels: ['Total Books','Available','Issued','Overdue','Students'],
datasets: [{
data: [<%= totalBooks %>,<%= available %>,<%= issued %>,<%= overdue %>,<%= students %>],
backgroundColor: ['#2e86c1','#28a745','#fd7e14','#dc3545','#6f42c1']
}]
},
options: {
plugins: { legend: { display: false } },
scales: { y: { beginAtZero: true } }
}
});

// Donut Chart
new Chart(document.getElementById('donut'), {
type: 'doughnut',
data: {
labels: ['Available','Issued','Overdue'],
datasets: [{
data: [<%= available %>,<%= issued %>,<%= overdue %>],
backgroundColor: ['#28a745','#fd7e14','#dc3545']
}]
}
});

// Dark Mode
function toggleDark() {
document.body.classList.toggle('dark');
localStorage.setItem('darkMode',
document.body.classList.contains('dark') ? '1' : '0');
}

if (localStorage.getItem('darkMode') === '1')
document.body.classList.add('dark');
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>