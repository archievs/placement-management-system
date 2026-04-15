<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("username") == null || !"admin".equals(session.getAttribute("userType"))) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Record Placement | Placement Portal</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">
</head>
<body class="bg-light" style="font-family: 'Inter', sans-serif;">
    <nav class="navbar navbar-dark bg-primary shadow-sm">
        <div class="container">
            <a class="navbar-brand fw-bold" href="dashboard.jsp"><i class="fas fa-graduation-cap me-2"></i>SPMS Admin</a>
            <div>
                <span class="text-light me-3 fw-medium">Welcome, <%= session.getAttribute("username") %></span>
                <a href="logout.jsp" class="btn btn-outline-light btn-sm fw-bold shadow-sm">Logout</a>
            </div>
        </div>
    </nav>

    <div class="container mt-5">
        <div class="mb-4">
            <a href="placements.jsp" class="btn btn-outline-secondary fw-bold text-dark border-0 shadow-sm bg-white"><i class="fas fa-arrow-left me-2"></i>Back to Placements</a>
            <a href="dashboard.jsp" class="btn btn-outline-secondary fw-bold text-dark border-0 shadow-sm bg-white ms-2"><i class="fas fa-home me-2"></i>Dashboard</a>
        </div>
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card shadow-lg border-0 rounded-4">
                    <div class="card-header bg-white border-bottom py-4 text-center rounded-top-4">
                        <div class="bg-info text-white rounded-circle d-inline-flex align-items-center justify-content-center mb-2 shadow" style="width: 60px; height: 60px;">
                            <i class="fas fa-handshake fa-2x"></i>
                        </div>
                        <h4 class="mb-0 fw-bold text-info">Record New Placement</h4>
                    </div>
                    <div class="card-body p-4 p-md-5">
                        <form action="addPlacement" method="post">
                            <div class="mb-3">
                                <label class="form-label fw-bold">Student ID</label>
                                <input type="number" name="studentId" class="form-control form-control-lg" placeholder="Enter DB Student ID" required>
                                <small class="text-muted">Use the internal ID from the Students table</small>
                            </div>
                            <div class="mb-3">
                                <label class="form-label fw-bold">Company ID</label>
                                <input type="number" name="companyId" class="form-control form-control-lg" placeholder="Enter DB Company ID" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label fw-bold">Placement Date</label>
                                <input type="date" name="placementDate" class="form-control form-control-lg" required>
                            </div>
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label class="form-label fw-bold">Package (LPA)</label>
                                    <input type="number" step="0.01" name="packageLpa" class="form-control form-control-lg" placeholder="e.g. 5.5" required>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <label class="form-label fw-bold">Status</label>
                                    <select name="status" class="form-select form-select-lg">
                                        <option value="Selected">Selected</option>
                                        <option value="Pending">Pending</option>
                                        <option value="Rejected">Rejected</option>
                                    </select>
                                </div>
                            </div>
                            <div class="d-grid mt-4">
                                <button type="submit" class="btn btn-info py-3 fw-bold text-white shadow-sm">Save Placement Record <i class="fas fa-save ms-1"></i></button>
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