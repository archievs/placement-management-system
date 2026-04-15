package dao;

import model.Placement;
import java.sql.*;
import java.util.*;

public class PlacementDAO {

    // ✅ ADD PLACEMENT
    public void addPlacement(Placement p) {
        String sql = "INSERT INTO placements(student_id, company_id, placement_date, package_lpa, status) VALUES(?,?,?,?,?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, p.getStudentId());
            ps.setInt(2, p.getCompanyId());
            ps.setString(3, p.getPlacementDate());
            ps.setDouble(4, p.getPackageLpa());
            ps.setString(5, p.getStatus() != null ? p.getStatus() : "Pending");

            ps.executeUpdate();
            System.out.println("✅ Placement record added successfully");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // ✅ GET ALL PLACEMENTS (THIS WAS MISSING ❗)
    public List<Placement> getAllPlacements() {

        List<Placement> list = new ArrayList<>();

        String sql = "SELECT * FROM placements";  // ⚠️ SAME TABLE NAME

        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {

            while (rs.next()) {
                Placement p = new Placement();

                p.setId(rs.getInt("id"));
                p.setStudentId(rs.getInt("student_id"));
                p.setCompanyId(rs.getInt("company_id"));
                p.setPlacementDate(rs.getString("placement_date"));
                p.setPackageLpa(rs.getDouble("package_lpa"));
                p.setStatus(rs.getString("status"));

                list.add(p);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
}