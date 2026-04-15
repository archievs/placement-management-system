package dao;

import java.sql.*;

public class UserDAO {
    public boolean validate(String username, String password) {
        if (username == null || password == null) return false;

        String sql = "SELECT * FROM users WHERE username = ? AND password = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, username.trim());
            ps.setString(2, password.trim());

            try (ResultSet rs = ps.executeQuery()) {
                boolean success = rs.next();
                System.out.println("Login Attempt → Username: " + username + " | Success: " + success);
                return success;
            }
        } catch (Exception e) {
            System.out.println("Database Error: " + e.getMessage());
            e.printStackTrace();
        }
        return false;
    }
}