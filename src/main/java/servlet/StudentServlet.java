package servlet;

import dao.StudentDAO;
import model.Student;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class StudentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        Student s = new Student();
        s.setName(req.getParameter("name"));
        s.setEmail(req.getParameter("email"));
        s.setPhone(req.getParameter("phone"));
        s.setBranch(req.getParameter("branch"));
        s.setCgpa(Double.parseDouble(req.getParameter("cgpa")));
        s.setSkills(req.getParameter("skills"));
        s.setStatus("Unplaced");

        new StudentDAO().addStudent(s);
        res.sendRedirect("students.jsp?success=Student added successfully!");
    }
}