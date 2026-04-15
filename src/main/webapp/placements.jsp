<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.PlacementDAO, dao.StudentDAO, dao.CompanyDAO, model.Placement, model.Student, model.Company, java.util.List" %>
<%
    if (session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<Placement> placements = new PlacementDAO().getAllPlacements();
    boolean isAdmin = "admin".equals(session.getAttribute("userType"));
    boolean isCompany = "company".equals(session.getAttribute("userType"));
    String backLink = isAdmin ? "dashboard.jsp" : (isCompany ? "companyDashboard.jsp" : "studentDashboard.jsp");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Placements | Placement Portal</title>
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
            <h2 class="fw-bold text-dark"><i class="fas fa-handshake text-info me-2"></i>Placement Records</h2>
            <div>
                <% if(isAdmin) { %>
                    <a href="addPlacement.jsp" class="btn btn-success fw-bold me-2"><i class="fas fa-plus me-1"></i>Record New Placement</a>
                <% } %>
                <a href="<%= backLink %>" class="btn btn-outline-secondary fw-bold"><i class="fas fa-arrow-left me-1"></i>Back</a>
            </div>
        </div>

        <div class="card shadow-sm border-0">
            <div class="card-body p-0">
                <div class="table-responsive">
                    <table class="table table-hover mb-0">
                        <thead class="table-info">
                            <tr>
                                <th>Placement ID</th>
                                <th>Student</th>
                                <th>Company</th>
                                <th>Date</th>
                                <th>Package (LPA)</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% if (placements.isEmpty()) { %>
                            <tr><td colspan="6" class="text-center text-muted py-4">No placement records found.</td></tr>
                            <% } else { %>
                                <% 
                                    StudentDAO sDao = new StudentDAO();
                                    CompanyDAO cDao = new CompanyDAO();
                                    for(Placement p : placements) { 
                                        Student st = sDao.getStudentById(p.getStudentId());
                                        Company co = cDao.getCompanyById(p.getCompanyId());
                                %>
                                <tr>
                                    <td class="fw-bold">#<%= p.getId() %></td>
                                    <td><%= st != null ? st.getName() + " [" + st.getPrn() + "]" : "ID: " + p.getStudentId() %></td>
                                    <td><%= co != null ? co.getName() : "ID: " + p.getCompanyId() %></td>
                                    <td><%= p.getPlacementDate() %></td>
                                    <td class="fw-semibold text-success"><%= p.getPackageLpa() %></td>
                                    <td>
                                        <span class="badge bg-<%= "Selected".equals(p.getStatus()) ? "success" : "warning text-dark" %>">
                                            <%= p.getStatus() %>
                                        </span>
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