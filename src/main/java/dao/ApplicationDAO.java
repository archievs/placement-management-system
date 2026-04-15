package dao;

import model.Application;
import java.sql.*;
import java.util.*;

public class ApplicationDAO {

    public void addApplication(Application app) {
        String sql = "INSERT INTO applications(student_id, job_id) VALUES(?,?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, app.getStudentId());
            ps.setInt(2, app.getJobId());
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public List<Application> getApplicationsByStudent(int studentId) {
        List<Application> list = new ArrayList<>();
        String sql = "SELECT * FROM applications WHERE student_id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, studentId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Application a = new Application();
                    a.setId(rs.getInt("id"));
                    a.setStudentId(rs.getInt("student_id"));
                    a.setJobId(rs.getInt("job_id"));
                    a.setAppliedDate(rs.getString("applied_date"));
                    a.setStatus(rs.getString("status"));
                    list.add(a);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}