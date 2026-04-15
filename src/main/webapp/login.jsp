<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login | Placement Portal</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; }
        .login-card { border-radius: 15px; box-shadow: 0 10px 30px rgba(0,0,0,0.3); }
    </style>
</head>
<body>
    <div class="container py-5">
        <div class="row justify-content-center align-items-center min-vh-100">
            <div class="col-md-5">
                <div class="card login-card">
                    <div class="card-body p-5">
                        <h2 class="text-center mb-2 text-primary fw-bold">Placement Portal</h2>
                        <h4 class="text-center mb-4 text-muted">Login</h4>

                        <% if (request.getAttribute("error") != null) { %>
                            <div class="alert alert-danger text-center">
                                <%= request.getAttribute("error") %>
                            </div>
                        <% } %>
                        <% if (request.getAttribute("success") != null) { %>
                            <div class="alert alert-success text-center">
                                <%= request.getAttribute("success") %>
                            </div>
                        <% } %>
                        <% if (session.getAttribute("success") != null) { %>
                            <div class="alert alert-success text-center">
                                <%= session.getAttribute("success") %>
                                <% session.removeAttribute("success"); %>
                            </div>
                        <% } %>

                        <form action="login" method="post">
                            <div class="mb-3">
                                <label class="form-label">Identifier</label>
                                <input type="text" name="username" class="form-control" required placeholder="PRN / Email / Username">
                                <small class="text-muted d-block mt-1">Students: use PRN or Email. Companies: use Email.</small>
                            </div>
                            <div class="mb-4">
                                <label class="form-label">Password</label>
                                <input type="password" name="password" class="form-control" required placeholder="Enter password">
                            </div>
                            <div class="mb-4">
                                <label class="form-label">Login As</label>
                                <select name="role" class="form-select border-primary" required>
                                    <option value="student" selected>Student</option>
                                    <option value="company">Company</option>
                                    <option value="admin">Admin</option>
                                </select>
                            </div>
                            <button type="submit" class="btn btn-primary w-100 py-2 fw-bold">Login</button>
                        </form>

                        <div class="text-center mt-4">
                            <span class="text-muted">Don't have an account?</span> <a href="register.jsp" class="text-primary text-decoration-none fw-bold">Sign Up</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>