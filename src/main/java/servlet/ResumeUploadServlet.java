package servlet;

import model.Resume;
import dao.ResumeDAO;
import dao.StudentDAO;
import model.Student;
import javax.servlet.*;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.*;
import java.nio.charset.StandardCharsets;

@WebServlet("/ResumeUploadServlet")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 1, // 1 MB
    maxFileSize = 1024 * 1024 * 10,      // 10 MB
    maxRequestSize = 1024 * 1024 * 100   // 100 MB
)
public class ResumeUploadServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String username = (String) req.getSession().getAttribute("username");
        if (username == null) {
            res.sendRedirect("login.jsp");
            return;
        }

        try {
            StudentDAO studentDAO = new StudentDAO();
            Student s = studentDAO.getStudentByUsername(username);
            int studentId = s.getId();

            Part filePart = req.getPart("resume");
            if (filePart == null || filePart.getSize() == 0) {
                req.getSession().setAttribute("error", "No file uploaded!");
                res.sendRedirect("studentDashboard.jsp");
                return;
            }

            String submittedFileName = filePart.getSubmittedFileName();
            if (!submittedFileName.toLowerCase().endsWith(".txt")) {
                req.getSession().setAttribute("error", "Only .txt files are allowed for resume screening!");
                res.sendRedirect("studentDashboard.jsp");
                return;
            }

            // Extract skills from text file natively
            StringBuilder resumeContent = new StringBuilder();
            try (InputStream fileContent = filePart.getInputStream();
                 BufferedReader reader = new BufferedReader(new InputStreamReader(fileContent, StandardCharsets.UTF_8))) {
                String line;
                while ((line = reader.readLine()) != null) {
                    resumeContent.append(line).append(" ");
                }
            }

            String text = resumeContent.toString();
            // A basic standard keyword extraction. E.g. find common skills
            String[] possibleSkills = {"Java", "Python", "C++", "C", "HTML", "CSS", "JavaScript", "SQL", "Spring", "React", "Angular", "Node", "AWS", "Machine Learning", "Data Structure", "Algorithms", "PHP", "Git"};
            StringBuilder extractedSkills = new StringBuilder();
            
            String textLower = text.toLowerCase();
            for (String skill : possibleSkills) {
                if (textLower.contains(skill.toLowerCase())) {
                    if (extractedSkills.length() > 0) {
                        extractedSkills.append(", ");
                    }
                    extractedSkills.append(skill);
                }
            }

            String finalSkills = extractedSkills.length() > 0 ? extractedSkills.toString() : "General Skills";

            // Update student skills in DB
            studentDAO.updateSkills(studentId, finalSkills);

            String fileName = "resume_student_" + studentId + "_" + System.currentTimeMillis() + ".txt";

            Resume resume = new Resume();
            resume.setStudentId(studentId);
            resume.setFileName(fileName);
            resume.setFilePath("/uploads/" + fileName);

            new ResumeDAO().saveResume(resume);

            req.getSession().setAttribute("success", "Resume (.txt) uploaded & parsed natively! Extracted skills: " + finalSkills);
            res.sendRedirect("studentDashboard.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            req.getSession().setAttribute("error", "Failed to upload and parse resume: " + e.getMessage());
            res.sendRedirect("studentDashboard.jsp");
        }
    }
}