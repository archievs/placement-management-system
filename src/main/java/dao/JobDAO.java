package dao;

import model.Job;
import java.sql.*;
import java.util.*;

public class JobDAO {

    public void addJob(Job job) {
        String sql = "INSERT INTO jobs(company_id, title, description, type, location, package_lpa, requirements) VALUES(?,?,?,?,?,?,?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, job.getCompanyId());
            ps.setString(2, job.getTitle());
            ps.setString(3, job.getDescription());
            ps.setString(4, job.getType());
            ps.setString(5, job.getLocation());
            ps.setDouble(6, job.getPackageLpa());
            ps.setString(7, job.getRequirements());

            ps.executeUpdate();
            System.out.println("✅ Job posted successfully");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public List<Job> getAllJobs() {
        List<Job> list = new ArrayList<>();
        String sql = "SELECT * FROM jobs";
        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {

            while (rs.next()) {
                list.add(extractJob(rs));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Job> getJobsByCompany(int companyId) {
        List<Job> list = new ArrayList<>();
        String sql = "SELECT * FROM jobs WHERE company_id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, companyId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(extractJob(rs));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public Job getJobById(int id) {
        String sql = "SELECT * FROM jobs WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return extractJob(rs);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    private Job extractJob(ResultSet rs) throws SQLException {
        Job j = new Job();
        j.setId(rs.getInt("id"));
        j.setCompanyId(rs.getInt("company_id"));
        j.setTitle(rs.getString("title"));
        j.setDescription(rs.getString("description"));
        j.setType(rs.getString("type"));
        j.setLocation(rs.getString("location"));
        j.setPackageLpa(rs.getDouble("package_lpa"));
        j.setRequirements(rs.getString("requirements"));
        j.setPostedDate(rs.getString("posted_date"));
        return j;
    }
}