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
    <title>Post New Job | Placement Portal</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">
</head>
<body class="bg-light" style="font-family: 'Inter', sans-serif;">
    <nav class="navbar navbar-dark bg-warning shadow-sm">
        <div class="container">
            <a class="navbar-brand fw-bold text-dark" href="companyDashboard.jsp"><i class="fas fa-building me-2"></i>Company Portal</a>
            <div>
                <span class="text-dark me-3 fw-medium">Welcome, <%= session.getAttribute("username") %></span>
                <a href="logout.jsp" class="btn btn-outline-dark btn-sm fw-bold">Logout</a>
            </div>
        </div>
    </nav>

    <div class="container mt-5">
        <div class="mb-4">
            <a href="companyDashboard.jsp" class="btn btn-outline-secondary fw-bold text-dark border-0 shadow-sm bg-white"><i class="fas fa-arrow-left me-2"></i>Back to Dashboard</a>
        </div>
        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="card shadow-lg border-0 rounded-4">
                    <div class="card-header bg-white border-bottom py-4 text-center rounded-top-4">
                        <div class="bg-primary text-white rounded-circle d-inline-flex align-items-center justify-content-center mb-2 shadow" style="width: 60px; height: 60px;">
                            <i class="fas fa-plus-circle fa-2x"></i>
                        </div>
                        <h4 class="mb-0 fw-bold text-primary">Post New Job / Internship</h4>
                    </div>
                    <div class="card-body p-4 p-md-5">
                        <form action="addJob" method="post">
                            <input type="hidden" name="companyId" value="<%= session.getAttribute("userId") != null ? session.getAttribute("userId") : 1 %>">
                            <div class="mb-3">
                                <label class="form-label fw-bold">Job Title</label>
                                <input type="text" name="title" class="form-control form-control-lg" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label fw-bold">Target Skills / Requirements (Comma separated)</label>
                                <textarea name="requirements" class="form-control" rows="2" placeholder="e.g. Java, Python, Spring Boot" required></textarea>
                            </div>
                            <div class="mb-3">
                                <label class="form-label fw-bold">Detailed Description</label>
                                <textarea name="description" class="form-control" rows="4" required></textarea>
                            </div>
                            <div class="row">
                                <div class="col-md-4 mb-3">
                                    <label class="form-label fw-bold">Type</label>
                                    <select name="type" class="form-select form-select-lg" required>
                                        <option value="Internship">Internship</option>
                                        <option value="FullTime">Full Time</option>
                                    </select>
                                </div>
                                <div class="col-md-4 mb-3">
                                    <label class="form-label fw-bold">Location</label>
                                    <input type="text" name="location" class="form-control form-control-lg">
                                </div>
                                <div class="col-md-4 mb-3">
                                    <label class="form-label fw-bold">Package (LPA)</label>
                                    <input type="number" step="0.01" name="packageLpa" class="form-control form-control-lg" required>
                                </div>
                            </div>
                            <div class="d-grid mt-4">
                                <button type="submit" class="btn btn-primary py-3 fw-bold shadow-sm">Post Opportunity <i class="fas fa-paper-plane ms-1"></i></button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>