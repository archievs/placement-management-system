package servlet;

import dao.DBConnection;
import dao.StudentDAO;
import dao.CompanyDAO;
import model.Student;
import model.Company;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String role = req.getParameter("role");
        String password = req.getParameter("password");

        if (password == null || role == null || password.trim().isEmpty()) {
            req.setAttribute("error", "Password and Role are required!");
            req.getRequestDispatcher("register.jsp").forward(req, res);
            return;
        }

        try (Connection con = DBConnection.getConnection()) {
            if (con == null)
                throw new SQLException("Database connection failed");

            if ("admin".equals(role)) {
                String username = req.getParameter("username");
                String sql = "INSERT INTO users (username, password) VALUES (?, ?)";
                try (PreparedStatement ps = con.prepareStatement(sql)) {
                    ps.setString(1, username.trim());
                    ps.setString(2, password.trim());
                    ps.executeUpdate();
                }
                req.setAttribute("success", "Admin account created successfully! Please login.");
                req.getRequestDispatcher("login.jsp").forward(req, res);
                return;
            } else if ("student".equals(role)) {
                Student s = new Student();
                s.setPrn(req.getParameter("prn"));
                s.setName(req.getParameter("name"));
                s.setEmail(req.getParameter("email"));
                s.setPhone(req.getParameter("phone"));
                s.setBranch(req.getParameter("branch"));
                s.setCgpa(Double.parseDouble(req.getParameter("cgpa")));
                s.setSkills(req.getParameter("skills"));
                s.setStatus("Pending");

                int studentId = new StudentDAO().addStudent(s);
                if (studentId > 0) {
                    String sql = "INSERT INTO students_login (username, password, student_id) VALUES (?, ?, ?)";
                    try (PreparedStatement ps2 = con.prepareStatement(sql)) {
                        ps2.setString(1, s.getPrn());
                        ps2.setString(2, req.getParameter("password"));
                        ps2.setInt(3, studentId);
                        ps2.executeUpdate();
                    }
                    req.setAttribute("success", "Student registered successfully! Pending Admin Approval.");
                    req.getRequestDispatcher("login.jsp").forward(req, res);
                    return;
                } else {
                    req.setAttribute("error", "Registration failed! Ensure database schema is updated.");
                    req.getRequestDispatcher("register.jsp").forward(req, res);
                    return;
                }
            } else if ("company".equals(role)) {
                Company c = new Company();
                c.setName(req.getParameter("name"));
                c.setEmail(req.getParameter("email"));
                c.setLocation(req.getParameter("location"));
                c.setWebsite(req.getParameter("website"));
                c.setDescription(req.getParameter("description"));
                c.setContactPerson(req.getParameter("contactPerson"));
                c.setContactPhone(req.getParameter("contactPhone"));
                c.setStatus("Pending");

                int companyId = new CompanyDAO().addCompany(c);
                if (companyId > 0) {
                    String sql = "INSERT INTO companies_login (username, password, company_id) VALUES (?, ?, ?)";
                    try (PreparedStatement ps2 = con.prepareStatement(sql)) {
                        ps2.setString(1, c.getEmail()); // Using email as username for company
                        ps2.setString(2, req.getParameter("password"));
                        ps2.setInt(3, companyId);
                        ps2.executeUpdate();
                    }
                    req.setAttribute("success", "Company registered successfully! Pending Admin Approval.");
                    req.getRequestDispatcher("login.jsp").forward(req, res);
                    return;
                } else {
                    req.setAttribute("error", "Registration failed! Ensure database schema is updated.");
                    req.getRequestDispatcher("register.jsp").forward(req, res);
                    return;
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Registration failed! Error: " + e.getMessage());
            req.getRequestDispatcher("register.jsp").forward(req, res);
        }
    }
}