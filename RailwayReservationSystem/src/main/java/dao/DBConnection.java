package dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
    
    private static Connection con = null;
    
    public static Connection getConnection() {
        
        try {
            // Load MySQL JDBC Driver
            Class.forName("com.mysql.cj.jdbc.Driver");
            
            // Update these values based on your MySQL setup
            String url = "jdbc:mysql://localhost:3306/railway?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
            String username = "root";
            String password = "root";  
            
            con = DriverManager.getConnection(url, username, password);
            
            if(con != null) {
                System.out.println("Database connected successfully!");
            }
            
        } catch (ClassNotFoundException e) {
            System.err.println("ERROR: MySQL JDBC Driver not found!");
            System.err.println("Solution: Add mysql-connector-java.jar to WEB-INF/lib");
            e.printStackTrace();
        } catch (SQLException e) {
            System.err.println("ERROR: Cannot connect to MySQL!");
            System.err.println("Check: MySQL is running, username/password, database exists");
            e.printStackTrace();
        }
        
        return con;
    }
    
    // Test connection independently
    public static void main(String[] args) {
        Connection test = getConnection();
        if(test != null) {
            System.out.println("SUCCESS: Connection working!");
        } else {
            System.out.println("FAILED: Connection not working!");
        }
    }
}