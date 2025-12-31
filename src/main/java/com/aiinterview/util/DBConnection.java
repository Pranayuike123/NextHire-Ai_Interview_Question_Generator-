package com.aiinterview.util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {
    
    public static Connection getConnection() {
        Connection conn = null;
        try {
            // Load MySQL Driver
            Class.forName("com.mysql.cj.jdbc.Driver");
            
            // Database connection parameters
            String url = "jdbc:mysql://localhost:3306/ai_interview_final";
            String username = "root";
            String password = "Wardha@123"; // Change to your MySQL password
            
            // Create connection
            conn = DriverManager.getConnection(url, username, password);
            
            System.out.println("Database connected successfully!");
            
        } catch (ClassNotFoundException e) {
            System.out.println("MySQL Driver not found!");
            System.out.println("Add mysql-connector-java-8.0.33.jar to WebContent/WEB-INF/lib/");
            e.printStackTrace();
        } catch (Exception e) {
            System.out.println("Database connection failed: " + e.getMessage());
            e.printStackTrace();
        }
        return conn;
    }
}