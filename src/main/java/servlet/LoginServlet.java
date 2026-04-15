package servlet;

import dao.UserDAO;
import dao.StudentLoginDAO;
import dao.CompanyLoginDAO;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String username = req.getParameter("username");
        String password = req.getParameter("password");
        String role = req.getParameter("role");

        if ("admin".equals(role)) {
            boolean valid = new UserDAO().validate(username, password);
            if (valid) {
                HttpSession session = req.getSession();
                session.setAttribute("userType", "admin");
                session.setAttribute("username", username);
                res.sendRedirect("dashboard.jsp");
                return;
            }
        } 
        else if ("student".equals(role)) {
            String status = new StudentLoginDAO().validate(username, password);
            if (status != null) {
                if ("Approved".equalsIgnoreCase(status) || "Placed".equalsIgnoreCase(status)) {
                    HttpSession session = req.getSession();
                    session.setAttribute("userType", "student");
                    session.setAttribute("username", username);
                    res.sendRedirect("studentDashboard.jsp");
                    return;
                } else {
                    req.setAttribute("error", "Your account is currently " + status + ". Please wait for admin approval.");
                    req.getRequestDispatcher("login.jsp").forward(req, res);
                    return;
                }
            }
        } 
        else if ("company".equals(role)) {
            String status = new CompanyLoginDAO().validate(username, password);
            if (status != null) {
                if ("Approved".equalsIgnoreCase(status)) {
                    HttpSession session = req.getSession();
                    session.setAttribute("userType", "company");
                    session.setAttribute("username", username);
                    
                    // fetch company details if needed to stash in session? Wait, we might need companyId soon.
                    // Doing a quick workaround here since CompanyDAO has getCompanyByUsername? No.
                    // The dashboard.jsp currently uses session.getAttribute("username").
                    res.sendRedirect("companyDashboard.jsp");
                    return;
                } else {
                    req.setAttribute("error", "Your company account is currently " + status + ". Please wait for admin approval.");
                    req.getRequestDispatcher("login.jsp").forward(req, res);
                    return;
                }
            }
        }

        req.setAttribute("error", "Invalid username or password!");
        req.getRequestDispatcher("login.jsp").forward(req, res);
    }
}