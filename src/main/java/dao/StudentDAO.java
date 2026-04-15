package dao;

import model.Student;
import java.sql.*;
import java.util.*;

public class StudentDAO {

    public int addStudent(Student s) {
        String sql = "INSERT INTO students(prn, name, email, phone, branch, cgpa, skills, status) VALUES(?,?,?,?,?,?,?,?)";
        int generatedId = -1;
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            ps.setString(1, s.getPrn());
            ps.setString(2, s.getName());
            ps.setString(3, s.getEmail());
            ps.setString(4, s.getPhone());
            ps.setString(5, s.getBranch());
            ps.setDouble(6, s.getCgpa());
            ps.setString(7, s.getSkills());
            ps.setString(8, s.getStatus() != null ? s.getStatus() : "Pending Approval");

            ps.executeUpdate();
            try (ResultSet rs = ps.getGeneratedKeys()) {
                if (rs.next()) {
                    generatedId = rs.getInt(1);
                }
            }
            System.out.println("✅ Student added: " + s.getName());
        } catch (Exception e) {
            System.err.println("Database Error in addStudent: " + e.getMessage());
            e.printStackTrace();
            throw new RuntimeException("DB_ERROR: " + e.getMessage());
        }
        return generatedId;
    }

    public List<Student> getAllStudents() {
        return getStudentsByQuery("SELECT * FROM students");
    }

    public List<Student> getPendingStudents() {
        return getStudentsByQuery("SELECT * FROM students WHERE status='Pending Approval' OR status='Pending'");
    }

    private List<Student> getStudentsByQuery(String sql) {
        List<Student> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {

            while (rs.next()) {
                Student s = extractStudent(rs);
                list.add(s);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public Student getStudentById(int id) {
        String sql = "SELECT * FROM students WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return extractStudent(rs);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public Student getStudentByUsername(String username) {
        String sql = "SELECT s.* FROM students s " +
                     "LEFT JOIN students_login sl ON s.id = sl.student_id " +
                     "WHERE s.prn=? OR s.email=? OR sl.username=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, username);
            ps.setString(2, username);
            ps.setString(3, username);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return extractStudent(rs);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public void updateStatus(int id, String status) {
        String sql = "UPDATE students SET status=? WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, id);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void updateSkills(int id, String skills) {
        String sql = "UPDATE students SET skills=? WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, skills);
            ps.setInt(2, id);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private Student extractStudent(ResultSet rs) throws SQLException {
        Student s = new Student();
        s.setId(rs.getInt("id"));
        s.setPrn(rs.getString("prn"));
        s.setName(rs.getString("name"));
        s.setEmail(rs.getString("email"));
        s.setPhone(rs.getString("phone"));
        s.setBranch(rs.getString("branch"));
        s.setCgpa(rs.getDouble("cgpa"));
        s.setSkills(rs.getString("skills"));
        s.setStatus(rs.getString("status"));
        return s;
    }
}