<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.StudentDAO, model.Student" %>
<%
    String username = (String) session.getAttribute("username");
    if (username == null || !"student".equals(session.getAttribute("userType"))) {
        response.sendRedirect("login.jsp");
        return;
    }
    String jobId = request.getParameter("id");
    Student student = new StudentDAO().getStudentByUsername(username);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Apply for Job | Placement Portal</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">
</head>
<body class="bg-light" style="font-family: 'Inter', sans-serif;">
    <nav class="navbar navbar-dark bg-success shadow-sm">
        <div class="container">
            <a class="navbar-brand fw-bold" href="studentDashboard.jsp"><i class="fas fa-graduation-cap me-2"></i>Student Portal</a>
            <div>
                <span class="text-light me-3 fw-medium">Welcome, <%= student != null ? student.getName() + " [" + student.getPrn() + "]" : username %></span>
                <a href="logout.jsp" class="btn btn-outline-light btn-sm fw-bold shadow-sm">Logout</a>
            </div>
        </div>
    </nav>

    <div class="container mt-5">
        <div class="mb-4">
            <a href="viewJobs.jsp" class="btn btn-outline-secondary fw-bold text-dark border-0 fw-bold shadow-sm bg-white"><i class="fas fa-arrow-left me-2"></i>Back to Jobs</a>
            <a href="studentDashboard.jsp" class="btn btn-outline-secondary fw-bold text-dark border-0 shadow-sm bg-white ms-2"><i class="fas fa-home me-2"></i>Dashboard</a>
        </div>
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card shadow-lg border-0 rounded-4">
                    <div class="card-header bg-white border-bottom py-4 text-center rounded-top-4">
                        <div class="bg-success text-white rounded-circle d-inline-flex align-items-center justify-content-center mb-2 shadow" style="width: 60px; height: 60px;">
                            <i class="fas fa-paper-plane fa-2x"></i>
                        </div>
                        <h4 class="mb-0 fw-bold text-success">Apply for Job</h4>
                    </div>
                    <div class="card-body p-4 p-md-5">
                        <form action="applyJob" method="post">
                            <input type="hidden" name="jobId" value="<%= jobId %>">
                            
                            <div class="mb-4">
                                <label class="form-label fw-bold text-dark">Why do you want this job?</label>
                                <textarea name="coverLetter" class="form-control" rows="5" placeholder="Write a short cover letter explaining your skills and why you're a good fit..." required></textarea>
                            </div>
                            
                            <div class="d-grid gap-2">
                                <button type="submit" class="btn btn-success py-3 fw-bold shadow-sm w-100">Submit Application <i class="fas fa-check-circle ms-1"></i></button>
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