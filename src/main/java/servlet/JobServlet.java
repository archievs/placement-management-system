package servlet;

import dao.JobDAO;
import model.Job;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class JobServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        try {
            Job job = new Job();
            job.setCompanyId(Integer.parseInt(req.getParameter("companyId")));
            job.setTitle(req.getParameter("title"));
            job.setDescription(req.getParameter("description"));
            job.setType(req.getParameter("type"));
            job.setLocation(req.getParameter("location"));
            job.setPackageLpa(Double.parseDouble(req.getParameter("packageLpa")));

            new JobDAO().addJob(job);
            res.sendRedirect("companyDashboard.jsp?success=Job posted successfully!");
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Failed to post job!");
            req.getRequestDispatcher("addJob.jsp").forward(req, res);
        }
    }
}