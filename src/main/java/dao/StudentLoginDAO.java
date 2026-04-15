package dao;

import java.sql.*;

public class StudentLoginDAO {
    public String validate(String username, String password) {
        String sql = "SELECT s.status FROM students_login sl " +
                     "JOIN students s ON sl.student_id = s.id " +
                     "WHERE (s.prn=? OR s.email=? OR sl.username=?) " +
                     "AND sl.password=?";
                     
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            String trimmedUser = username.trim();
            ps.setString(1, trimmedUser);
            ps.setString(2, trimmedUser);
            ps.setString(3, trimmedUser);
            ps.setString(4, password.trim());
            
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getString("status");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }
}