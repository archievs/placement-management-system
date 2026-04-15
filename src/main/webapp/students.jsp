<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.StudentDAO,model.Student,java.util.List" %>
<%
    if (session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<Student> students = new StudentDAO().getAllStudents();
    boolean isAdmin = "admin".equals(session.getAttribute("userType"));
    boolean isCompany = "company".equals(session.getAttribute("userType"));
    String backLink = isAdmin ? "dashboard.jsp" : (isCompany ? "companyDashboard.jsp" : "studentDashboard.jsp");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>All Students | Placement Portal</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <nav class="navbar navbar-dark bg-primary shadow-sm">
        <div class="container">
            <a class="navbar-brand fw-bold" href="<%= backLink %>">Placement Portal</a>
            <div>
                <span class="text-light me-3">Welcome, <%= session.getAttribute("username") %></span>
                <a href="logout.jsp" class="btn btn-outline-light btn-sm fw-bold">Logout</a>
            </div>
        </div>
    </nav>
    <div class="container mt-5">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 class="fw-bold text-dark"><i class="fas fa-user-graduate text-primary me-2"></i>Students Directory</h2>
            <div>
                <a href="<%= backLink %>" class="btn btn-outline-secondary fw-bold"><i class="fas fa-arrow-left me-1"></i>Back</a>
            </div>
        </div>

        <% if (request.getParameter("success") != null) { %>
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <%= request.getParameter("success") %>
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        <% } %>

        <div class="card shadow-sm border-0">
            <div class="card-body p-0">
                <div class="table-responsive">
                    <table class="table table-hover mb-0">
                        <thead class="table-primary">
                            <tr>
                                <th>Name & PRN</th>
                                <th>Email</th>
                                <th>Branch</th>
                                <th>CGPA</th>
                                <th>Skills</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% if(students.isEmpty()) { %>
                                <tr><td colspan="6" class="text-center py-4 text-muted">No students found.</td></tr>
                            <% } else { %>
                                <% for(Student s : students) { 
                                     // Hide pending students from company
                                     if(isCompany && "Pending Approval".equals(s.getStatus())) {
                                         continue;
                                     }
                                %>
                                <tr>
                                    <td>
                                        <div class="fw-bold"><%= s.getName() %></div>
                                        <div class="text-muted small">[<%= s.getPrn() != null ? s.getPrn() : "N/A" %>]</div>
                                    </td>
                                    <td><%= s.getEmail() != null ? s.getEmail() : "-" %></td>
                                    <td><%= s.getBranch() %></td>
                                    <td class="fw-semibold"><%= s.getCgpa() %></td>
                                    <td class="small text-muted"><%= s.getSkills() != null ? s.getSkills() : "None" %></td>
                                    <td>
                                        <% if("Approved".equals(s.getStatus()) || "Placed".equals(s.getStatus())) { %>
                                            <span class="badge bg-success"><%= s.getStatus() %></span>
                                        <% } else if("Pending Approval".equals(s.getStatus())) { %>
                                            <span class="badge bg-warning text-dark"><%= s.getStatus() %></span>
                                        <% } else { %>
                                            <span class="badge bg-secondary"><%= s.getStatus() %></span>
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