package com.aiinterview.controller;

import com.aiinterview.dao.UserDAO;
import com.aiinterview.model.User;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/auth")
public class AuthServlet extends HttpServlet {
    
    // Handle POST requests (Register, Login, Logout)
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        UserDAO userDAO = new UserDAO();
        
        System.out.println("AuthServlet: Processing action = " + action);
        
        if ("register".equals(action)) {
            // REGISTER USER
            String name = request.getParameter("name");
            String email = request.getParameter("email");
            String password = request.getParameter("password");
            
            System.out.println("Registering user: " + email);
            
            // Check if user already exists
            if (userDAO.userExists(email)) {
                response.sendRedirect("register.jsp?error=Email already registered");
                return;
            }
            
            User user = new User(name, email, password);
            
            if (userDAO.registerUser(user)) {
                response.sendRedirect("login.jsp?msg=Registration successful! Please login.");
            } else {
                response.sendRedirect("register.jsp?error=Registration failed. Please try again.");
            }
            
        } else if ("login".equals(action)) {
            // LOGIN USER
            String email = request.getParameter("email");
            String password = request.getParameter("password");
            
            System.out.println("Login attempt: " + email);
            
            User user = userDAO.loginUser(email, password);
            
            if (user != null) {
                // Create session
                HttpSession session = request.getSession();
                session.setAttribute("user", user);
                session.setAttribute("username", user.getName());
                session.setAttribute("userId", user.getId());
                session.setAttribute("userEmail", user.getEmail());
                
                System.out.println("Login successful for user: " + user.getName());
                response.sendRedirect("dashboard.jsp");
            } else {
                response.sendRedirect("login.jsp?error=Invalid email or password");
            }
            
        } else if ("logout".equals(action)) {
            // LOGOUT
            HttpSession session = request.getSession(false);
            if (session != null) {
                session.invalidate();
            }
            response.sendRedirect("index.jsp");
        }
    }
    
    // Handle GET requests (Google Login)
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if ("google".equals(action)) {
            // GOOGLE LOGIN
            String email = request.getParameter("email");
            String name = request.getParameter("name");
            String profilePicture = request.getParameter("picture");
            
            System.out.println("Google login attempt: " + email);
            
            if (email == null || email.isEmpty()) {
                response.sendRedirect("login.jsp?error=Google login failed");
                return;
            }
            
            UserDAO userDAO = new UserDAO();
            User user = null;
            
            // Generate Google ID for demo
            String googleId = "google_" + System.currentTimeMillis();
            
            // Check if user exists by email
            if (userDAO.userExists(email)) {
                // User exists, update Google ID
                userDAO.updateUserGoogleId(email, googleId, profilePicture);
                user = userDAO.getUserByEmail(email);
            } else {
                // Register new user with Google
                if (profilePicture == null) {
                    profilePicture = "https://ui-avatars.com/api/?name=" + name + "&background=667eea&color=fff";
                }
                userDAO.registerGoogleUser(googleId, name, email, profilePicture);
                user = userDAO.getUserByGoogleId(googleId);
            }
            
            if (user != null) {
                // Create session
                HttpSession session = request.getSession();
                session.setAttribute("user", user);
                session.setAttribute("username", user.getName());
                session.setAttribute("userId", user.getId());
                session.setAttribute("userEmail", user.getEmail());
                session.setAttribute("googleLogin", "true");
                
                System.out.println("Google login successful for: " + user.getName());
                response.sendRedirect("dashboard.jsp");
            } else {
                response.sendRedirect("login.jsp?error=Google login failed");
            }
        }
    }
}