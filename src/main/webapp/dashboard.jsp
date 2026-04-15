<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.StudentDAO, dao.CompanyDAO, dao.PlacementDAO, model.Student, model.Company, model.Placement, java.util.*, java.util.stream.Collectors" %>
<%
    if (session.getAttribute("userType") == null || !"admin".equals(session.getAttribute("userType"))) {
        response.sendRedirect("login.jsp");
        return;
    }

    // Aggregation Logic for Charts
    List<Student> allStudents = new StudentDAO().getAllStudents();
    List<Placement> allPlacements = new PlacementDAO().getAllPlacements();
    List<Company> allCompanies = new CompanyDAO().getAllCompanies();

    long totalStudents = allStudents.size();
    long placedStudents = allPlacements.stream().map(Placement::getStudentId).distinct().count();
    long unplacedStudents = totalStudents - placedStudents;

    // Branch Placement Rate
    Map<String, Long> studentsByBranch = allStudents.stream().collect(Collectors.groupingBy(Student::getBranch, Collectors.counting()));
    Map<String, Long> placedByBranch = allPlacements.stream()
        .map(p -> allStudents.stream().filter(s -> s.getId() == p.getStudentId()).findFirst().orElse(null))
        .filter(Objects::nonNull)
        .collect(Collectors.groupingBy(Student::getBranch, Collectors.counting()));

    // Top Companies
    Map<Integer, Long> placementsByCompanyId = allPlacements.stream().collect(Collectors.groupingBy(Placement::getCompanyId, Collectors.counting()));
    Map<String, Long> topCompanies = new HashMap<>();
    for(Map.Entry<Integer, Long> entry : placementsByCompanyId.entrySet()) {
        Company c = allCompanies.stream().filter(comp -> comp.getId() == entry.getKey()).findFirst().orElse(null);
        if(c != null) topCompanies.put(c.getName(), entry.getValue());
    }

    // Package Distribution
    int p0_3 = 0, p3_5 = 0, p5_10 = 0, p10Plus = 0;
    for(Placement p : allPlacements) {
        if(p.getPackageLpa() < 3) p0_3++;
        else if(p.getPackageLpa() < 5) p3_5++;
        else if(p.getPackageLpa() < 10) p5_10++;
        else p10Plus++;
    }

    // Monthly Trends
    Map<String, Long> monthlyTrends = allPlacements.stream()
        .filter(p -> p.getPlacementDate() != null && p.getPlacementDate().length() >= 7)
        .collect(Collectors.groupingBy(p -> p.getPlacementDate().substring(0, 7), Collectors.counting()));
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard | Placement Portal</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        body { font-family: 'Inter', sans-serif; background-color: #f8f9fa; }
        .card { border-radius: 12px; border: none; box-shadow: 0 4px 15px rgba(0,0,0,0.05); transition: transform 0.2s; }
        .card:hover { transform: translateY(-5px); }
        .chart-container { position: relative; height: 300px; width: 100%; }
        .nav-tabs .nav-link { font-weight: 600; color: #6c757d; }
        .nav-tabs .nav-link.active { color: #0d6efd; border-bottom: 3px solid #0d6efd; background: transparent; border-top: none; border-left: none; border-right: none;}
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-primary shadow-sm sticky-top">
        <div class="container">
            <a class="navbar-brand fw-bold" href="dashboard.jsp"><i class="fas fa-graduation-cap me-2"></i>SPMS Admin</a>
            <div class="d-flex align-items-center">
                <span class="text-light me-3 fw-medium">Welcome, <%= session.getAttribute("username") %></span>
                <a href="logout.jsp" class="btn btn-light btn-sm fw-bold shadow-sm">Logout</a>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <% if (session.getAttribute("success") != null) { %>
            <div class="alert alert-success alert-dismissible fade show shadow-sm" role="alert">
                <i class="fas fa-check-circle me-2"></i><%= session.getAttribute("success") %>
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
            <% session.removeAttribute("success"); %>
        <% } %>
        <% if (session.getAttribute("error") != null) { %>
            <div class="alert alert-danger alert-dismissible fade show shadow-sm" role="alert">
                <i class="fas fa-exclamation-circle me-2"></i><%= session.getAttribute("error") %>
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
            <% session.removeAttribute("error"); %>
        <% } %>

        <ul class="nav nav-tabs mb-4 px-3 border-bottom" id="adminTabs" role="tablist">
            <li class="nav-item" role="presentation">
                <button class="nav-link active" id="insights-tab" data-bs-toggle="tab" data-bs-target="#insights" type="button" role="tab">Overall Placement Insights</button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link" id="requests-tab" data-bs-toggle="tab" data-bs-target="#requests" type="button" role="tab">Approval Requests</button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link" id="manage-tab" data-bs-toggle="tab" data-bs-target="#manage" type="button" role="tab">Manage Portal</button>
            </li>
        </ul>

        <div class="tab-content" id="adminTabsContent">
            <!-- INSIGHTS TAB -->
            <div class="tab-pane fade show active" id="insights" role="tabpanel">
                <div class="row g-4 mb-4">
                    <div class="col-lg-4 col-md-6">
                        <div class="card h-100 p-3">
                            <h6 class="text-muted fw-bold mb-3 text-center">Total Students vs Placed</h6>
                            <div class="chart-container"><canvas id="pieChart"></canvas></div>
                        </div>
                    </div>
                    <div class="col-lg-8 col-md-6">
                        <div class="card h-100 p-3">
                            <h6 class="text-muted fw-bold mb-3 text-center">Placement Rate by Branch</h6>
                            <div class="chart-container"><canvas id="barChart"></canvas></div>
                        </div>
                    </div>
                </div>
                <div class="row g-4 mb-5">
                    <div class="col-lg-4 col-md-6">
                        <div class="card h-100 p-3">
                            <h6 class="text-muted fw-bold mb-3 text-center">Package Distribution (LPA)</h6>
                            <div class="chart-container"><canvas id="doughnutChart"></canvas></div>
                        </div>
                    </div>
                    <div class="col-lg-8 col-md-6">
                        <div class="card h-100 p-3">
                            <h6 class="text-muted fw-bold mb-3 text-center">Monthly Placement Trends</h6>
                            <div class="chart-container"><canvas id="lineChart"></canvas></div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- REQUESTS TAB -->
            <div class="tab-pane fade" id="requests" role="tabpanel">
                <div class="row">
                    <!-- Students -->
                    <div class="col-md-6 mb-4">
                        <div class="card shadow-sm border-0">
                            <div class="card-header bg-white border-bottom">
                                <h5 class="mb-0 fw-bold"><i class="fas fa-user-clock text-warning me-2"></i>Pending Student Registrations</h5>
                            </div>
                            <div class="card-body p-0">
                                <div class="table-responsive">
                                    <table class="table table-hover mb-0 align-middle">
                                        <thead class="table-light">
                                            <tr>
                                                <th>Name & PRN</th>
                                                <th>Branch</th>
                                                <th>Action</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                        <%
                                            List<Student> pStudents = new StudentDAO().getPendingStudents();
                                            if(pStudents.isEmpty()) {
                                        %>
                                            <tr><td colspan="3" class="text-center text-muted py-4">No pending student requests.</td></tr>
                                        <%  } else {
                                                for(Student s : pStudents) {
                                        %>
                                            <tr>
                                                <td>
                                                    <div class="fw-bold"><%= s.getName() %></div>
                                                    <div class="small text-muted"><%= s.getPrn() %></div>
                                                </td>
                                                <td><%= s.getBranch() %></td>
                                                <td>
                                                    <form action="adminApprove" method="post" class="d-inline">
                                                        <input type="hidden" name="type" value="student">
                                                        <input type="hidden" name="id" value="<%= s.getId() %>">
                                                        <button type="submit" name="action" value="Approve" class="btn btn-sm btn-success shadow-sm me-1"><i class="fas fa-check"></i></button>
                                                        <button type="submit" name="action" value="Reject" class="btn btn-sm btn-danger shadow-sm"><i class="fas fa-times"></i></button>
                                                    </form>
                                                </td>
                                            </tr>
                                        <%      }
                                            }
                                        %>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Companies -->
                    <div class="col-md-6 mb-4">
                        <div class="card shadow-sm border-0">
                            <div class="card-header bg-white border-bottom">
                                <h5 class="mb-0 fw-bold"><i class="fas fa-building text-warning me-2"></i>Pending Company Registrations</h5>
                            </div>
                            <div class="card-body p-0">
                                <div class="table-responsive">
                                    <table class="table table-hover mb-0 align-middle">
                                        <thead class="table-light">
                                            <tr>
                                                <th>Company Info</th>
                                                <th>Contact</th>
                                                <th>Action</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                        <%
                                            List<Company> pCompanies = new CompanyDAO().getPendingCompanies();
                                            if(pCompanies.isEmpty()) {
                                        %>
                                            <tr><td colspan="3" class="text-center text-muted py-4">No pending company requests.</td></tr>
                                        <%  } else {
                                                for(Company c : pCompanies) {
                                        %>
                                            <tr>
                                                <td>
                                                    <div class="fw-bold"><%= c.getName() %></div>
                                                    <div class="small text-muted"><%= c.getEmail() %></div>
                                                </td>
                                                <td>
                                                    <div class="small"><%= c.getContactPerson() != null ? c.getContactPerson() : "N/A" %></div>
                                                    <div class="small text-muted"><%= c.getContactPhone() != null ? c.getContactPhone() : "N/A" %></div>
                                                </td>
                                                <td>
                                                    <form action="adminApprove" method="post" class="d-inline">
                                                        <input type="hidden" name="type" value="company">
                                                        <input type="hidden" name="id" value="<%= c.getId() %>">
                                                        <button type="submit" name="action" value="Approve" class="btn btn-sm btn-success shadow-sm me-1"><i class="fas fa-check"></i></button>
                                                        <button type="submit" name="action" value="Reject" class="btn btn-sm btn-danger shadow-sm"><i class="fas fa-times"></i></button>
                                                    </form>
                                                </td>
                                            </tr>
                                        <%      }
                                            }
                                        %>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- MANAGE TAB -->
            <div class="tab-pane fade" id="manage" role="tabpanel">
                <div class="row g-4">
                    <div class="col-md-4">
                        <a href="students.jsp" class="text-decoration-none">
                            <div class="card text-center h-100 shadow-sm border-0 d-flex flex-column justify-content-center p-4">
                                <i class="fas fa-users fa-3x text-primary mb-3"></i>
                                <h5 class="fw-bold text-dark">Manage Students</h5>
                                <p class="text-muted small mb-0">View and edit registered students</p>
                            </div>
                        </a>
                    </div>
                    <div class="col-md-4">
                        <a href="companies.jsp" class="text-decoration-none">
                            <div class="card text-center h-100 shadow-sm border-0 d-flex flex-column justify-content-center p-4">
                                <i class="fas fa-building fa-3x text-warning mb-3"></i>
                                <h5 class="fw-bold text-dark">Manage Companies</h5>
                                <p class="text-muted small mb-0">View and edit active companies</p>
                            </div>
                        </a>
                    </div>
                    <div class="col-md-4">
                        <a href="placements.jsp" class="text-decoration-none">
                            <div class="card text-center h-100 shadow-sm border-0 d-flex flex-column justify-content-center p-4">
                                <i class="fas fa-handshake fa-3x text-success mb-3"></i>
                                <h5 class="fw-bold text-dark">Placements & Jobs</h5>
                                <p class="text-muted small mb-0">Track all placement activities</p>
                            </div>
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Chart.js Logic -->
    <script>
        // Pie Chart: Total vs Placed
        new Chart(document.getElementById('pieChart'), {
            type: 'pie',
            data: {
                labels: ['Placed', 'Unplaced'],
                datasets: [{
                    data: [<%= placedStudents %>, <%= unplacedStudents %>],
                    backgroundColor: ['#28a745', '#dc3545'],
                    borderWidth: 0
                }]
            },
            options: { maintainAspectRatio: false, plugins: { legend: { position: 'bottom' } } }
        });

        // Bar Chart: Branch Placement Rate
        <% 
            StringBuilder branchLabels = new StringBuilder("[");
            StringBuilder branchData = new StringBuilder("[");
            for(String b : studentsByBranch.keySet()) {
                long placed = placedByBranch.getOrDefault(b, 0L);
                long total = studentsByBranch.get(b);
                double rate = total == 0 ? 0 : ((double)placed/total)*100;
                branchLabels.append("'").append(b).append("',");
                branchData.append(rate).append(",");
            }
            branchLabels.append("]");
            branchData.append("]");
        %>
        new Chart(document.getElementById('barChart'), {
            type: 'bar',
            data: {
                labels: <%= branchLabels.toString() %>,
                datasets: [{
                    label: 'Placement Rate (%)',
                    data: <%= branchData.toString() %>,
                    backgroundColor: '#0d6efd',
                    borderRadius: 5
                }]
            },
            options: { maintainAspectRatio: false, scales: { y: { beginAtZero: true, max: 100 } } }
        });

        // Doughnut Chart: Package Distribution
        new Chart(document.getElementById('doughnutChart'), {
            type: 'doughnut',
            data: {
                labels: ['< 3 LPA', '3 - 5 LPA', '5 - 10 LPA', '> 10 LPA'],
                datasets: [{
                    data: [<%= p0_3 %>, <%= p3_5 %>, <%= p5_10 %>, <%= p10Plus %>],
                    backgroundColor: ['#6c757d', '#17a2b8', '#ffc107', '#28a745'],
                    borderWidth: 0
                }]
            },
            options: { maintainAspectRatio: false, plugins: { legend: { position: 'bottom' } }, cutout: '70%'}
        });

        // Line Chart: Monthly Trends
        <% 
            StringBuilder monthLabels = new StringBuilder("[");
            StringBuilder monthData = new StringBuilder("[");
            TreeMap<String, Long> sortedMonths = new TreeMap<>(monthlyTrends);
            for(Map.Entry<String, Long> entry : sortedMonths.entrySet()) {
                monthLabels.append("'").append(entry.getKey()).append("',");
                monthData.append(entry.getValue()).append(",");
            }
            monthLabels.append("]");
            monthData.append("]");
        %>
        new Chart(document.getElementById('lineChart'), {
            type: 'line',
            data: {
                labels: <%= monthLabels.toString() %>,
                datasets: [{
                    label: 'Placements Count',
                    data: <%= monthData.toString() %>,
                    borderColor: '#6f42c1',
                    backgroundColor: 'rgba(111, 66, 193, 0.2)',
                    fill: true,
                    tension: 0.4
                }]
            },
            options: { maintainAspectRatio: false, scales: { y: { beginAtZero: true, ticks: { stepSize: 1 } } } }
        });
    </script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>