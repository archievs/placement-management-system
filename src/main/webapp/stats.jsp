<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.StudentDAO,model.Student,java.util.List" %>
<%
    if (session.getAttribute("username") == null) response.sendRedirect("login.jsp");
    List<Student> list = new StudentDAO().getAllStudents();
    int total = list.size();
%>
<!DOCTYPE html>
<html>
<head>
    <title>Statistics</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-5">
        <h2>Placement Statistics</h2>
        <div class="row mt-4">
            <div class="col-md-4"><div class="card bg-primary text-white text-center"><div class="card-body"><h1><%= total %></h1><p>Total Students</p></div></div></div>
        </div>
        <a href="dashboard.jsp" class="btn btn-primary mt-4">Back to Dashboard</a>
    </div>
</body>
</html>