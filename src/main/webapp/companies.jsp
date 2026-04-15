<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.CompanyDAO, model.Company, java.util.List" %>
<%
    if (session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<Company> companies = new CompanyDAO().getAllCompanies();
    boolean isAdmin = "admin".equals(session.getAttribute("userType"));
    boolean isCompany = "company".equals(session.getAttribute("userType"));
    String backLink = isAdmin ? "dashboard.jsp" : (isCompany ? "companyDashboard.jsp" : "studentDashboard.jsp");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Companies | Placement Portal</title>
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
            <h2 class="fw-bold text-dark"><i class="fas fa-building text-warning me-2"></i>Recruiting Companies</h2>
            <div>
                <a href="<%= backLink %>" class="btn btn-outline-secondary fw-bold"><i class="fas fa-arrow-left me-1"></i>Back</a>
            </div>
        </div>

        <div class="card shadow-sm border-0">
            <div class="card-body p-0">
                <div class="table-responsive">
                    <table class="table table-hover mb-0">
                        <thead class="table-warning">
                            <tr>
                                <th>Company Name</th>
                                <th>Location</th>
                                <th>Email</th>
                                <th>Website</th>
                                <th>Description</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% if(companies.isEmpty()) { %>
                                <tr><td colspan="6" class="text-center text-muted py-4">No companies found.</td></tr>
                            <% } else { %>
                                <% for(Company c : companies) { 
                                     if(!isAdmin && "Pending Approval".equals(c.getStatus())) {
                                         continue;
                                     }
                                %>
                                <tr>
                                    <td class="fw-bold"><%= c.getName() %></td>
                                    <td><%= c.getLocation() != null ? c.getLocation() : "-" %></td>
                                    <td><a href="mailto:<%= c.getEmail() %>"><%= c.getEmail() != null ? c.getEmail() : "-" %></a></td>
                                    <td>
                                        <% if(c.getWebsite() != null && !c.getWebsite().isEmpty()) { %>
                                            <a href="<%= c.getWebsite() %>" target="_blank"><%= c.getWebsite() %></a>
                                        <% } else { %> - <% } %>
                                    </td>
                                    <td class="small text-muted"><%= c.getDescription() != null ? c.getDescription() : "-" %></td>
                                    <td>
                                        <% if("Approved".equals(c.getStatus())) { %>
                                            <span class="badge bg-success"><%= c.getStatus() %></span>
                                        <% } else if("Pending Approval".equals(c.getStatus())) { %>
                                            <span class="badge bg-warning text-dark"><%= c.getStatus() %></span>
                                        <% } else { %>
                                            <span class="badge bg-secondary"><%= c.getStatus() %></span>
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