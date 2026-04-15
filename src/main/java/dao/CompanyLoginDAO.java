package dao;

import java.sql.*;

public class CompanyLoginDAO {
    public String validate(String username, String password) {
        String sql = "SELECT c.status FROM companies_login cl " +
                     "JOIN companies c ON cl.company_id = c.id " +
                     "WHERE cl.username=? AND cl.password=?";
                     
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, username.trim());
            ps.setString(2, password.trim());
            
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