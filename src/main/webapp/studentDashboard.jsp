<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.StudentDAO, model.Student" %>
<%
    String username = (String) session.getAttribute("username");
    if (username == null || !"student".equals(session.getAttribute("userType"))) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    Student s = new StudentDAO().getStudentByUsername(username);
    if(s == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Student Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">
    <style>
        .card { transition: all 0.3s; }
        .card:hover { transform: translateY(-5px); box-shadow: 0 10px 25px rgba(0,0,0,0.15); }
    </style>
</head>
<body class="bg-light">
    <nav class="navbar navbar-dark bg-success shadow-sm">
        <div class="container">
            <a class="navbar-brand fw-bold" href="studentDashboard.jsp">Student Portal <span class="badge bg-light text-success ms-2">Student</span></a>
            <div>
                <span class="text-light me-3 fw-semibold"><%= s.getName() %> [<%= s.getPrn() %>]</span>
                <a href="logout.jsp" class="btn btn-outline-light btn-sm fw-bold">Logout</a>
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

        <h2 class="mb-4">Welcome back, <%= s.getName().split(" ")[0] %>!</h2>
        
        <div class="row g-4 mb-5">

            <!-- Upload Resume -->
            <div class="col-md-4">
                <div class="card text-center h-100 shadow-sm border-0">
                    <div class="card-body">
                        <i class="fas fa-file-upload fa-3x text-primary mb-3"></i>
                        <h5 class="fw-bold">Upload Resume</h5>
                        <p class="text-muted small">Upload your latest PDF resume</p>
                        <form action="uploadResume" method="post" enctype="multipart/form-data">
                            <input type="file" name="resume" class="form-control mb-3" accept=".pdf" required>
                            <button type="submit" class="btn btn-primary w-100 fw-bold">Upload Resume</button>
                        </form>
                    </div>
                </div>
            </div>

            <!-- Browse Jobs -->
            <div class="col-md-4">
                <div class="card text-center h-100 shadow-sm border-0">
                    <div class="card-body">
                        <i class="fas fa-briefcase fa-3x text-success mb-3"></i>
                        <h5 class="fw-bold">Browse Jobs & Internships</h5>
                        <p class="text-muted small">Find matching opportunities</p>
                        <a href="viewJobs.jsp" class="btn btn-success w-100 fw-bold mt-2">View Available Jobs</a>
                    </div>
                </div>
            </div>

            <!-- My Applications -->
            <div class="col-md-4">
                <div class="card text-center h-100 shadow-sm border-0">
                    <div class="card-body">
                        <i class="fas fa-list-check fa-3x text-info mb-3"></i>
                        <h5 class="fw-bold">My Applications</h5>
                        <p class="text-muted small">Track your application status</p>
                        <a href="myApplications.jsp" class="btn btn-info w-100 text-white fw-bold mt-2">View My Applications</a>
                    </div>
                </div>
            </div>

        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>