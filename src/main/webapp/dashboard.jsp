<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.aiinterview.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String username = user.getName();
    String userInitial = username.substring(0, 1).toUpperCase();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - NextHire</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --gradient-primary: linear-gradient(135deg, #E0D1FF 0%, #8C52FE 100%);
            --gradient-secondary: linear-gradient(135deg, #8C52FE 0%, #4A2B8F 100%);
            --gradient-card: linear-gradient(135deg, #ffffff 0%, #f8f9ff 100%);
            --gradient-button: linear-gradient(135deg, #E0D1FF 0%, #8C52FE 100%);
            --color-primary: #8C52FE;
            --color-primary-dark: #7A47E5;
            --color-light: #E0D1FF;
            --color-dark: #4A2B8F;
            --color-white: #ffffff;
            --light-bg: #f8f9ff;
            --text-dark: #000000;
            --text-gray: #333333;
            --border-light: #e9ecef;
            --success: #06d6a0;
            --success-dark: #05c090;
            --warning: #ffd166;
            --danger: #ef476f;
            --accent: #ff9e00;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Inter', sans-serif;
        }

        body {
            background: var(--light-bg);
            color: var(--text-dark);
            min-height: 100vh;
        }

        .container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 0 20px;
        }

        /* NAVBAR - MATCHING INDEX.JSP */
        .navbar {
            background: rgba(255, 255, 255, 0.9);
            padding: 18px 0;
            position: sticky;
            top: 0;
            z-index: 1000;
            backdrop-filter: blur(10px);
            border-bottom: 1px solid rgba(0, 0, 0, 0.1);
        }

        .nav-container {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .nav-brand {
            display: flex;
            align-items: center;
            gap: 12px;
            font-size: 24px;
            font-weight: 700;
            text-decoration: none;
            color: var(--text-dark);
        }

        .logo-icon {
            width: 42px;
            height: 42px;
            background: var(--gradient-primary);
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
        }

        .nav-menu {
            display: flex;
            gap: 20px;
        }

        .nav-link {
            color: var(--text-dark);
            text-decoration: none;
            padding: 10px 20px;
            border-radius: 8px;
            transition: all 0.3s;
            display: flex;
            align-items: center;
            gap: 8px;
            font-weight: 500;
        }

        .nav-link:hover {
            background: var(--gradient-primary);
            color: white;
            transform: translateY(-2px);
        }

        .nav-link.active {
            background: var(--gradient-primary);
            color: white;
            box-shadow: 0 4px 12px rgba(140, 82, 254, 0.2);
        }

        /* USER PROFILE */
        .user-profile-dropdown {
            position: relative;
            display: inline-block;
        }

        .user-avatar {
            width: 40px;
            height: 40px;
            background: var(--gradient-primary);
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 600;
            font-size: 18px;
            cursor: pointer;
            transition: all 0.3s;
            border: 2px solid rgba(255, 255, 255, 0.8);
            box-shadow: 0 4px 8px rgba(140, 82, 254, 0.2);
        }

        .user-avatar:hover {
            transform: scale(1.1);
            box-shadow: 0 6px 15px rgba(140, 82, 254, 0.3);
        }

        /* MAIN CONTENT */
        .main-content {
            padding: 40px 0;
        }

        /* PAGE HEADER */
        .page-header {
            text-align: center;
            margin-bottom: 40px;
            padding: 30px;
            background: var(--color-white);
            border-radius: 20px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.05);
            border: 1px solid var(--border-light);
        }

        .page-title {
            font-size: 42px;
            font-weight: 700;
            margin-bottom: 15px;
            background: var(--gradient-primary);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .page-subtitle {
            color: var(--text-gray);
            font-size: 18px;
            max-width: 600px;
            margin: 0 auto;
            line-height: 1.6;
        }

        /* DASHBOARD GRID */
        .dashboard-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 30px;
            margin-bottom: 40px;
        }

        /* STATS CARD */
        .stats-card {
            background: var(--color-white);
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.05);
            border: 1px solid var(--border-light);
            position: relative;
            overflow: hidden;
        }

        .stats-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 4px;
            background: var(--gradient-primary);
            border-radius: 20px 20px 0 0;
        }

        .card-title {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 25px;
            color: var(--color-primary);
            font-size: 20px;
            font-weight: 600;
        }

        /* STATS GRID */
        .stats-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 25px;
            margin-bottom: 40px;
        }

        .stat-item {
            background: var(--color-white);
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.05);
            border: 1px solid var(--border-light);
            transition: all 0.3s;
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .stat-item:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        }

        .stat-icon {
            width: 60px;
            height: 60px;
            background: var(--gradient-primary);
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 24px;
        }

        .stat-content {
            flex: 1;
        }

        .stat-value {
            font-size: 32px;
            font-weight: 700;
            color: var(--text-dark);
            margin-bottom: 5px;
        }

        .stat-label {
            color: var(--text-gray);
            font-size: 14px;
        }

        /* PROGRESS SECTION */
        .progress-section {
            background: var(--color-white);
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.05);
            border: 1px solid var(--border-light);
            margin-bottom: 40px;
        }

        .progress-item {
            margin-bottom: 25px;
        }

        .progress-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 10px;
        }

        .progress-title {
            font-weight: 600;
            color: var(--text-dark);
        }

        .progress-percent {
            font-weight: 600;
            color: var(--color-primary);
        }

        .progress-bar {
            height: 10px;
            background: var(--light-bg);
            border-radius: 5px;
            overflow: hidden;
        }

        .progress-fill {
            height: 100%;
            background: var(--gradient-primary);
            border-radius: 5px;
            width: 0;
            transition: width 1s ease-in-out;
        }

        /* MODULE CARDS */
        .module-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 30px;
            margin-bottom: 40px;
        }

        .module-card {
            background: var(--color-white);
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.05);
            border: 1px solid var(--border-light);
            transition: all 0.3s;
            position: relative;
            overflow: hidden;
        }

        .module-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        }

        .module-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 4px;
            background: var(--gradient-primary);
            border-radius: 20px 20px 0 0;
        }

        .module-header {
            display: flex;
            align-items: center;
            gap: 15px;
            margin-bottom: 20px;
        }

        .module-icon {
            width: 60px;
            height: 60px;
            background: var(--gradient-primary);
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 24px;
        }

        .module-title {
            font-size: 20px;
            font-weight: 600;
            color: var(--text-dark);
        }

        .module-description {
            color: var(--text-gray);
            line-height: 1.6;
            margin-bottom: 25px;
        }

        /* BUTTONS */
        .btn {
            padding: 12px 24px;
            border: none;
            border-radius: 10px;
            font-weight: 600;
            font-size: 16px;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            gap: 10px;
            transition: all 0.3s;
            text-decoration: none;
        }

        .btn-primary {
            background: var(--gradient-button);
            color: white;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 15px rgba(140, 82, 254, 0.3);
        }

        /* SYSTEM STATUS */
        .system-status {
            background: var(--color-white);
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.05);
            border: 1px solid var(--border-light);
        }

        .status-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-top: 20px;
        }

        .status-item {
            display: flex;
            align-items: center;
            gap: 15px;
            padding: 15px;
            background: var(--light-bg);
            border-radius: 10px;
            border: 1px solid var(--border-light);
        }

        .status-dot {
            width: 12px;
            height: 12px;
            border-radius: 50%;
        }

        .status-dot.online {
            background: var(--success);
        }

        .status-dot.warning {
            background: var(--warning);
        }

        .status-text {
            color: var(--text-dark);
            font-weight: 500;
        }

        /* FOOTER */
        .footer {
            background: #4A2B8F;
            padding: 40px 0 20px;
            margin-top: 60px;
            color: white;
            border-radius: 30px 30px 0 0;
        }

        .footer-content {
            display: flex;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 30px;
            margin-bottom: 30px;
        }

        .footer-bottom {
            text-align: center;
            color: rgba(255, 255, 255, 0.7);
            padding-top: 20px;
            border-top: 1px solid rgba(255, 255, 255, 0.2);
        }

        /* RESPONSIVE DESIGN */
        @media (max-width: 768px) {
            .page-title {
                font-size: 32px;
            }
            
            .dashboard-grid {
                grid-template-columns: 1fr;
            }
            
            .module-grid {
                grid-template-columns: 1fr;
            }
            
            .stats-container {
                grid-template-columns: 1fr;
            }
            
            .nav-menu {
                display: none;
            }
            
            .status-grid {
                grid-template-columns: 1fr;
            }
        }

        /* NOTIFICATION BADGE */
        .notification-badge {
            position: absolute;
            top: -5px;
            right: -5px;
            background: var(--danger);
            color: white;
            border-radius: 50%;
            width: 20px;
            height: 20px;
            font-size: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 600;
        }

        /* USER INFO BADGES */
        .user-info-badges {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            margin-top: 20px;
            justify-content: center;
        }

        .user-badge {
            background: rgba(140, 82, 254, 0.1);
            color: var(--color-primary);
            padding: 8px 16px;
            border-radius: 20px;
            font-size: 14px;
            font-weight: 500;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        /* ANIMATIONS */
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .stat-item, .module-card, .stats-card {
            animation: fadeInUp 0.5s ease-out;
        }
    </style>
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar">
        <div class="container nav-container">
            <a href="index.jsp" class="nav-brand">
                <div class="logo-icon">
                    <i class="fas fa-brain"></i>
                </div>
                NextHire
            </a>
            
            <div class="nav-menu">
                <a href="index.jsp" class="nav-link">
                    <i class="fas fa-home"></i> Home
                </a>
                <a href="mcq.jsp" class="nav-link">
                    <i class="fas fa-question-circle"></i> MCQ
                </a>
                <a href="hr.jsp" class="nav-link">
                    <i class="fas fa-handshake"></i> HR
                </a>
                <a href="coding.jsp" class="nav-link">
                    <i class="fas fa-code"></i> Coding
                </a>
                <a href="notes.jsp" class="nav-link">
                    <i class="fas fa-sticky-note"></i> Notes
                </a>
                <a href="dashboard.jsp" class="nav-link active">
                    <i class="fas fa-dashboard"></i> Dashboard
                </a>
            </div>
            
            <!-- User Profile -->
            <div class="user-profile-dropdown">
                <div class="user-avatar">
                    <%= userInitial %>
                </div>
            </div>
        </div>
    </nav>

    <!-- Main Content -->
    <div class="main-content">
        <div class="container">
            <!-- Page Header -->
            <div class="page-header">
                <h1 class="page-title" >Welcome, <%= username %>!</h1>
                <p class="page-subtitle">
                    Track your progress, view your performance, and continue your interview preparation journey.
                </p>
                
                <div class="user-info-badges">
                    <div class="user-badge">
                        <i class="fas fa-user-circle"></i> User ID: <%= user.getId() %>
                    </div>
                    <div class="user-badge">
                        <i class="fas fa-envelope"></i> <%= user.getEmail() %>
                    </div>
                </div>
            </div>

            <!-- Stats Overview -->
            <div class="stats-container">
                <div class="stat-item">
                    <div class="stat-icon">
                        <i class="fas fa-check-circle"></i>
                    </div>
                    <div class="stat-content">
                        <div class="stat-value">12</div>
                        <div class="stat-label">Completed Practices</div>
                    </div>
                </div>
                
                <div class="stat-item">
                    <div class="stat-icon">
                        <i class="fas fa-chart-line"></i>
                    </div>
                    <div class="stat-content">
                        <div class="stat-value">85%</div>
                        <div class="stat-label">Average Score</div>
                    </div>
                </div>
                
                <div class="stat-item">
                    <div class="stat-icon">
                        <i class="fas fa-clock"></i>
                    </div>
                    <div class="stat-content">
                        <div class="stat-value">8h 42m</div>
                        <div class="stat-label">Time Spent</div>
                    </div>
                </div>
                
                <div class="stat-item">
                    <div class="stat-icon">
                        <i class="fas fa-trophy"></i>
                    </div>
                    <div class="stat-content">
                        <div class="stat-value">7 days</div>
                        <div class="stat-label">Current Streak</div>
                    </div>
                </div>
            </div>

            <!-- Progress Overview -->
            <div class="progress-section">
                <div class="card-title">
                    <i class="fas fa-tasks"></i> Your Progress Overview
                </div>
                
                <div class="progress-item">
                    <div class="progress-header">
                        <span class="progress-title">MCQ Practice</span>
                        <span class="progress-percent">75%</span>
                    </div>
                    <div class="progress-bar">
                        <div class="progress-fill" style="width: 75%"></div>
                    </div>
                </div>
                
                <div class="progress-item">
                    <div class="progress-header">
                        <span class="progress-title">HR Interview</span>
                        <span class="progress-percent">60%</span>
                    </div>
                    <div class="progress-bar">
                        <div class="progress-fill" style="width: 60%"></div>
                    </div>
                </div>
                
                <div class="progress-item">
                    <div class="progress-header">
                        <span class="progress-title">Coding Practice</span>
                        <span class="progress-percent">45%</span>
                    </div>
                    <div class="progress-bar">
                        <div class="progress-fill" style="width: 45%"></div>
                    </div>
                </div>
            </div>

            <!-- Practice Modules -->
            <div class="module-grid">
                <div class="module-card">
                    <div class="module-header">
                        <div class="module-icon">
                            <i class="fas fa-question-circle"></i>
                        </div>
                        <div>
                            <div class="module-title">MCQ Practice</div>
                            <div style="position: relative; display: inline-block;">
                                <span class="notification-badge">3</span>
                            </div>
                        </div>
                    </div>
                    <div class="module-description">
                        Test your technical knowledge with multiple-choice questions across various domains.
                    </div>
                    <div class="progress-item">
                        <div class="progress-header">
                            <span>Completion</span>
                            <span>75%</span>
                        </div>
                        <div class="progress-bar">
                            <div class="progress-fill" style="width: 75%"></div>
                        </div>
                    </div>
                    <a href="mcq.jsp" class="btn btn-primary">
                        <i class="fas fa-play-circle"></i> Start Practice
                    </a>
                </div>
                
                <div class="module-card">
                    <div class="module-header">
                        <div class="module-icon">
                            <i class="fas fa-handshake"></i>
                        </div>
                        <div class="module-title">HR Interview</div>
                    </div>
                    <div class="module-description">
                        Practice commonly asked HR questions and improve your communication skills.
                    </div>
                    <div class="progress-item">
                        <div class="progress-header">
                            <span>Completion</span>
                            <span>60%</span>
                        </div>
                        <div class="progress-bar">
                            <div class="progress-fill" style="width: 60%"></div>
                        </div>
                    </div>
                    <a href="hr.jsp" class="btn btn-primary">
                        <i class="fas fa-play-circle"></i> Start Practice
                    </a>
                </div>
                
                <div class="module-card">
                    <div class="module-header">
                        <div class="module-icon">
                            <i class="fas fa-code"></i>
                        </div>
                        <div>
                            <div class="module-title">Coding Practice</div>
                            <div style="position: relative; display: inline-block;">
                                <span class="notification-badge">5</span>
                            </div>
                        </div>
                    </div>
                    <div class="module-description">
                        Solve coding problems in multiple languages with real-time feedback.
                    </div>
                    <div class="progress-item">
                        <div class="progress-header">
                            <span>Completion</span>
                            <span>45%</span>
                        </div>
                        <div class="progress-bar">
                            <div class="progress-fill" style="width: 45%"></div>
                        </div>
                    </div>
                    <a href="coding.jsp" class="btn btn-primary">
                        <i class="fas fa-play-circle"></i> Start Practice
                    </a>
                </div>
                
                <div class="module-card">
                    <div class="module-header">
                        <div class="module-icon">
                            <i class="fas fa-sticky-note"></i>
                        </div>
                        <div class="module-title">My Notes</div>
                    </div>
                    <div class="module-description">
                        View and manage your interview notes and important points for revision.
                    </div>
                    <div style="margin: 20px 0;">
                        <div style="display: flex; align-items: center; gap: 10px; margin-bottom: 10px;">
                            <i class="fas fa-file-alt" style="color: var(--color-primary);"></i>
                            <span>12 notes created</span>
                        </div>
                        <div style="display: flex; align-items: center; gap: 10px;">
                            <i class="fas fa-tags" style="color: var(--accent);"></i>
                            <span>5 categories</span>
                        </div>
                    </div>
                    <a href="notes.jsp" class="btn btn-primary">
                        <i class="fas fa-eye"></i> View Notes
                    </a>
                </div>
            </div>

            <!-- System Status -->
            <div class="system-status">
                <div class="card-title">
                    <i class="fas fa-server"></i> System Status
                </div>
                
                <div class="status-grid">
                    <div class="status-item">
                        <div class="status-dot online"></div>
                        <div class="status-text">MySQL Database: <strong>Connected</strong></div>
                    </div>
                    
                    <div class="status-item">
                        <div class="status-dot online"></div>
                        <div class="status-text">CRUD Operations: <strong>Working</strong></div>
                    </div>
                    
                    <div class="status-item">
                        <div class="status-dot online"></div>
                        <div class="status-text">
                            Session Active: <strong><%= session.getId().substring(0, 10) %>...</strong>
                        </div>
                    </div>
                    
                    <div class="status-item">
                        <div class="status-dot online"></div>
                        <div class="status-text">Server Uptime: <strong>99.8%</strong></div>
                    </div>
                    
                    <div class="status-item">
                        <div class="status-dot warning"></div>
                        <div class="status-text">Storage: <strong>78% used</strong></div>
                    </div>
                    
                    <div class="status-item">
                        <div class="status-dot online"></div>
                        <div class="status-text">Last Backup: <strong>Today, 02:00 AM</strong></div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Footer -->
    <footer class="footer">
        <div class="container">
            <div class="footer-content">
                <div>
                    <h3 style="color: white; margin-bottom: 15px;">NextHire</h3>
                    <p style="color: rgba(255, 255, 255, 0.8);">
                        Your intelligent companion for interview preparation.
                    </p>
                </div>
                <div>
                    <a href="index.jsp" style="color: white; text-decoration: none; display: block; margin-bottom: 10px;">
                        <i class="fas fa-home"></i> Home
                    </a>
                    <a href="mcq.jsp" style="color: white; text-decoration: none; display: block; margin-bottom: 10px;">
                        <i class="fas fa-question-circle"></i> MCQ Practice
                    </a>
                    <a href="hr.jsp" style="color: white; text-decoration: none; display: block; margin-bottom: 10px;">
                        <i class="fas fa-handshake"></i> HR Interview
                    </a>
                    <a href="coding.jsp" style="color: white; text-decoration: none; display: block;">
                        <i class="fas fa-code"></i> Coding Practice
                    </a>
                </div>
            </div>
            <div class="footer-bottom">
                <p>&copy; 2024 NextHire. All rights reserved.</p>
            </div>
        </div>
    </footer>

    <script>
        // Initialize on page load
        document.addEventListener('DOMContentLoaded', function() {
            // Animate progress bars
            setTimeout(function() {
                const progressBars = document.querySelectorAll('.progress-fill');
                progressBars.forEach(function(bar) {
                    const width = bar.style.width;
                    bar.style.width = '0';
                    setTimeout(function() {
                        bar.style.width = width;
                    }, 300);
                });
            }, 500);
            
            // Animate stat numbers
            const statValues = document.querySelectorAll('.stat-value');
            statValues.forEach(function(valueElement) {
                const originalText = valueElement.textContent;
                valueElement.textContent = '0';
                
                let targetValue = 0;
                if (originalText.includes('%')) {
                    targetValue = parseInt(originalText);
                } else if (originalText.includes('h')) {
                    targetValue = parseInt(originalText.split('h')[0]);
                } else {
                    targetValue = parseInt(originalText);
                }
                
                if (!isNaN(targetValue)) {
                    let currentValue = 0;
                    const increment = targetValue / 50;
                    const timer = setInterval(function() {
                        currentValue += increment;
                        if (currentValue >= targetValue) {
                            currentValue = targetValue;
                            clearInterval(timer);
                        }
                        
                        if (originalText.includes('%')) {
                            valueElement.textContent = Math.round(currentValue) + '%';
                        } else if (originalText.includes('h')) {
                            valueElement.textContent = Math.round(currentValue) + 'h 42m';
                        } else {
                            valueElement.textContent = Math.round(currentValue);
                        }
                    }, 30);
                }
            });
            
            // Card hover effects
            document.querySelectorAll('.module-card, .stat-item').forEach(function(card) {
                card.addEventListener('mouseenter', function() {
                    this.style.boxShadow = '0 15px 30px rgba(0, 0, 0, 0.1)';
                });
                
                card.addEventListener('mouseleave', function() {
                    this.style.boxShadow = '0 5px 20px rgba(0, 0, 0, 0.05)';
                });
            });
            
            // Update session ID with random characters
            setInterval(function() {
                const sessionElements = document.querySelectorAll('.status-item');
                if (sessionElements.length > 0) {
                    const sessionId = '<%= session.getId().substring(0, 10) %>';
                    const randomChars = Math.random().toString(36).substring(2, 6);
                    sessionElements[2].querySelector('.status-text').innerHTML = 
                        'Session Active: <strong>' + sessionId + randomChars + '...</strong>';
                }
            }, 10000);
        });
        
        // Auto-update time spent counter
        function updateTimeSpent() {
            const timeElement = document.querySelector('.stat-item:nth-child(3) .stat-value');
            if (timeElement) {
                let timeText = timeElement.textContent;
                if (timeText.includes('h')) {
                    let hours = parseInt(timeText.split('h')[0]);
                    let minutes = parseInt(timeText.split('h')[1].split('m')[0]);
                    
                    minutes += 1;
                    if (minutes >= 60) {
                        hours += 1;
                        minutes = 0;
                    }
                    
                    timeElement.textContent = hours + 'h ' + minutes + 'm';
                }
            }
        }
        
        // Update time every minute
        setInterval(updateTimeSpent, 60000);
    </script>
</body>
</html>