<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.ApplicationDAO, dao.StudentDAO, model.Student, model.Application, java.util.List" %>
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
    List<Application> applications = new ApplicationDAO().getApplicationsByStudent(s.getId());
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Applications | Placement Portal</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <nav class="navbar navbar-dark bg-success shadow-sm">
        <div class="container">
            <a class="navbar-brand fw-bold" href="studentDashboard.jsp">Student Portal</a>
            <div>
                <span class="text-light me-3">Welcome, <%= s.getName() %> [<%= s.getPrn() %>]</span>
                <a href="logout.jsp" class="btn btn-outline-light btn-sm fw-bold">Logout</a>
            </div>
        </div>
    </nav>

    <div class="container mt-5">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 class="fw-bold text-dark"><i class="fas fa-list-check text-success me-2"></i>My Job Applications</h2>
            <a href="studentDashboard.jsp" class="btn btn-outline-secondary fw-bold"><i class="fas fa-arrow-left me-2"></i>Back to Dashboard</a>
        </div>

        <div class="card shadow-sm border-0">
            <div class="card-body p-0">
                <div class="table-responsive">
                    <table class="table table-hover mb-0">
                        <thead class="table-success">
                            <tr>
                                <th>Job ID</th>
                                <th>Applied Date</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% if(applications.isEmpty()) { %>
                                <tr><td colspan="3" class="text-center text-muted py-4">You haven't applied for any jobs yet.</td></tr>
                            <% } else { %>
                                <% for(Application a : applications) { %>
                                <tr>
                                    <td class="fw-bold">#<%= a.getJobId() %></td>
                                    <td><%= a.getAppliedDate() %></td>
                                    <td>
                                        <% if("Selected".equals(a.getStatus())) { %>
                                            <span class="badge bg-success"><i class="fas fa-check-circle me-1"></i><%= a.getStatus() %></span>
                                        <% } else if("Rejected".equals(a.getStatus())) { %>
                                            <span class="badge bg-danger"><i class="fas fa-times-circle me-1"></i><%= a.getStatus() %></span>
                                        <% } else { %>
                                            <span class="badge bg-primary"><i class="fas fa-clock me-1"></i><%= a.getStatus() != null ? a.getStatus() : "Pending" %></span>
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