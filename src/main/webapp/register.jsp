<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Register | Placement Portal</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; font-family: 'Inter', sans-serif;}
        .card { border-radius: 15px; box-shadow: 0 10px 30px rgba(0,0,0,0.3); border: none; backdrop-filter: blur(10px); background: rgba(255, 255, 255, 0.95); }
        .hidden { display: none; }
        .dynamic-input { transition: all 0.3s; }
    </style>
    <script>
        function toggleFields() {
            var role = document.getElementById("roleSelect").value;
            var studentFields = document.getElementById("studentFields");
            var companyFields = document.getElementById("companyFields");
            var adminFields = document.getElementById("adminFields");
            
            studentFields.classList.add("hidden");
            companyFields.classList.add("hidden");
            if(adminFields) adminFields.classList.add("hidden");

            // Disable validation for all hidden inputs and clear disabled state
            var allInputs = document.querySelectorAll('.dynamic-input');
            allInputs.forEach(input => {
                input.required = false;
                input.disabled = true;
            });

            if (role === "admin" && adminFields) {
                adminFields.classList.remove("hidden");
                setRequired("#adminFields .dynamic-input");
            } else if (role === "student") {
                studentFields.classList.remove("hidden");
                setRequired("#studentFields .dynamic-input");
            } else if (role === "company") {
                companyFields.classList.remove("hidden");
                setRequired("#companyFields .dynamic-input");
            }
        }
        function setRequired(selector) {
            var inputs = document.querySelectorAll(selector);
            inputs.forEach(input => {
                input.required = true;
                input.disabled = false;
            });
        }
    </script>
</head>
<body onload="toggleFields()">
    <div class="container py-5">
        <div class="row justify-content-center align-items-center">
            <div class="col-lg-8 col-md-10">
                <div class="card my-4">
                    <div class="card-body p-5">
                        <h3 class="text-center mb-4 fw-bold text-primary">Create New Account</h3>

                        <% if (request.getAttribute("error") != null) { %>
                            <div class="alert alert-danger"><%= request.getAttribute("error") %></div>
                        <% } %>
                        <% if (request.getAttribute("success") != null) { %>
                            <div class="alert alert-success"><%= request.getAttribute("success") %></div>
                        <% } %>

                        <form action="register" method="post">
                            <div class="mb-4">
                                <label class="form-label fw-bold">Register As</label>
                                <select name="role" id="roleSelect" class="form-select border-primary cursor-pointer" onchange="toggleFields()">
                                    <option value="student" selected>Student</option>
                                    <option value="company">Company</option>
                                </select>
                            </div>

                            <!-- Student Fields -->
                            <div id="studentFields" class="fade-in">
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label">Full Name</label>
                                        <input type="text" name="name" class="form-control dynamic-input" required>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label">PRN (10-digit)</label>
                                        <input type="text" name="prn" class="form-control dynamic-input" required>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label">Email</label>
                                        <input type="email" name="email" class="form-control dynamic-input" required>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label">Phone</label>
                                        <input type="text" name="phone" class="form-control dynamic-input" required>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label">Branch</label>
                                        <input type="text" name="branch" class="form-control dynamic-input" required>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label">CGPA</label>
                                        <input type="number" step="0.01" name="cgpa" class="form-control dynamic-input" required>
                                    </div>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">Skills (Comma separated, e.g. Java, Python, SQL)</label>
                                    <textarea name="skills" class="form-control dynamic-input" rows="2" required></textarea>
                                </div>
                            </div>

                            <!-- Company Fields -->
                            <div id="companyFields" class="hidden fade-in">
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label">Company Name</label>
                                        <input type="text" name="name" class="form-control dynamic-input" required disabled>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label">Location</label>
                                        <input type="text" name="location" class="form-control dynamic-input" required disabled>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label">Corporate Email</label>
                                        <input type="email" name="email" class="form-control dynamic-input" required disabled>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label">Website</label>
                                        <input type="url" name="website" class="form-control dynamic-input" required disabled>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label">Contact Person Name</label>
                                        <input type="text" name="contactPerson" class="form-control dynamic-input" required disabled>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label">Contact Phone</label>
                                        <input type="text" name="contactPhone" class="form-control dynamic-input" required disabled>
                                    </div>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">Company Description</label>
                                    <textarea name="description" class="form-control dynamic-input" rows="2" required disabled></textarea>
                                </div>
                            </div>

                            <div class="mb-4">
                                <label class="form-label">Set Password</label>
                                <input type="password" name="password" class="form-control border-primary" required>
                            </div>

                            <button type="submit" class="btn btn-primary w-100 fw-bold py-2 shadow-sm">Create Account</button>
                        </form>

                        <div class="text-center mt-3">
                            <span class="text-muted">Already have an account?</span> <a href="login.jsp" class="text-decoration-none fw-bold text-primary">Login here</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>