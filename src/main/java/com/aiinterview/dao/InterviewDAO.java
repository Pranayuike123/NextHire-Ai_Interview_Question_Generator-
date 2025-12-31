package com.aiinterview.dao;

import com.aiinterview.util.DBConnection;
import java.sql.*;
import java.util.*;

public class InterviewDAO {
    
    // Get MCQ Questions
    public List<Map<String, Object>> getMCQQuestions() {
        List<Map<String, Object>> questions = new ArrayList<>();
        String sql = "SELECT * FROM mcq_questions ORDER BY id";
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                Map<String, Object> question = new HashMap<>();
                question.put("id", rs.getInt("id"));
                question.put("category", rs.getString("category"));
                question.put("question", rs.getString("question"));
                question.put("option_a", rs.getString("option_a"));
                question.put("option_b", rs.getString("option_b"));
                question.put("option_c", rs.getString("option_c"));
                question.put("option_d", rs.getString("option_d"));
                question.put("correct_answer", rs.getString("correct_answer"));
                question.put("difficulty", rs.getString("difficulty"));
                questions.add(question);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        return questions;
    }
    
    // Get HR Questions
    public List<Map<String, Object>> getHRQuestions() {
        List<Map<String, Object>> questions = new ArrayList<>();
        String sql = "SELECT * FROM hr_questions ORDER BY id";
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                Map<String, Object> question = new HashMap<>();
                question.put("id", rs.getInt("id"));
                question.put("category", rs.getString("category"));
                question.put("question", rs.getString("question"));
                question.put("tips", rs.getString("tips"));
                question.put("difficulty", rs.getString("difficulty"));
                question.put("expected_answer", rs.getString("expected_answer"));
                questions.add(question);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        return questions;
    }
    
    // Get HR Questions by Difficulty - NEW METHOD
    public List<Map<String, Object>> getHRQuestionsByDifficulty(String difficulty) {
        List<Map<String, Object>> questions = new ArrayList<>();
        String sql = "SELECT * FROM hr_questions WHERE difficulty = ? ORDER BY RAND()";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, difficulty);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                Map<String, Object> question = new HashMap<>();
                question.put("id", rs.getInt("id"));
                question.put("category", rs.getString("category"));
                question.put("question", rs.getString("question"));
                question.put("tips", rs.getString("tips"));
                question.put("difficulty", rs.getString("difficulty"));
                question.put("expected_answer", rs.getString("expected_answer"));
                questions.add(question);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        // If no questions found in database, return sample questions
        if (questions.isEmpty()) {
            questions = getSampleHRQuestionsByDifficulty(difficulty);
        }
        
