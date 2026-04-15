package dao;

import model.Resume;
import java.sql.*;

public class ResumeDAO {

    public void saveResume(Resume resume) {
        String sql = "INSERT INTO resumes (student_id, file_name, file_path) VALUES (?, ?, ?)";
        
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, resume.getStudentId());
            ps.setString(2, resume.getFileName());
            ps.setString(3, resume.getFilePath());

            ps.executeUpdate();
            System.out.println("✅ Resume saved successfully for student ID: " + resume.getStudentId());

        } catch (Exception e) {
            System.out.println("❌ Error saving resume: " + e.getMessage());
            e.printStackTrace();
        }
    }
}