package com.aiinterview.controller;

import com.aiinterview.dao.InterviewDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import org.json.JSONObject;

@WebServlet("/saveScore")
public class SaveScoreServlet extends HttpServlet {
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        
        try {
            // Get parameters from request (both JSON and form data support)
            int userId;
            int score;
            int total;
            String testType;
            String jobRole;
            
            String contentType = request.getContentType();
            
            if (contentType != null && contentType.contains("application/json")) {
                // Read JSON data
                StringBuilder sb = new StringBuilder();
                String line;
                while ((line = request.getReader().readLine()) != null) {
                    sb.append(line);
                }
                
                if (sb.length() > 0) {
                    JSONObject json = new JSONObject(sb.toString());
                    userId = json.getInt("userId");
                    score = json.getInt("score");
                    total = json.getInt("total");
                    testType = json.getString("testType");
                    jobRole = json.getString("jobRole");
                } else {
                    // Fallback to parameters
                    userId = Integer.parseInt(request.getParameter("userId"));
                    score = Integer.parseInt(request.getParameter("score"));
                    total = Integer.parseInt(request.getParameter("total"));
                    testType = request.getParameter("testType");
                    jobRole = request.getParameter("jobRole");
                }
            } else {
                // Form data parameters
                userId = Integer.parseInt(request.getParameter("userId"));
                score = Integer.parseInt(request.getParameter("score"));
                total = Integer.parseInt(request.getParameter("total"));
                testType = request.getParameter("testType");
                jobRole = request.getParameter("jobRole");
            }
            
            // Save to database
            InterviewDAO dao = new InterviewDAO();
            boolean success = dao.saveUserScore(userId, score, total, testType, jobRole);
            
            // Also update section-specific progress
            if ("mcq".equalsIgnoreCase(testType)) {
                dao.saveMCQScore(userId, score);
            } else if ("hr".equalsIgnoreCase(testType)) {
                dao.saveHRScore(userId, score);
            } else if ("coding".equalsIgnoreCase(testType)) {
                dao.saveCodingScore(userId, score);
            }
            
            // Send response
            JSONObject jsonResponse = new JSONObject();
            jsonResponse.put("success", success);
            jsonResponse.put("message", success ? "Score saved successfully!" : "Failed to save score");
            jsonResponse.put("score", score);
            jsonResponse.put("total", total);
            
            response.getWriter().write(jsonResponse.toString());
            
        } catch (Exception e) {
            e.printStackTrace();
            JSONObject errorResponse = new JSONObject();
            errorResponse.put("success", false);
            errorResponse.put("message", "Server error: " + e.getMessage());
            response.getWriter().write(errorResponse.toString());
        }
    }
}