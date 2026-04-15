package servlet;

import dao.ApplicationDAO;
import dao.JobDAO;
import dao.StudentDAO;
import model.Application;
import model.Job;
import model.Student;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class ApplyJobServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession();
        String username = (String) session.getAttribute("username");
        if (username == null) {
            res.sendRedirect("login.jsp");
            return;
        }

        try {
            Student s = new StudentDAO().getStudentByUsername(username);
            int jobId = Integer.parseInt(req.getParameter("jobId"));
            
            if (s == null) {
                req.getSession().setAttribute("error", "Student profile not found.");
                res.sendRedirect("viewJobs.jsp");
                return;
            }

            Job j = new JobDAO().getJobById(jobId);
            if (j == null) {
                req.getSession().setAttribute("error", "Job not found.");
                res.sendRedirect("viewJobs.jsp");
                return;
            }

            // Resume Screening Logic against job Requirements
            String studentSkills = s.getSkills() != null ? s.getSkills().toLowerCase() : "";
            String jobReqs = j.getRequirements() != null ? j.getRequirements().toLowerCase() : "";
            
            String[] skillTokens = studentSkills.split("[,\\s]+");
            int matchCount = 0;
            for(String token : skillTokens) {
                if(!token.trim().isEmpty() && jobReqs.contains(token.trim())) {
                    matchCount++;
                }
            }
            
            // If job has no requirements, or if they match at least 1 constraint
            boolean eligible = jobReqs.isEmpty() || matchCount > 0;
            
            if (!eligible) {
                req.getSession().setAttribute("error", "Not Eligible: Your skills (" + studentSkills + ") do not match the job requirements (" + jobReqs + ").");
                res.sendRedirect("viewJobs.jsp");
                return;
            }

            Application app = new Application();
            app.setStudentId(s.getId());
            app.setJobId(jobId);

            new ApplicationDAO().addApplication(app);
            req.getSession().setAttribute("success", "Application submitted successfully!");
            res.sendRedirect("studentDashboard.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            req.getSession().setAttribute("error", "Failed to submit application!");
            res.sendRedirect("viewJobs.jsp");
        }
    }
}