        return questions;
    }
    
    // Sample HR Questions (if database is empty)
    private List<Map<String, Object>> getSampleHRQuestionsByDifficulty(String difficulty) {
        List<Map<String, Object>> questions = new ArrayList<>();
        
        // Easy questions
        if ("Easy".equalsIgnoreCase(difficulty) || "easy".equalsIgnoreCase(difficulty)) {
            questions.add(createHRQuestion(101, "Tell me about yourself.", "Introduction", "Easy",
                "Focus on professional background, relevant skills, and career goals. Keep it concise (2-3 minutes).",
                "Brief overview of education, work experience, skills, and why you're interested in this role."));
                
            questions.add(createHRQuestion(102, "Why do you want to work for our company?", "Motivation", "Easy",
                "Research the company culture, values, and recent achievements. Be specific.",
                "Mention specific aspects of the company that align with your values and career goals."));
                
            questions.add(createHRQuestion(103, "What are your strengths?", "Self-Assessment", "Easy",
                "Choose 2-3 strengths relevant to the job. Provide examples.",
                "Technical skills, soft skills, and how they've helped in previous roles."));
        }
        
        // Medium questions
        else if ("Medium".equalsIgnoreCase(difficulty) || "medium".equalsIgnoreCase(difficulty)) {
            questions.add(createHRQuestion(104, "Describe a challenging situation at work and how you handled it.", "Problem-Solving", "Medium",
                "Use STAR method: Situation, Task, Action, Result.",
                "Clear problem description, your role, actions taken, and positive outcome."));
                
            questions.add(createHRQuestion(105, "Where do you see yourself in 5 years?", "Career Goals", "Medium",
                "Show ambition but also commitment to the company.",
                "Professional growth within the company, skill development, and contributions."));
                
            questions.add(createHRQuestion(106, "How do you handle stress and pressure?", "Behavioral", "Medium",
                "Give specific examples of stress management techniques.",
                "Time management, prioritization, breaks, and maintaining work-life balance."));
        }
        
        // Hard questions
        else if ("Hard".equalsIgnoreCase(difficulty) || "hard".equalsIgnoreCase(difficulty)) {
            questions.add(createHRQuestion(107, "Tell me about a time you failed and what you learned from it.", "Self-Improvement", "Hard",
                "Be honest but show resilience and learning.",
                "Failure description, your response, lessons learned, and how it made you better."));
                
            questions.add(createHRQuestion(108, "How would you handle a conflict with a team member?", "Teamwork", "Hard",
                "Focus on communication and professional resolution.",
                "Open communication, active listening, finding common ground, and involving manager if needed."));
                
            questions.add(createHRQuestion(109, "Why should we hire you over other candidates?", "Competitive", "Hard",
                "Highlight unique skills and how you add value.",
                "Unique combination of skills, experience, and passion for the role."));
        }
        
        return questions;
    }
    
    // Helper method to create HR question
    private Map<String, Object> createHRQuestion(int id, String question, String category, String difficulty, 
                                                 String tips, String expectedAnswer) {
        Map<String, Object> q = new HashMap<>();
        q.put("id", id);
        q.put("question", question);
        q.put("category", category);
        q.put("difficulty", difficulty);
        q.put("tips", tips);
        q.put("expected_answer", expectedAnswer);
        return q;
    }
    
    // Get Coding Problems
    public List<Map<String, Object>> getCodingProblems() {
        List<Map<String, Object>> problems = new ArrayList<>();
        String sql = "SELECT * FROM coding_problems ORDER BY difficulty, id";
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                Map<String, Object> problem = new HashMap<>();
                problem.put("id", rs.getInt("id"));
                problem.put("title", rs.getString("title"));
                problem.put("description", rs.getString("description"));
                problem.put("difficulty", rs.getString("difficulty"));
                problem.put("solution", rs.getString("solution"));
                problems.add(problem);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        return problems;
    }
    
    // Get User Progress
    public Map<String, Object> getUserProgress(int userId) {
        Map<String, Object>> progress = new HashMap<>();
        String sql = "SELECT section, score, completed_count FROM user_progress WHERE user_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, userId);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                String section = rs.getString("section");
                progress.put(section + "_score", rs.getInt("score"));
                progress.put(section + "_count", rs.getInt("completed_count"));
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        // Set defaults if no progress found
        if (!progress.containsKey("mcq_score")) {
            progress.put("mcq_score", 0);
            progress.put("mcq_count", 0);
        }
        if (!progress.containsKey("hr_score")) {
            progress.put("hr_score", 0);
            progress.put("hr_count", 0);
        }
        if (!progress.containsKey("coding_score")) {
            progress.put("coding_score", 0);
            progress.put("coding_count", 0);
        }
        
        return progress;
    }
    
    // Save MCQ Score
    public boolean saveMCQScore(int userId, int score) {
        String checkSql = "SELECT id FROM user_progress WHERE user_id = ? AND section = 'mcq'";
        String insertSql = "INSERT INTO user_progress (user_id, section, score, completed_count) VALUES (?, 'mcq', ?, 1)";
        String updateSql = "UPDATE user_progress SET score = ?, completed_count = completed_count + 1 WHERE user_id = ? AND section = 'mcq'";
        
        try (Connection conn = DBConnection.getConnection()) {
            
            // Check if record exists
            PreparedStatement checkStmt = conn.prepareStatement(checkSql);
            checkStmt.setInt(1, userId);
            ResultSet rs = checkStmt.executeQuery();
            
            if (rs.next()) {
                // Update existing
                PreparedStatement updateStmt = conn.prepareStatement(updateSql);
                updateStmt.setInt(1, score);
                updateStmt.setInt(2, userId);
                return updateStmt.executeUpdate() > 0;
            } else {
                // Insert new
                PreparedStatement insertStmt = conn.prepareStatement(insertSql);
                insertStmt.setInt(1, userId);
                insertStmt.setInt(2, score);
                return insertStmt.executeUpdate() > 0;
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Get MCQ Questions by Category
    public List<Map<String, Object>> getMCQQuestionsByCategory(String category) {
        List<Map<String, Object>> questions = new ArrayList<>();
        String sql = "SELECT * FROM mcq_questions WHERE category = ? ORDER BY id";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, category);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                Map<String, Object> question = new HashMap<>();
                question.put("id", rs.getInt("id"));
                question.put("category", rs.getString("category"));
                question.put("question", rs.getString("question"));
                question.put("option_a", rs.getString("option_a"));
                question.put("option_b", rs.getString("option_b"));
                question.put("option_c", rs.getString("option_c"));
                question.put("option_d", rs.getString("option_d"));
                question.put("correct_answer", rs.getString("correct_answer"));
                question.put("difficulty", rs.getString("difficulty"));
                questions.add(question);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        return questions;
    }
    
    // Get Coding Problems by Difficulty
    public List<Map<String, Object>> getCodingProblemsByDifficulty(String difficulty) {
        List<Map<String, Object>> problems = new ArrayList<>();
        String sql = "SELECT * FROM coding_problems WHERE difficulty = ? ORDER BY id";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, difficulty);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                Map<String, Object> problem = new HashMap<>();
                problem.put("id", rs.getInt("id"));
                problem.put("title", rs.getString("title"));
                problem.put("description", rs.getString("description"));
                problem.put("difficulty", rs.getString("difficulty"));
                problem.put("solution", rs.getString("solution"));
                problems.add(problem);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        return problems;
    }
    
    // Save User Score
    public boolean saveUserScore(int userId, int score, int total, String testType, String jobRole) {
        String sql = "INSERT INTO user_scores (user_id, test_type, score, total_questions, percentage, job_role, created_at) " +
                    "VALUES (?, ?, ?, ?, ?, ?, NOW())";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            // Calculate percentage
            double percentage = 0;
            if (total > 0) {
                percentage = ((double) score / total) * 100;
            }
            
            pstmt.setInt(1, userId);
            pstmt.setString(2, testType);
            pstmt.setInt(3, score);
            pstmt.setInt(4, total);
            pstmt.setDouble(5, Math.round(percentage * 100.0) / 100.0); // Round to 2 decimal places
            pstmt.setString(6, jobRole);
            
            return pstmt.executeUpdate() > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Get User Scores History
    public List<Map<String, Object>> getUserScores(int userId) {
        List<Map<String, Object>> scores = new ArrayList<>();
        String sql = "SELECT * FROM user_scores WHERE user_id = ? ORDER BY created_at DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, userId);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                Map<String, Object> score = new HashMap<>();
                score.put("id", rs.getInt("id"));
                score.put("test_type", rs.getString("test_type"));
                score.put("score", rs.getInt("score"));
                score.put("total_questions", rs.getInt("total_questions"));
                score.put("percentage", rs.getDouble("percentage"));
                score.put("job_role", rs.getString("job_role"));
                score.put("created_at", rs.getTimestamp("created_at"));
                scores.add(score);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        return scores;
    }
    
    // Get MCQ Questions by Difficulty
    public List<Map<String, Object>> getMCQQuestionsByDifficulty(String difficulty) {
        List<Map<String, Object>> questions = new ArrayList<>();
        String sql = "SELECT * FROM mcq_questions WHERE difficulty = ? ORDER BY id";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, difficulty);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                Map<String, Object> question = new HashMap<>();
                question.put("id", rs.getInt("id"));
                question.put("category", rs.getString("category"));
                question.put("question", rs.getString("question"));
                question.put("option_a", rs.getString("option_a"));
                question.put("option_b", rs.getString("option_b"));
                question.put("option_c", rs.getString("option_c"));
                question.put("option_d", rs.getString("option_d"));
                question.put("correct_answer", rs.getString("correct_answer"));
                question.put("difficulty", rs.getString("difficulty"));
                questions.add(question);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        return questions;
    }
    
    // Save HR Interview Score
    public boolean saveHRScore(int userId, int score) {
        String checkSql = "SELECT id FROM user_progress WHERE user_id = ? AND section = 'hr'";
        String insertSql = "INSERT INTO user_progress (user_id, section, score, completed_count) VALUES (?, 'hr', ?, 1)";
        String updateSql = "UPDATE user_progress SET score = ?, completed_count = completed_count + 1 WHERE user_id = ? AND section = 'hr'";
        
        try (Connection conn = DBConnection.getConnection()) {
            
            // Check if record exists
            PreparedStatement checkStmt = conn.prepareStatement(checkSql);
            checkStmt.setInt(1, userId);
            ResultSet rs = checkStmt.executeQuery();
            
            if (rs.next()) {
                // Update existing
                PreparedStatement updateStmt = conn.prepareStatement(updateSql);
                updateStmt.setInt(1, score);
                updateStmt.setInt(2, userId);
                return updateStmt.executeUpdate() > 0;
            } else {
                // Insert new
                PreparedStatement insertStmt = conn.prepareStatement(insertSql);
                insertStmt.setInt(1, userId);
                insertStmt.setInt(2, score);
                return insertStmt.executeUpdate() > 0;
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Save Coding Score
    public boolean saveCodingScore(int userId, int score) {
        String checkSql = "SELECT id FROM user_progress WHERE user_id = ? AND section = 'coding'";
        String insertSql = "INSERT INTO user_progress (user_id, section, score, completed_count) VALUES (?, 'coding', ?, 1)";
        String updateSql = "UPDATE user_progress SET score = ?, completed_count = completed_count + 1 WHERE user_id = ? AND section = 'coding'";
        
        try (Connection conn = DBConnection.getConnection()) {
            
            // Check if record exists
            PreparedStatement checkStmt = conn.prepareStatement(checkSql);
            checkStmt.setInt(1, userId);
            ResultSet rs = checkStmt.executeQuery();
            
            if (rs.next()) {
                // Update existing
                PreparedStatement updateStmt = conn.prepareStatement(updateSql);
                updateStmt.setInt(1, score);
                updateStmt.setInt(2, userId);
                return updateStmt.executeUpdate() > 0;
            } else {
                // Insert new
                PreparedStatement insertStmt = conn.prepareStatement(insertSql);
                insertStmt.setInt(1, userId);
                insertStmt.setInt(2, score);
                return insertStmt.executeUpdate() > 0;
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Get Recent Scores for Dashboard
    public List<Map<String, Object>> getRecentScores(int userId, int limit) {
        List<Map<String, Object>> scores = new ArrayList<>();
        String sql = "SELECT * FROM user_scores WHERE user_id = ? ORDER BY created_at DESC LIMIT ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, userId);
            pstmt.setInt(2, limit);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                Map<String, Object> score = new HashMap<>();
                score.put("test_type", rs.getString("test_type"));
                score.put("score", rs.getInt("score"));
                score.put("total", rs.getInt("total_questions"));
                score.put("percentage", rs.getDouble("percentage"));
                score.put("job_role", rs.getString("job_role"));
                score.put("date", rs.getTimestamp("created_at"));
                scores.add(score);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        return scores;
    }
    
    // Add this method for getting all HR questions for backward compatibility
    public List<Map<String, Object>> getAllHRQuestions() {
        List<Map<String, Object>> allQuestions = new ArrayList<>();
        
        // Combine questions from all difficulty levels
        allQuestions.addAll(getHRQuestionsByDifficulty("Easy"));
        allQuestions.addAll(getHRQuestionsByDifficulty("Medium"));
        allQuestions.addAll(getHRQuestionsByDifficulty("Hard"));
        
        return allQuestions;
    }
    
    // ==============================================
    // NEW PAYMENT METHODS - ADDED BELOW
    // ==============================================
    
    // Check user's premium status
    public boolean checkPremiumStatus(int userId) {
        String sql = "SELECT is_premium FROM users WHERE id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, userId);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return rs.getBoolean("is_premium");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return false;
    }
    
    // Update user premium status
    public boolean updateUserPremiumStatus(int userId, boolean isPremium) {
        String sql = "UPDATE users SET is_premium = ? WHERE id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setBoolean(1, isPremium);
            pstmt.setInt(2, userId);
            
            return pstmt.executeUpdate() > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Process payment and create order
    public Map<String, Object> processPayment(int userId, String paymentMethod, double amount, 
                                            String transactionId, String paymentId) {
        Map<String, Object> result = new HashMap<>();
        
        Connection conn = null;
        CallableStatement stmt = null;
        ResultSet rs = null;
        
        try {
            conn = DBConnection.getConnection();
            
            // Call stored procedure
            String sql = "{CALL process_payment_success(?, ?, ?, ?, ?)}";
            stmt = conn.prepareCall(sql);
            
            stmt.setInt(1, userId);
            stmt.setString(2, paymentId);
            stmt.setDouble(3, amount);
            stmt.setString(4, paymentMethod);
            stmt.setString(5, transactionId);
            
            rs = stmt.executeQuery();
            
            if (rs.next()) {
                result.put("success", true);
                result.put("order_id", rs.getString("order_id"));
                result.put("transaction_id", rs.getString("transaction_id"));
                result.put("amount", rs.getDouble("amount"));
                result.put("payment_method", rs.getString("payment_method"));
                result.put("user_email", rs.getString("user_email"));
            } else {
                result.put("success", false);
                result.put("message", "Payment processing failed");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            result.put("success", false);
            result.put("message", "Error: " + e.getMessage());
        } finally {
            try {
                if (rs != null) rs.close();
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        
        return result;
    }
    
    // Get user's payment history
    public List<Map<String, Object>> getUserPayments(int userId) {
        List<Map<String, Object>> payments = new ArrayList<>();
        String sql = "SELECT * FROM payments WHERE user_id = ? ORDER BY created_at DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, userId);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                Map<String, Object> payment = new HashMap<>();
                payment.put("id", rs.getInt("id"));
                payment.put("payment_id", rs.getString("payment_id"));
                payment.put("order_id", rs.getString("order_id"));
                payment.put("amount", rs.getDouble("amount"));
                payment.put("payment_method", rs.getString("payment_method"));
                payment.put("payment_status", rs.getString("payment_status"));
                payment.put("transaction_id", rs.getString("transaction_id"));
                payment.put("created_at", rs.getTimestamp("created_at"));
                payments.add(payment);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return payments;
    }
    
    // Get user's orders
    public List<Map<String, Object>> getUserOrders(int userId) {
        List<Map<String, Object>> orders = new ArrayList<>();
        String sql = "SELECT * FROM orders WHERE user_id = ? ORDER BY order_date DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, userId);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                Map<String, Object> order = new HashMap<>();
                order.put("order_id", rs.getString("order_id"));
                order.put("amount", rs.getDouble("amount"));
                order.put("order_status", rs.getString("order_status"));
                order.put("payment_method", rs.getString("payment_method"));
                order.put("order_date", rs.getTimestamp("order_date"));
                orders.add(order);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return orders;
    }
    
    // Save payment record
    public boolean savePaymentRecord(int userId, String paymentId, String orderId, 
                                    double amount, String paymentMethod, 
                                    String transactionId) {
        String sql = "INSERT INTO payments (user_id, payment_id, order_id, amount, " +
                    "payment_method, payment_status, transaction_id) " +
                    "VALUES (?, ?, ?, ?, ?, 'success', ?)";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, userId);
            pstmt.setString(2, paymentId);
            pstmt.setString(3, orderId);
            pstmt.setDouble(4, amount);
            pstmt.setString(5, paymentMethod);
            pstmt.setString(6, transactionId);
            
            return pstmt.executeUpdate() > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Create order
    public String createOrder(int userId, double amount, String paymentMethod) {
        String orderId = "ORD" + new java.text.SimpleDateFormat("yyyyMMdd").format(new java.util.Date()) +
                        String.format("%04d", (int)(Math.random() * 10000));
        
        String sql = "INSERT INTO orders (order_id, user_id, amount, payment_method) " +
                    "VALUES (?, ?, ?, ?)";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, orderId);
            pstmt.setInt(2, userId);
            pstmt.setDouble(3, amount);
            pstmt.setString(4, paymentMethod);
            
            if (pstmt.executeUpdate() > 0) {
                return orderId;
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return null;
    }
    
    // Get user's subscription details
    public Map<String, Object> getUserSubscription(int userId) {
        Map<String, Object> subscription = new HashMap<>();
        
        // First check if user is premium
        boolean isPremium = checkPremiumStatus(userId);
        subscription.put("is_premium", isPremium);
        
        if (isPremium) {
            // Get latest payment for premium user
            String sql = "SELECT p.*, o.order_date " +
                        "FROM payments p " +
                        "JOIN orders o ON p.order_id = o.order_id " +
                        "WHERE p.user_id = ? AND p.payment_status = 'success' " +
                        "ORDER BY p.created_at DESC LIMIT 1";
            
            try (Connection conn = DBConnection.getConnection();
                 PreparedStatement pstmt = conn.prepareStatement(sql)) {
                
                pstmt.setInt(1, userId);
                ResultSet rs = pstmt.executeQuery();
                
                if (rs.next()) {
                    subscription.put("payment_date", rs.getTimestamp("created_at"));
                    subscription.put("order_date", rs.getTimestamp("order_date"));
                    subscription.put("amount", rs.getDouble("amount"));
                    subscription.put("payment_method", rs.getString("payment_method"));
                    subscription.put("transaction_id", rs.getString("transaction_id"));
                    
                    // Calculate expiry date (1 year from payment)
                    java.util.Date paymentDate = rs.getTimestamp("created_at");
                    java.util.Calendar cal = java.util.Calendar.getInstance();
                    cal.setTime(paymentDate);
                    cal.add(java.util.Calendar.YEAR, 1);
                    subscription.put("expiry_date", new java.sql.Timestamp(cal.getTimeInMillis()));
                }
                
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        
        return subscription;
    }
    
    // Check if payment ID already exists (prevent duplicate payments)
    public boolean checkPaymentIdExists(String paymentId) {
        String sql = "SELECT id FROM payments WHERE payment_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, paymentId);
            ResultSet rs = pstmt.executeQuery();
            
            return rs.next(); // Returns true if payment ID exists
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return false;
    }
    
    // Simple payment processing without stored procedure (fallback method)
    public boolean processSimplePayment(int userId, String paymentMethod, double amount, 
                                       String transactionId) {
        Connection conn = null;
        
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false); // Start transaction
            
            // Generate IDs
            String paymentId = "pay_" + System.currentTimeMillis() + "_" + userId;
            String orderId = "ORD" + new java.text.SimpleDateFormat("yyyyMMdd").format(new java.util.Date()) +
                           String.format("%04d", (int)(Math.random() * 10000));
            
            // Create order
            String orderSql = "INSERT INTO orders (order_id, user_id, amount, payment_method, order_status) " +
                             "VALUES (?, ?, ?, ?, 'completed')";
            PreparedStatement orderStmt = conn.prepareStatement(orderSql);
            orderStmt.setString(1, orderId);
            orderStmt.setInt(2, userId);
            orderStmt.setDouble(3, amount);
            orderStmt.setString(4, paymentMethod);
            orderStmt.executeUpdate();
            
            // Save payment
            String paymentSql = "INSERT INTO payments (user_id, payment_id, order_id, amount, " +
                               "payment_method, payment_status, transaction_id) " +
                               "VALUES (?, ?, ?, ?, ?, 'success', ?)";
            PreparedStatement paymentStmt = conn.prepareStatement(paymentSql);
            paymentStmt.setInt(1, userId);
            paymentStmt.setString(2, paymentId);
            paymentStmt.setString(3, orderId);
            paymentStmt.setDouble(4, amount);
            paymentStmt.setString(5, paymentMethod);
            paymentStmt.setString(6, transactionId);
            paymentStmt.executeUpdate();
            
            // Update user premium status
            String userSql = "UPDATE users SET is_premium = TRUE WHERE id = ?";
            PreparedStatement userStmt = conn.prepareStatement(userSql);
            userStmt.setInt(1, userId);
            userStmt.executeUpdate();
            
            // Log email receipt
            String emailSql = "INSERT INTO email_logs (user_id, email_type, recipient_email, subject) " +
                             "SELECT ?, 'payment_receipt', email, ? FROM users WHERE id = ?";
            PreparedStatement emailStmt = conn.prepareStatement(emailSql);
            emailStmt.setInt(1, userId);
            emailStmt.setString(2, "Payment Successful - Order #" + orderId + " - NextHire");
            emailStmt.setInt(3, userId);
            emailStmt.executeUpdate();
            
            conn.commit(); // Commit transaction
            return true;
            
        } catch (Exception e) {
            e.printStackTrace();
            try {
                if (conn != null) conn.rollback(); // Rollback on error
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
            return false;
        } finally {
            try {
                if (conn != null) {
                    conn.setAutoCommit(true);
                    conn.close();
                }
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}