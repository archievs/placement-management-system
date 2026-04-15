package dao;

import java.sql.*;

public class DBConnection {
    private static final String URL = "jdbc:mysql://localhost:3306/placement_db?useSSL=false&serverTimezone=UTC";
    private static final String USER = "root";
    private static final String PASS = "archita23";   // ← Change only if your MySQL root password is different

    public static Connection getConnection() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            return DriverManager.getConnection(URL, USER, PASS);
        } catch (Exception e) {
            System.out.println("❌ DB Connection Failed: " + e.getMessage());
            e.printStackTrace();
            return null;
        }
    }
}