<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Database Test</title>
</head>
<body>
    <h1>Database Connection Test</h1>
    
    <%
        Connection conn = null;
        try {
            // Load MySQL Driver
            Class.forName("com.mysql.cj.jdbc.Driver");
            out.println("<p style='color:green'>✓ MySQL Driver loaded</p>");
            
            // Try connection
            conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/ai_interview_final",
                "root", 
                "root"  // CHANGE THIS TO YOUR PASSWORD
            );
            
            out.println("<p style='color:green'>✓ Database connected!</p>");
            
            // Test query
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery("SELECT COUNT(*) as count FROM users");
            if(rs.next()) {
                out.println("<p>Total users: " + rs.getInt("count") + "</p>");
            }
            
            conn.close();
            
        } catch(ClassNotFoundException e) {
            out.println("<p style='color:red'>✗ MySQL JAR not found: " + e.getMessage() + "</p>");
        } catch(SQLException e) {
            out.println("<p style='color:red'>✗ Database error: " + e.getMessage() + "</p>");
        } catch(Exception e) {
            out.println("<p style='color:red'>✗ Error: " + e.getMessage() + "</p>");
        }
    %>
    
    <h3>Test Database Creation:</h3>
    <%
        try {
            // Try to create database if not exists
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/", "root", "root");
            Statement stmt = conn.createStatement();
            stmt.executeUpdate("CREATE DATABASE IF NOT EXISTS ai_interview_final");
            out.println("<p style='color:green'>✓ Database created/exists</p>");
            conn.close();
        } catch(Exception e) {
            out.println("<p style='color:red'>✗ Cannot create database: " + e.getMessage() + "</p>");
        }
    %>
</body>
</html>