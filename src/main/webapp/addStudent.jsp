<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("username") == null) response.sendRedirect("login.jsp");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Add Student</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-5">
        <div class="card shadow">
            <div class="card-header bg-primary text-white"><h4>Add New Student</h4></div>
            <div class="card-body">
                <form action="addStudent" method="post">
                    <div class="mb-3"><label>Name</label><input type="text" name="name" class="form-control" required></div>
                    <div class="mb-3"><label>Email</label><input type="email" name="email" class="form-control" required></div>
                    <div class="mb-3"><label>Phone</label><input type="text" name="phone" class="form-control" required></div>
                    <div class="mb-3"><label>Branch</label><input type="text" name="branch" class="form-control" required></div>
                    <div class="mb-3"><label>CGPA</label><input type="number" step="0.01" name="cgpa" class="form-control" required></div>
                    <div class="mb-3"><label>Skills</label><input type="text" name="skills" class="form-control" placeholder="Java, Python, DSA"></div>
                    <button type="submit" class="btn btn-primary">Add Student</button>
                    <a href="students.jsp" class="btn btn-secondary">Cancel</a>
                </form>
            </div>
        </div>
    </div>
</body>
</html>