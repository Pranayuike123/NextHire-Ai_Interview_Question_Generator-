<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.aiinterview.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String googleLogin = (String) session.getAttribute("googleLogin");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Profile - AI Interview Generator</title>
    <style>
        * { 
            margin: 0; 
            padding: 0; 
            box-sizing: border-box; 
            font-family: 'Segoe UI', Arial, sans-serif; 
        }
        
        body { 
            background: #f5f7fa; 
        }
        
        .sidebar { 
            width: 250px; 
            background: #2c3e50; 
            color: white; 
            height: 100vh; 
            position: fixed; 
            padding-top: 20px; 
        }
        
        .sidebar a { 
            display: flex; 
            align-items: center; 
            gap: 12px; 
            color: white; 
            text-decoration: none; 
            padding: 15px 25px; 
            transition: all 0.3s; 
        }
        
        .sidebar a:hover { 
            background: #34495e; 
        }
        
        .main { 
            margin-left: 250px; 
            padding: 30px; 
        }
        
        .header { 
            background: white; 
            padding: 25px; 
            border-radius: 10px; 
            margin-bottom: 30px; 
            box-shadow: 0 5px 15px rgba(0,0,0,0.05); 
        }
        
        .profile-container { 
            max-width: 800px; 
            margin: 0 auto; 
        }
        
        .profile-card { 
            background: white; 
            padding: 40px; 
            border-radius: 15px; 
            box-shadow: 0 10px 30px rgba(0,0,0,0.1); 
            text-align: center; 
        }
        
        .profile-picture { 
            width: 150px; 
            height: 150px; 
            border-radius: 50%; 
            margin: 0 auto 25px; 
            background: #667eea; 
            color: white; 
            display: flex; 
            align-items: center; 
            justify-content: center; 
            font-size: 60px; 
            font-weight: bold; 
            border: 5px solid white; 
            box-shadow: 0 5px 15px rgba(0,0,0,0.1); 
        }
        
        .profile-info { 
            margin: 30px 0; 
        }
        
        .info-item { 
            display: flex; 
            justify-content: space-between; 
            padding: 15px; 
            border-bottom: 1px solid #e0e0e0; 
        }
        
        .info-label { 
            color: #666; 
            font-weight: 500; 
        }
        
        .info-value { 
            color: #333; 
            font-weight: 600; 
        }
        
        .login-badge { 
            display: inline-block; 
            padding: 5px 15px; 
            border-radius: 20px; 
            font-size: 14px; 
            font-weight: 600; 
            margin-top: 10px; 
        }
        
        .google-badge { 
            background: #e8f0fe; 
            color: #1a73e8; 
        }
        
        .email-badge { 
            background: #f0f4ff; 
            color: #667eea; 
        }
        
        .btn { 
            padding: 12px 30px; 
            background: #667eea; 
            color: white; 
            border: none; 
            border-radius: 8px; 
            cursor: pointer; 
            font-weight: 600; 
            text-decoration: none; 
            display: inline-block; 
            margin: 10px; 
            transition: all 0.3s; 
        }
        
        .btn:hover { 
            background: #5a67d8; 
            transform: translateY(-2px); 
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4); 
        }
        
        .btn-edit { 
            background: #48bb78; 
        }
        
        .btn-edit:hover { 
            background: #38a169; 
        }
        
        .btn-back { 
            background: #718096; 
        }
        
        .btn-back:hover { 
            background: #4a5568; 
        }
    </style>
</head>
<body>
    <div class="sidebar">
        <h2 style="padding: 0 25px 20px; color: #667eea;">AI Interview</h2>
        <a href="dashboard.jsp">🏠 Dashboard</a>
        <a href="mcq.jsp">📝 MCQ Practice</a>
        <a href="hr.jsp">💼 HR Practice</a>
        <a href="coding.jsp">💻 Coding Practice</a>
        <a href="notes.jsp">📓 My Notes</a>
        <a href="profile.jsp" style="background: #34495e;">👤 My Profile</a>
        <a href="index.jsp">🏡 Home</a>
        <a href="auth?action=logout">🚪 Logout</a>
    </div>
    
    <div class="main">
        <div class="header">
            <h1>My Profile</h1>
            <p>View and manage your account information</p>
        </div>
        
        <div class="profile-container">
            <div class="profile-card">
                <div class="profile-picture">
                    <%= user.getName().charAt(0) %>
                </div>
                
                <h2><%= user.getName() %></h2>
                
                <% if ("true".equals(googleLogin) || user.getGoogleId() != null) { %>
                    <span class="login-badge google-badge">🔐 Logged in with Google</span>
                <% } else { %>
                    <span class="login-badge email-badge">📧 Logged in with Email</span>
                <% } %>
                
                <div class="profile-info">
                    <div class="info-item">
                        <span class="info-label">User ID</span>
                        <span class="info-value">#<%= user.getId() %></span>
                    </div>
                    
                    <div class="info-item">
                        <span class="info-label">Full Name</span>
                        <span class="info-value"><%= user.getName() %></span>
                    </div>
                    
                    <div class="info-item">
                        <span class="info-label">Email Address</span>
                        <span class="info-value"><%= user.getEmail() %></span>
                    </div>
                    
                    <div class="info-item">
                        <span class="info-label">Account Type</span>
                        <span class="info-value">
                            <% if ("true".equals(googleLogin) || user.getGoogleId() != null) { %>
                                Google Account
                            <% } else { %>
                                Email Account
                            <% } %>
                        </span>
                    </div>
                    
                    <div class="info-item">
                        <span class="info-label">Member Since</span>
                        <span class="info-value">Today</span>
                    </div>
                    
                    <% if (user.getGoogleId() != null) { %>
                    <div class="info-item">
                        <span class="info-label">Google ID</span>
                        <span class="info-value" style="font-size: 12px;"><%= user.getGoogleId() %></span>
                    </div>
                    <% } %>
                </div>
                
                <div style="margin-top: 30px;">
                    <a href="dashboard.jsp" class="btn btn-back">← Back to Dashboard</a>
                    <button class="btn btn-edit" onclick="editProfile()">Edit Profile</button>
                </div>
                
                <div style="margin-top: 40px; padding: 20px; background: #f8f9fa; border-radius: 10px;">
                    <h3>Account Security</h3>
                    <p style="color: #666; margin: 10px 0;">Your account is secured with 
                        <% if ("true".equals(googleLogin) || user.getGoogleId() != null) { %>
                            Google's authentication system.
                        <% } else { %>
                            password protection.
                        <% } %>
                    </p>
                    
                    <% if (!"true".equals(googleLogin) && user.getGoogleId() == null) { %>
                    <a href="#" class="btn" style="background: #ed8936;">Change Password</a>
                    <% } %>
                    
                    <a href="#" class="btn" style="background: #38b2ac;">Connect Google Account</a>
                </div>
            </div>
        </div>
    </div>
    
    <script>
        function editProfile() {
            let newName = prompt("Enter new name:", "<%= user.getName() %>");
            let newEmail = prompt("Enter new email:", "<%= user.getEmail() %>");
            
            if (newName && newEmail) {
                alert("Profile updated!\nName: " + newName + "\nEmail: " + newEmail);
                // In real app, submit to server
                // window.location.href = "update-profile?name=" + newName + "&email=" + newEmail;
            }
        }
    </script>
</body>
</html>