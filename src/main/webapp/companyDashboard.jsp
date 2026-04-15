<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("username") == null || !"company".equals(session.getAttribute("userType"))) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Company Dashboard | Placement Portal</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">
    <style>
        .card { transition: all 0.3s; }
        .card:hover { transform: translateY(-5px); box-shadow: 0 10px 25px rgba(0,0,0,0.15); }
    </style>
</head>
<body class="bg-light">
    <nav class="navbar navbar-dark bg-warning shadow-sm">
        <div class="container">
            <a class="navbar-brand fw-bold text-dark" href="companyDashboard.jsp">Company Portal <span class="badge bg-light text-warning ms-2 border">Company</span></a>
            <div>
                <span class="text-dark me-3 fw-semibold">Welcome, <%= session.getAttribute("username") %></span>
                <a href="logout.jsp" class="btn btn-outline-dark btn-sm fw-bold">Logout</a>
            </div>
        </div>
    </nav>

    <div class="container mt-5">
        <% if (session.getAttribute("success") != null) { %>
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <%= session.getAttribute("success") %>
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
            <% session.removeAttribute("success"); %>
        <% } %>
        <% if (session.getAttribute("error") != null) { %>
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <%= session.getAttribute("error") %>
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
            <% session.removeAttribute("error"); %>
        <% } %>

        <h2 class="mb-4">Dashboard Overview</h2>
        
        <div class="row g-4 mb-5">
            <!-- Post New Job -->
            <div class="col-md-4">
                <div class="card text-center h-100 shadow-sm border-0">
                    <div class="card-body">
                        <i class="fas fa-plus-circle fa-3x text-primary mb-3"></i>
                        <h5 class="fw-bold">Post New Job</h5>
                        <p class="text-muted small">Post internship or full-time opportunities</p>
                        <a href="addJob.jsp" class="btn btn-primary w-100 fw-bold mt-2">Post Job</a>
                    </div>
                </div>
            </div>

            <!-- View Applications -->
            <div class="col-md-4">
                <div class="card text-center h-100 shadow-sm border-0">
                    <div class="card-body">
                        <i class="fas fa-users-cog fa-3x text-success mb-3"></i>
                        <h5 class="fw-bold">View Applications</h5>
                        <p class="text-muted small">Manage candidates who applied for your jobs</p>
                        <a href="#" class="btn btn-success w-100 fw-bold mt-2">View Applications</a>
                    </div>
                </div>
            </div>

            <!-- Browse Students -->
            <div class="col-md-4">
                <div class="card text-center h-100 shadow-sm border-0">
                    <div class="card-body">
                        <i class="fas fa-search fa-3x text-info mb-3"></i>
                        <h5 class="fw-bold">Browse Students</h5>
                        <p class="text-muted small">Search student profiles & skills</p>
                        <a href="students.jsp" class="btn btn-info text-white w-100 fw-bold mt-2">Browse Students</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>