package servlet;

import dao.CompanyDAO;
import model.Company;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class CompanyServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        Company c = new Company();
        c.setName(req.getParameter("name"));
        c.setLocation(req.getParameter("location"));
        c.setEmail(req.getParameter("email"));
        c.setWebsite(req.getParameter("website"));
        c.setDescription(req.getParameter("description"));

        new CompanyDAO().addCompany(c);
        res.sendRedirect("companies.jsp?success=Company added successfully!");
    }
}