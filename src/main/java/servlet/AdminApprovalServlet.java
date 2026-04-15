package servlet;

import dao.CompanyDAO;
import dao.StudentDAO;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class AdminApprovalServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        
        HttpSession session = req.getSession();
        if(session.getAttribute("userType") == null || !"admin".equals(session.getAttribute("userType"))) {
            res.sendRedirect("login.jsp");
            return;
        }

        String type = req.getParameter("type");
        int id = Integer.parseInt(req.getParameter("id"));
        String action = req.getParameter("action"); // 'Approve' or 'Reject'

        String status = "Approve".equalsIgnoreCase(action) ? "Approved" : "Rejected";

        try {
            if ("student".equals(type)) {
                new StudentDAO().updateStatus(id, status);
            } else if ("company".equals(type)) {
                new CompanyDAO().updateStatus(id, status);
            }
            req.getSession().setAttribute("success", type.substring(0,1).toUpperCase() + type.substring(1) + " " + status.toLowerCase() + " successfully.");
        } catch (Exception e) {
            e.printStackTrace();
            req.getSession().setAttribute("error", "Error updating status.");
        }
        res.sendRedirect("dashboard.jsp");
    }
}
