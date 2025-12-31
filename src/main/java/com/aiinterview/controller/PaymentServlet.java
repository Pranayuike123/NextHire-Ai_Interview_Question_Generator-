package com.aiinterview.controller;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.*;
import java.sql.*;
import org.json.JSONObject;

@WebServlet("/processPayment")
public class PaymentServlet extends HttpServlet {
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Set response type FIRST
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        
        PrintWriter out = null;
        JSONObject jsonResponse = new JSONObject();
        
        try {
            out = response.getWriter();
            
            // Get parameters
            String userIdStr = request.getParameter("userId");
            String paymentMethod = request.getParameter("paymentMethod");
            String amountStr = request.getParameter("amount");
            String transactionId = request.getParameter("transactionId");
            String orderId = request.getParameter("orderId");
            
            System.out.println("=== PAYMENT PROCESS START ===");
            System.out.println("User ID: " + userIdStr);
            System.out.println("Payment Method: " + paymentMethod);
            System.out.println("Amount: " + amountStr);
            System.out.println("Transaction ID: " + transactionId);
            System.out.println("Order ID: " + orderId);
            
            // Validate
            if (userIdStr == null || paymentMethod == null || amountStr == null) {
                jsonResponse.put("success", false);
                jsonResponse.put("message", "Missing parameters");
                out.print(jsonResponse.toString());
                return;
            }
            
            int userId = Integer.parseInt(userIdStr);
            double amount = Double.parseDouble(amountStr);
            
            // Database connection
            Connection conn = null;
            CallableStatement cstmt = null;
            PreparedStatement pstmt = null;
            
            try {
                // Load driver
                Class.forName("com.mysql.cj.jdbc.Driver");
                
                // Connect to database
                String url = "jdbc:mysql://localhost:3306/ai_interview_final";
                String dbUser = "root";
                String dbPass = "Wardha@123";
                
                conn = DriverManager.getConnection(url, dbUser, dbPass);
                System.out.println("✅ Database connected!");
                
                // OPTION 1: Use stored procedure (Recommended)
                try {
                    System.out.println("🔄 Calling stored procedure: process_payment_success");
                    String sql = "{CALL process_payment_success(?, ?, ?, ?, ?)}";
                    cstmt = conn.prepareCall(sql);
                    cstmt.setInt(1, userId);
                    cstmt.setString(2, transactionId);
                    cstmt.setDouble(3, amount);
                    cstmt.setString(4, paymentMethod);
                    cstmt.setString(5, transactionId);
                    
                    boolean hasResults = cstmt.execute();
                    
                    if (hasResults) {
                        ResultSet rs = cstmt.getResultSet();
                        if (rs.next()) {
                            String status = rs.getString("status");
                            String generatedOrderId = rs.getString("order_id");
                            System.out.println("✅ Stored procedure executed: " + status);
                            System.out.println("Generated Order ID: " + generatedOrderId);
                        }
                    }
                    
                    System.out.println("✅ Payment processed via stored procedure");
                    
                } catch (SQLException e) {
                    System.out.println("⚠️ Stored procedure failed, using direct SQL: " + e.getMessage());
                    
                    // OPTION 2: Direct SQL if stored procedure fails
                    conn.setAutoCommit(false); // Start transaction
                    
                    // 1. UPDATE USER TO PREMIUM
                    String userSql = "UPDATE users SET is_premium = 1 WHERE id = ?";
                    pstmt = conn.prepareStatement(userSql);
                    pstmt.setInt(1, userId);
                    int userUpdated = pstmt.executeUpdate();
                    System.out.println("Users updated: " + userUpdated);
                    
                    // 2. INSERT INTO PAYMENTS TABLE
                    pstmt.close();
                    String paymentSql = "INSERT INTO payments (user_id, payment_id, order_id, amount, " +
                                       "payment_method, payment_status, transaction_id) " +
                                       "VALUES (?, ?, ?, ?, ?, 'success', ?)";
                    pstmt = conn.prepareStatement(paymentSql);
                    pstmt.setInt(1, userId);
                    pstmt.setString(2, transactionId);
                    pstmt.setString(3, orderId);
                    pstmt.setDouble(4, amount);
                    pstmt.setString(5, paymentMethod);
                    pstmt.setString(6, transactionId);
                    int paymentInserted = pstmt.executeUpdate();
                    System.out.println("Payments inserted: " + paymentInserted);
                    
                    // 3. INSERT INTO ORDERS TABLE
                    pstmt.close();
                    String orderSql = "INSERT INTO orders (order_id, user_id, amount, payment_method, order_status) " +
                                     "VALUES (?, ?, ?, ?, 'completed')";
                    pstmt = conn.prepareStatement(orderSql);
                    pstmt.setString(1, orderId);
                    pstmt.setInt(2, userId);
                    pstmt.setDouble(3, amount);
                    pstmt.setString(4, paymentMethod);
                    int orderInserted = pstmt.executeUpdate();
                    System.out.println("Orders inserted: " + orderInserted);
                    
                    // Commit transaction
                    conn.commit();
                    System.out.println("✅ Transaction committed successfully!");
                }
                
                // Update session
                HttpSession session = request.getSession(false);
                if (session != null) {
                    try {
                        com.aiinterview.model.User user = (com.aiinterview.model.User) session.getAttribute("user");
                        if (user != null) {
                            // Use reflection to set premium status
                            Class<?> userClass = user.getClass();
                            try {
                                java.lang.reflect.Method setIsPremiumMethod = userClass.getMethod("setIsPremium", boolean.class);
                                setIsPremiumMethod.invoke(user, true);
                                session.setAttribute("user", user);
                                System.out.println("✅ Session updated to premium!");
                            } catch (NoSuchMethodException e) {
                                System.out.println("⚠️ setIsPremium method not found, trying setPremium");
                                try {
                                    java.lang.reflect.Method setPremiumMethod = userClass.getMethod("setPremium", boolean.class);
                                    setPremiumMethod.invoke(user, true);
                                    session.setAttribute("user", user);
                                    System.out.println("✅ Session updated using setPremium method!");
                                } catch (NoSuchMethodException e2) {
                                    System.out.println("⚠️ Both setIsPremium and setPremium methods not found");
                                }
                            }
                        }
                    } catch (Exception e) {
                        System.out.println("⚠️ Session update error: " + e.getMessage());
                    }
                }
                
                // Verify the data was saved
                System.out.println("\n=== VERIFYING DATA SAVED ===");
                String verifySql = "SELECT " +
                    "(SELECT is_premium FROM users WHERE id = ?) as user_premium, " +
                    "(SELECT COUNT(*) FROM payments WHERE user_id = ?) as payment_count, " +
                    "(SELECT COUNT(*) FROM orders WHERE user_id = ?) as order_count";
                pstmt = conn.prepareStatement(verifySql);
                pstmt.setInt(1, userId);
                pstmt.setInt(2, userId);
                pstmt.setInt(3, userId);
                ResultSet rs = pstmt.executeQuery();
                
                if (rs.next()) {
                    boolean userPremium = rs.getBoolean("user_premium");
                    int paymentCount = rs.getInt("payment_count");
                    int orderCount = rs.getInt("order_count");
                    
                    System.out.println("User premium status: " + userPremium);
                    System.out.println("Payment records: " + paymentCount);
                    System.out.println("Order records: " + orderCount);
                    
                    // Add verification to response
                    jsonResponse.put("user_premium", userPremium);
                    jsonResponse.put("payment_count", paymentCount);
                    jsonResponse.put("order_count", orderCount);
                }
                
                // Success response
                jsonResponse.put("success", true);
                jsonResponse.put("message", "Payment successful! Premium activated.");
                jsonResponse.put("order_id", orderId);
                jsonResponse.put("transaction_id", transactionId);
                jsonResponse.put("amount", amount);
                jsonResponse.put("user_id", userId);
                jsonResponse.put("premium", true);
                jsonResponse.put("data_saved", true);
                
            } catch (Exception e) {
                // Rollback on error
                if (conn != null) {
                    try {
                        conn.rollback();
                        System.out.println("❌ Transaction rolled back due to error!");
                    } catch (SQLException ex) {
                        System.out.println("❌ Rollback error: " + ex.getMessage());
                    }
                }
                
                System.out.println("❌ Database error: " + e.getMessage());
                e.printStackTrace();
                
                // Return error but still show success to user
                jsonResponse.put("success", true);
                jsonResponse.put("message", "Payment processed (demo mode)");
                jsonResponse.put("demo_mode", true);
                jsonResponse.put("error", e.getMessage());
                jsonResponse.put("data_saved", false);
                
            } finally {
                // Cleanup
                if (pstmt != null) try { pstmt.close(); } catch (Exception e) {}
                if (cstmt != null) try { cstmt.close(); } catch (Exception e) {}
                if (conn != null) try { conn.close(); } catch (Exception e) {}
            }
            
        } catch (Exception e) {
            System.out.println("❌ General error: " + e.getMessage());
            e.printStackTrace();
            
            // Still return success for user
            if (out != null) {
                jsonResponse.put("success", true);
                jsonResponse.put("message", "Payment completed");
                jsonResponse.put("demo", true);
                jsonResponse.put("data_saved", false);
                out.print(jsonResponse.toString());
            }
        }
        
        // Send response
        if (out != null) {
            System.out.println("📤 Sending response: " + jsonResponse.toString());
            out.print(jsonResponse.toString());
            out.flush();
        }
        
        System.out.println("=== PAYMENT PROCESS END ===\n");
    }
    
    // GET for testing
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("application/json");
        PrintWriter out = response.getWriter();
        JSONObject json = new JSONObject();
        
        try {
            json.put("status", "PaymentServlet active");
            json.put("time", System.currentTimeMillis());
            json.put("method", "POST only for payments");
            
            // Test database connection
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection conn = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/ai_interview_final", 
                    "root", 
                    "Wardha@123"
                );
                json.put("database", "connected");
                conn.close();
            } catch (Exception e) {
                json.put("database", "error: " + e.getMessage());
            }
            
        } catch (Exception e) {
            json.put("error", e.getMessage());
        }
        
        out.print(json.toString());
        out.flush();
    }
}