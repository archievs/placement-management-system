package dao;

import model.Company;
import java.sql.*;
import java.util.*;

public class CompanyDAO {

    public int addCompany(Company c) {
        String sql = "INSERT INTO companies(name, location, email, website, description, contact_person, contact_phone, status) VALUES(?,?,?,?,?,?,?,?)";
        int generatedId = -1;
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, c.getName());
            ps.setString(2, c.getLocation());
            ps.setString(3, c.getEmail());
            ps.setString(4, c.getWebsite());
            ps.setString(5, c.getDescription());
            ps.setString(6, c.getContactPerson());
            ps.setString(7, c.getContactPhone());
            ps.setString(8, c.getStatus() != null ? c.getStatus() : "Pending");
            ps.executeUpdate();
            
            try (ResultSet rs = ps.getGeneratedKeys()) {
                if (rs.next()) {
                    generatedId = rs.getInt(1);
                }
                System.out.println("✅ Company added: " + c.getName());
            }
        } catch (Exception e) {
            System.err.println("Database Error in addCompany: " + e.getMessage());
            e.printStackTrace();
            throw new RuntimeException("DB_ERROR: " + e.getMessage());
        }
        return generatedId;
    }

    public List<Company> getAllCompanies() {
        return getCompaniesByQuery("SELECT * FROM companies");
    }

    public List<Company> getPendingCompanies() {
        return getCompaniesByQuery("SELECT * FROM companies WHERE status='Pending Approval' OR status='Pending'");
    }

    private List<Company> getCompaniesByQuery(String sql) {
        List<Company> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {

            while (rs.next()) {
                list.add(extractCompany(rs));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public Company getCompanyById(int id) {
        String sql = "SELECT * FROM companies WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return extractCompany(rs);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public void updateStatus(int id, String status) {
        String sql = "UPDATE companies SET status=? WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, id);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private Company extractCompany(ResultSet rs) throws SQLException {
        Company c = new Company();
        c.setId(rs.getInt("id"));
        c.setName(rs.getString("name"));
        c.setLocation(rs.getString("location"));
        c.setEmail(rs.getString("email"));
        c.setWebsite(rs.getString("website"));
        c.setDescription(rs.getString("description"));
        c.setContactPerson(rs.getString("contact_person"));
        c.setContactPhone(rs.getString("contact_phone"));
        c.setStatus(rs.getString("status"));
        return c;
    }
}