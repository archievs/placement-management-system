<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.JobDAO, dao.StudentDAO, model.Job, model.Student, java.util.List" %>
<%
    String username = (String) session.getAttribute("username");
    if (username == null || !"student".equals(session.getAttribute("userType"))) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<Job> jobs = new JobDAO().getAllJobs();
    Student student = new StudentDAO().getStudentByUsername(username);
    String studentSkills = (student != null && student.getSkills() != null) ? student.getSkills().toLowerCase() : "";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Available Jobs | Placement Portal</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">
</head>
<body class="bg-light" style="font-family: 'Inter', sans-serif;">
    <nav class="navbar navbar-dark bg-success shadow-sm">
        <div class="container">
            <a class="navbar-brand fw-bold" href="studentDashboard.jsp"><i class="fas fa-graduation-cap me-2"></i>Student Portal</a>
            <div>
                <span class="text-light me-3 fw-medium">Welcome, <%= student != null ? student.getName() + " [" + student.getPrn() + "]" : username %></span>
                <a href="logout.jsp" class="btn btn-outline-light btn-sm fw-bold">Logout</a>
            </div>
        </div>
    </nav>

    <div class="container mt-5">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 class="fw-bold text-dark"><i class="fas fa-briefcase text-success me-2"></i>Available Jobs & Internships</h2>
            <a href="studentDashboard.jsp" class="btn btn-outline-secondary fw-bold shadow-sm"><i class="fas fa-arrow-left me-2"></i>Back to Dashboard</a>
        </div>

        <% if (session.getAttribute("success") != null) { %>
            <div class="alert alert-success alert-dismissible fade show shadow-sm" role="alert">
                <i class="fas fa-check-circle me-2"></i><%= session.getAttribute("success") %>
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
            <% session.removeAttribute("success"); %>
        <% } %>
        <% if (session.getAttribute("error") != null) { %>
            <div class="alert alert-danger alert-dismissible fade show shadow-sm" role="alert">
                <i class="fas fa-exclamation-triangle me-2"></i><%= session.getAttribute("error") %>
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
            <% session.removeAttribute("error"); %>
        <% } %>

        <div class="card shadow-sm border-0 border-top border-success border-3">
            <div class="card-body p-0">
                <div class="table-responsive">
                    <table class="table table-hover mb-0 align-middle">
                        <thead class="table-light">
                            <tr>
                                <th>Job Title</th>
                                <th>Type</th>
                                <th>Package (LPA)</th>
                                <th>Requirements / Skills</th>
                                <th class="text-center">Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% if(jobs.isEmpty()) { %>
                                <tr><td colspan="5" class="text-center text-muted py-5">No jobs available right now. Let's wait for recruiters!</td></tr>
                            <% } else { %>
                                <% for(Job j : jobs) { 
                                    String requirements = j.getRequirements() != null ? j.getRequirements().toLowerCase() : "";
                                    String[] skillTokens = studentSkills.split("[,\\s]+");
                                    int matchCount = 0;
                                    for(String token : skillTokens) {
                                        if(!token.trim().isEmpty() && requirements.contains(token.trim())) {
                                            matchCount++;
                                        }
                                    }
                                    boolean eligible = requirements.isEmpty() || matchCount > 0;
                                %>
                                <tr>
                                    <td>
                                        <div class="fw-bold fs-5 text-dark"><%= j.getTitle() %></div>
                                        <div class="small text-muted"><i class="fas fa-map-marker-alt me-1"></i><%= j.getLocation() %></div>
                                    </td>
                                    <td><span class="badge bg-info text-dark shadow-sm"><%= j.getType() %></span></td>
                                    <td class="fw-bold text-success fs-5"><%= j.getPackageLpa() %></td>
                                    <td class="small text-muted" style="max-width: 300px;"><%= j.getRequirements() != null ? j.getRequirements() : j.getDescription() %></td>
                                    <td class="text-center">
                                        <% if (eligible) { %>
                                            <a href="applyJob.jsp?id=<%= j.getId() %>" class="btn btn-sm btn-success fw-bold px-3 shadow-sm">Apply Now <i class="fas fa-check-circle ms-1"></i></a>
                                        <% } else { %>
                                            <button class="btn btn-sm btn-secondary fw-bold px-3" disabled title="Skills do not match: <%= requirements %>">Not Eligible</button>
                                        <% } %>
                                    </td>
                                </tr>
                                <% } %>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>