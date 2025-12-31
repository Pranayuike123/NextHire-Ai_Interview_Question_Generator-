<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.aiinterview.model.User" %>
<%
    // Check if user is logged in
    User user = (User) session.getAttribute("user");
    boolean isLoggedIn = (user != null);
    String username = null;
    String userInitial = null;
    
    if (isLoggedIn) {
        username = user.getName();
        userInitial = username.substring(0, 1).toUpperCase();
    }
    
    // If user comes from login with job role
    String jobRole = request.getParameter("role");
    if (jobRole != null && isLoggedIn) {
        session.setAttribute("currentJobRole", jobRole);
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>NextHire</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        /* UPDATED COLOR THEME */
        :root {
            --gradient-primary: linear-gradient(135deg, #E0D1FF 0%, #8C52FE 100%);
            --gradient-secondary: linear-gradient(135deg, #8C52FE 0%, #4A2B8F 100%);
            --gradient-card: linear-gradient(135deg, #ffffff 0%, #f8f9ff 100%);
            --gradient-button: linear-gradient(135deg, #E0D1FF 0%, #8C52FE 100%);
            --gradient-left: #F4C1D7;
    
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
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
        }

        /* NAVBAR - TRANSPARENT WITH BLACK TEXT */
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

        /* MOBILE MENU BUTTON */
        .mobile-menu-btn {
            display: none;
            background: var(--gradient-primary);
            color: white;
            border: none;
            width: 45px;
            height: 45px;
            border-radius: 8px;
            font-size: 20px;
            cursor: pointer;
            align-items: center;
            justify-content: center;
            transition: all 0.3s;
        }

        .mobile-menu-btn:hover {
            transform: scale(1.05);
        }

        /* USER PROFILE DROPDOWN */
        .auth-buttons {
            display: flex;
            gap: 15px;
            align-items: center;
        }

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

        .dropdown-content {
            display: none;
            position: absolute;
            right: 0;
            top: 50px;
            background: rgba(255, 255, 255, 0.95);
            min-width: 280px;
            border-radius: 12px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.1);
            border: 1px solid var(--border-light);
            z-index: 1000;
            overflow: hidden;
            backdrop-filter: blur(10px);
        }

        .user-profile-dropdown:hover .dropdown-content {
            display: block;
            animation: fadeIn 0.3s ease;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .user-info {
            padding: 20px;
            background: var(--gradient-primary);
            display: flex;
            align-items: center;
            gap: 15px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }

        .user-avatar-large {
            width: 60px;
            height: 60px;
            background: white;
            color: var(--color-primary);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 700;
            font-size: 24px;
            border: 3px solid white;
        }

        .user-details h4 {
            color: white;
            margin-bottom: 5px;
            font-size: 16px;
        }

        .user-details p {
            color: rgba(255, 255, 255, 0.9);
            font-size: 14px;
        }

        .dropdown-item {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 15px 20px;
            color: var(--text-dark);
            text-decoration: none;
            transition: all 0.3s;
            border-bottom: 1px solid var(--border-light);
        }

        .dropdown-item:hover {
            background: var(--light-bg);
            color: var(--color-primary);
            padding-left: 25px;
        }

        .dropdown-item.logout {
            color: #ef476f;
        }

        .dropdown-divider {
            height: 1px;
            background: var(--border-light);
            margin: 5px 0;
        }

        .btn-login {
            background: transparent;
            color: var(--color-primary);
            border: 2px solid var(--color-primary);
            padding: 10px 24px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s;
        }

        .btn-login:hover {
            background: var(--color-primary);
            color: white;
        }

        .btn-register {
            background: var(--gradient-primary);
            color: white;
            border: none;
            padding: 10px 24px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s;
            box-shadow: 0 4px 12px rgba(140, 82, 254, 0.2);
        }

        .btn-register:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 15px rgba(140, 82, 254, 0.3);
        }

        /* HERO SECTION - FIXED BACKGROUND IMAGE */
        .hero-section {
            padding: 80px 0 40px;
            text-align: center;
            background: linear-gradient(rgba(255, 255, 255, 0.8), rgba(255, 255, 255, 0.8)), 
                        url('images/backgraound.png');
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            border-radius: 0 0 30px 30px;
            margin-bottom: 40px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05);
            position: relative;
            min-height: 600px;
            display: flex;
            align-items: center;
        }

        .hero-container {
            width: 100%;
            position: relative;
            z-index: 1;
        }

        .hero-title {
            font-size: 56px;
            font-weight: 800;
            margin-bottom: 20px;
            color: var(--color-dark);
            position: relative;
            display: inline-block;
        }

        .hero-title::after {
            content: '';
            position: absolute;
            bottom: -10px;
            left: 50%;
            transform: translateX(-50%);
            width: 100px;
            height: 4px;
            background: var(--gradient-primary);
            border-radius: 2px;
        }

        .hero-subtitle {
            color: var(--text-gray);
            font-size: 18px;
            max-width: 700px;
            margin: 30px auto 50px;
            line-height: 1.6;
        }

        /* JOB INPUT SECTION */
        .job-input-section {
            background: var(--white);
            border-radius: 16px;
            padding: 40px;
            max-width: 800px;
            margin: 0 auto 40px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
            border: 1px solid var(--border-light);
            position: relative;
            overflow: hidden;
        }

        .job-input-section::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 4px;
            background: var(--gradient-primary);
        }

        .input-label {
            color: var(--text-dark);
            font-size: 20px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
            font-weight: 600;
        }

        .input-label i {
            background: var(--gradient-primary);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .input-group {
            display: flex;
            gap: 15px;
            margin-bottom: 25px;
        }

        .job-input {
            flex: 1;
            padding: 18px 24px;
            background: var(--light-bg);
            border: 2px solid var(--border-light);
            border-radius: 10px;
            color: var(--text-dark);
            font-size: 16px;
            transition: all 0.3s;
        }

        .job-input:focus {
            outline: none;
            border-color: var(--color-primary);
            box-shadow: 0 0 0 3px rgba(140, 82, 254, 0.1);
        }

        /* ACTIVE BADGE */
        .active-badge {
            background: var(--gradient-primary);
            color: white;
            padding: 12px 24px;
            border-radius: 25px;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 8px;
            box-shadow: 0 4px 12px rgba(140, 82, 254, 0.2);
            transition: all 0.3s;
        }

        .active-badge.active {
            background: var(--success);
            box-shadow: 0 4px 12px rgba(6, 214, 160, 0.3);
        }

        .active-badge.active i {
            animation: pulse 1.5s infinite;
        }

        @keyframes pulse {
            0% { transform: scale(1); }
            50% { transform: scale(1.2); }
            100% { transform: scale(1); }
        }

        /* GENERATE BUTTON */
        .btn-generate {
            background: var(--gradient-button);
            color: white;
            border: none;
            padding: 18px 40px;
            border-radius: 10px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            display: flex;
            align-items: center;
            gap: 12px;
            margin: 0 auto;
            transition: all 0.3s;
            box-shadow: 0 4px 15px rgba(140, 82, 254, 0.3);
        }

        .btn-generate:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(140, 82, 254, 0.4);
        }

        .btn-generate:disabled {
            opacity: 0.7;
            cursor: not-allowed;
            transform: none;
        }

        /* QUICK SUGGESTIONS */
        .suggestions {
            margin-bottom: 40px;
        }

        .suggestions-label {
            color: var(--text-gray);
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 2px;
            margin-bottom: 20px;
            text-align: center;
        }

        .suggestion-tags {
            display: flex;
            gap: 15px;
            justify-content: center;
            flex-wrap: wrap;
        }

        .tag {
            background: var(--white);
            color: var(--color-primary);
            padding: 12px 24px;
            border-radius: 10px;
            border: 2px solid var(--border-light);
            cursor: pointer;
            transition: all 0.3s;
            font-weight: 500;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.05);
        }

        .tag:hover {
            background: var(--gradient-primary);
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 6px 15px rgba(140, 82, 254, 0.2);
            border-color: transparent;
        }

        /* PREPARATION MODULES */
        .options-section {
            padding: 60px 0;
            background: var(--white);
            border-radius: 30px;
            margin: 40px 0;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05);
        }

        .section-header {
            text-align: center;
            margin-bottom: 50px;
        }

        .section-title {
            font-size: 42px;
            font-weight: 700;
            margin-bottom: 15px;
            color: var(--color-dark);
        }

        .section-subtitle {
            color: var(--text-gray);
            font-size: 18px;
            max-width: 600px;
            margin: 0 auto;
            line-height: 1.6;
        }

        .options-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 25px;
        }

        .option-card {
            background: var(--gradient-card);
            border-radius: 15px;
            padding: 30px;
            text-align: center;
            text-decoration: none;
            color: inherit;
            border: 1px solid var(--border-light);
            transition: all 0.3s;
            position: relative;
            overflow: hidden;
        }

        .option-card:hover {
            border-color: var(--color-primary);
            transform: translateY(-10px);
            box-shadow: 0 15px 30px rgba(0, 0, 0, 0.1);
        }

        .option-card::after {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 4px;
            background: var(--gradient-primary);
        }

        .option-icon {
            width: 70px;
            height: 70px;
            background: var(--gradient-primary);
            color: white;
            border-radius: 15px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 25px;
            font-size: 28px;
        }

        .option-title {
            font-size: 22px;
            margin-bottom: 15px;
            color: var(--text-dark);
            font-weight: 600;
        }

        .option-description {
            color: var(--text-gray);
            font-size: 14px;
            line-height: 1.6;
            margin-bottom: 20px;
        }

        .option-stats {
            display: flex;
            justify-content: center;
            gap: 20px;
            color: var(--text-gray);
            font-size: 12px;
            border-top: 1px solid var(--border-light);
            padding-top: 15px;
        }

        /* BUSINESS SOLUTIONS SECTION */
        .business-solutions {
            padding: 60px 0;
            background: var(--light-bg);
            border-radius: 30px;
            margin: 40px 0;
            position: relative;
            overflow: hidden;
        }

        .solutions-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 30px;
            max-width: 1000px;
            margin: 0 auto;
        }

        .solution-card {
            background: var(--white);
            border-radius: 15px;
            padding: 30px;
            transition: all 0.3s;
            border: 1px solid var(--border-light);
            position: relative;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
        }

        .solution-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
        }

        .solution-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 4px;
            height: 100%;
            background: var(--gradient-primary);
        }

        .solution-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 20px;
        }

        .solution-title {
            font-size: 22px;
            font-weight: 600;
            color: var(--text-dark);
        }

        .learn-more {
            color: var(--color-primary);
            text-decoration: none;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 5px;
            transition: all 0.3s;
        }

        .learn-more:hover {
            gap: 10px;
            color: var(--color-dark);
        }

        .solution-description {
            color: var(--text-gray);
            line-height: 1.6;
            margin-bottom: 20px;
        }

        /* PLATFORM STATISTICS SECTION */
        .platform-stats-section {
            padding: 60px 0;
            background: var(--gradient-primary);
            border-radius: 30px;
            margin: 40px 0;
            color: white;
        }

        .stats-content {
            text-align: center;
            max-width: 800px;
            margin: 0 auto;
        }

        .stats-title {
            font-size: 36px;
            margin-bottom: 20px;
            color: var(--color-dark);
        }

        .stats-subtitle {
            color: var(--text-gray);
            font-size: 18px;
            margin-bottom: 40px;
            max-width: 600px;
            margin-left: auto;
            margin-right: auto;
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 30px;
            margin-top: 40px;
        }

        .stat-card {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            border-radius: 15px;
            padding: 30px;
            border: 1px solid rgba(255, 255, 255, 0.2);
            transition: all 0.3s;
        }

        .stat-card:hover {
            transform: translateY(-5px);
            background: rgba(255, 255, 255, 0.15);
        }

        .stat-value {
            font-size: 42px;
            font-weight: 700;
            margin-bottom: 10px;
            color: white;
        }

        .stat-label {
            font-size: 16px;
            opacity: 0.9;
        }

        /* FOOTER - UPDATED COLOR */
        .footer {
            background: #4A2B8F; /* Changed to #4A2B8F */
            padding: 50px 0 20px;
            margin-top: 40px;
            color: white;
        }

        .footer-content {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 40px;
            margin-bottom: 40px;
        }

        .footer-section h3 {
            color: white;
            margin-bottom: 20px;
            font-size: 20px;
            font-weight: 600;
        }

        .footer-links {
            list-style: none;
        }

        .footer-links li {
            margin-bottom: 12px;
        }

        .footer-links a {
            color: rgba(255, 255, 255, 0.8);
            text-decoration: none;
            transition: color 0.3s;
        }

        .footer-links a:hover {
            color: #E0D1FF;
        }

        .footer-bottom {
            text-align: center;
            color: rgba(255, 255, 255, 0.7);
            font-size: 14px;
            padding-top: 20px;
            border-top: 1px solid rgba(255, 255, 255, 0.2);
        }

        /* RESPONSIVE DESIGN */
        @media (max-width: 1024px) {
            .options-grid {
                grid-template-columns: repeat(2, 1fr);
            }
            .footer-content {
                grid-template-columns: repeat(2, 1fr);
            }
            .solutions-grid {
                grid-template-columns: 1fr;
            }
            .stats-grid {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media (max-width: 768px) {
            /* MOBILE MENU */
            .mobile-menu-btn {
                display: flex;
            }

            .nav-menu {
                display: none;
                position: absolute;
                top: 100%;
                left: 0;
                right: 0;
                background: rgba(255, 255, 255, 0.95);
                backdrop-filter: blur(10px);
                flex-direction: column;
                padding: 20px;
                box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
                border-radius: 0 0 15px 15px;
                z-index: 999;
            }

            .nav-menu.active {
                display: flex;
            }

            .nav-link {
                padding: 15px 20px;
                border-radius: 8px;
                margin: 5px 0;
            }

            .nav-container {
                position: relative;
            }

            .auth-buttons {
                display: none;
                position: absolute;
                top: 100%;
                right: 20px;
                background: rgba(255, 255, 255, 0.95);
                padding: 15px;
                border-radius: 0 0 15px 15px;
                box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
                flex-direction: column;
                width: 200px;
            }

            .auth-buttons.active {
                display: flex;
            }

            /* OTHER RESPONSIVE STYLES */
            .options-grid {
                grid-template-columns: 1fr;
            }
            
            .input-group {
                flex-direction: column;
            }
            
            .footer-content {
                grid-template-columns: 1fr;
            }
            
            .hero-title {
                font-size: 36px;
            }
            
            .section-title {
                font-size: 32px;
            }
            
            .stats-title {
                font-size: 32px;
            }
            
            .stats-grid {
                grid-template-columns: 1fr;
            }
            
            .hero-section {
                min-height: 500px;
                padding: 60px 0 30px;
            }
            
            .job-input-section {
                padding: 25px;
                margin: 20px auto;
            }
            
            .btn-generate {
                padding: 15px 30px;
                width: 100%;
            }
            
            .active-badge {
                padding: 10px 20px;
                margin-top: 10px;
                width: 100%;
                justify-content: center;
            }
            
            .dropdown-content {
                position: fixed;
                top: 80px;
                right: 20px;
                left: 20px;
                max-width: calc(100% - 40px);
            }
        }

        @media (max-width: 480px) {
            .hero-title {
                font-size: 28px;
            }
            
            .hero-subtitle {
                font-size: 16px;
                margin: 20px auto 30px;
            }
            
            .section-title {
                font-size: 26px;
            }
            
            .option-card {
                padding: 20px;
            }
            
            .solution-card {
                padding: 20px;
            }
            
            .stat-value {
                font-size: 36px;
            }
            
            .hero-section {
                min-height: 400px;
            }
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
            
            <!-- Mobile Menu Button -->
            <button class="mobile-menu-btn" id="mobileMenuBtn">
                <i class="fas fa-bars"></i>
            </button>
            
            <div class="nav-menu" id="navMenu">
                <a href="index.jsp" class="nav-link active">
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
            </div>
            
            <div class="auth-buttons" id="authButtons">
                <% if(isLoggedIn) { %>
                    <!-- User Profile Dropdown -->
                    <div class="user-profile-dropdown">
                        <div class="user-avatar" id="userAvatar">
                            <%= userInitial %>
                        </div>
                        <div class="dropdown-content">
                            <div class="user-info">
                                <div class="user-avatar-large">
                                    <%= userInitial %>
                                </div>
                                <div class="user-details">
                                    <h4><%= username %></h4>
                                    <p><%= user.getEmail() %></p>
                                </div>
                            </div>
                            <a href="dashboard.jsp" class="dropdown-item">
                                <i class="fas fa-tachometer-alt"></i> Dashboard
                            </a>
                            <a href="profile.jsp" class="dropdown-item">
                                <i class="fas fa-user"></i> My Profile
                            </a>
                            <a href="notes.jsp" class="dropdown-item">
                                <i class="fas fa-sticky-note"></i> My Notes
                            </a>
                            <div class="dropdown-divider"></div>
                            <a href="auth?action=logout" class="dropdown-item logout">
                                <i class="fas fa-sign-out-alt"></i> Logout
                            </a>
                        </div>
                    </div>
                <% } else { %>
                    <a href="login.jsp" class="btn-login">Login</a>
                    <a href="register.jsp" class="btn-register">Register</a>
                <% } %>
            </div>
        </div>
    </nav>

    <!-- Hero Section -->
    <div class="hero-section">
        <div class="container hero-container">
            <h1 class="hero-title">From Learning To Hiring</h1>
            <p class="hero-subtitle">
                Your intelligent companion for technical and HR interview preparation. 
                Practice with AI-generated questions, real-time coding, and personalized feedback.
            </p>
            
            <!-- Job Input Section -->
            <div class="job-input-section">
                <div class="input-label">
                    <i class="fas fa-bullseye"></i> Enter Job Role (e.g., Java Full Stack Developer)
                </div>
                <div class="input-group">
                    <input type="text" class="job-input" id="jobRole" 
                           placeholder="Enter your target job role...">
                    <div class="active-badge" id="activeBadge">
                        <i class="fas fa-circle"></i> Active
                    </div>
                </div>
                <button class="btn-generate" onclick="generateInterview()" id="generateBtn">
                    <i class="fas fa-bolt"></i> Generate Questions
                </button>
            </div>

            <!-- Quick Suggestions -->
            <div class="suggestions">
                <div class="suggestions-label">Try:</div>
                <div class="suggestion-tags">
                    <div class="tag" onclick="fillRole('Java Full Stack Developer')">
                        Java Full Stack Developer
                    </div>
                    <div class="tag" onclick="fillRole('React Engineer')">
                        React Engineer
                    </div>
                    <div class="tag" onclick="fillRole('Cloud Engineer')">
                        Cloud Engineer
                    </div>
                    <div class="tag" onclick="fillRole('Data Scientist')">
                        Data Scientist
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- FIRST SECTION: Preparation Modules -->
    <div class="options-section">
        <div class="container">
            <div class="section-header">
                <h2 class="section-title">Preparation Modules</h2>
                <p class="section-subtitle">Master every aspect of interview preparation with our comprehensive modules</p>
            </div>
            <div class="options-grid">
                <a href="mcq.jsp" class="option-card">
                    <div class="option-icon">
                        <i class="fas fa-question-circle"></i>
                    </div>
                    <h3 class="option-title">MCQ Practice</h3>
                    <p class="option-description">
                        Test your technical knowledge with AI-generated multiple choice questions across various domains.
                    </p>
                    <div class="option-stats">
                        <span><i class="fas fa-question"></i> 500+ Questions</span>
                        <span><i class="fas fa-bolt"></i> AI Generated</span>
                    </div>
                </a>

                <a href="hr.jsp" class="option-card">
                    <div class="option-icon">
                        <i class="fas fa-handshake"></i>
                    </div>
                    <h3 class="option-title">HR Interview</h3>
                    <p class="option-description">
                        Practice behavioral questions with AI feedback on communication skills and body language.
                    </p>
                    <div class="option-stats">
                        <span><i class="fas fa-comments"></i> 200+ Scenarios</span>
                        <span><i class="fas fa-chart-line"></i> Progress Tracking</span>
                    </div>
                </a>

                <a href="coding.jsp" class="option-card">
                    <div class="option-icon">
                        <i class="fas fa-code"></i>
                    </div>
                    <h3 class="option-title">Coding Practice</h3>
                    <p class="option-description">
                        Real-time coding environment with 300+ problems, multiple languages, and instant feedback.
                    </p>
                    <div class="option-stats">
                        <span><i class="fas fa-laptop-code"></i> Live Editor</span>
                        <span><i class="fas fa-check-circle"></i> Auto Grading</span>
                    </div>
                </a>

                <a href="notes.jsp" class="option-card">
                    <div class="option-icon">
                        <i class="fas fa-sticky-note"></i>
                    </div>
                    <h3 class="option-title">Smart Notes</h3>
                    <p class="option-description">
                        Save important points and interview tips with AI-powered organization and search.
                    </p>
                    <div class="option-stats">
                        <span><i class="fas fa-save"></i> Auto Save</span>
                        <span><i class="fas fa-search"></i> Smart Search</span>
                    </div>
                </a>
            </div>
        </div>
    </div>

    <!-- SECOND SECTION: Business Solutions -->
    <div class="business-solutions">
        <div class="container">
            <div class="section-header">
                <h2 class="section-title">Our Suite of Business Solutions</h2>
                <p class="section-subtitle">Comprehensive interview preparation tools for every organization</p>
            </div>
            
            <div class="solutions-grid">
                <div class="solution-card">
                    <div class="solution-header">
                        <h3 class="solution-title">For Platform Integration (API)</h3>
                        <a href="#" class="learn-more">More →</a>
                    </div>
                    <p class="solution-description">
                        Seamlessly add our live interview simulation to your product using API. 
                        Widget, SDK or LMS toolkit integration available.
                    </p>
                    <a href="#" class="learn-more">Learn More →</a>
                </div>
                
                <div class="solution-card">
                    <div class="solution-header">
                        <h3 class="solution-title">For Colleges and Universities</h3>
                        <a href="#" class="learn-more">More →</a>
                    </div>
                    <p class="solution-description">
                        Prepare your students for job/internship interviews, career fairs, 
                        and campus placements with our comprehensive platform.
                    </p>
                    <a href="#" class="learn-more">Learn More →</a>
                </div>
                
                <div class="solution-card">
                    <div class="solution-header">
                        <h3 class="solution-title">For Recruiters</h3>
                        <a href="#" class="learn-more">More →</a>
                    </div>
                    <p class="solution-description">
                        Connect with job seekers who go the extra mile in preparation. 
                        Access detailed performance analytics and reports.
                    </p>
                    <a href="#" class="learn-more">Learn More →</a>
                </div>
                
                <div class="solution-card">
                    <div class="solution-header">
                        <h3 class="solution-title">For Brand Partners</h3>
                        <a href="#" class="learn-more">More →</a>
                    </div>
                    <p class="solution-description">
                        Show your brand to 20%+ monthly users who are actively seeking 
                        their next job opportunity. Targeted brand placement.
                    </p>
                    <a href="#" class="learn-more">Learn More →</a>
                </div>
            </div>
        </div>
    </div>

    <!-- PLATFORM STATISTICS SECTION -->
    <div class="platform-stats-section">
        <div class="container">
            <div class="stats-content">
                <h2 class="stats-title">Platform Statistics</h2>
                <p class="stats-subtitle">
                    Join thousands of successful candidates who prepared with AI Interview Master
                </p>
                <div class="stats-grid">
                    <div class="stat-card">
                        <div class="stat-value">10,000+</div>
                        <div class="stat-label">Hours of Practice</div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-value">95%</div>
                        <div class="stat-label">Success Rate</div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-value">2,500+</div>
                        <div class="stat-label">Active Users</div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- FOOTER -->
    <footer class="footer"  style="background-color: #393E46">
        <div class="container">
            <div class="footer-content">
                <div class="footer-section">
                    <h3>NextHire</h3>
                    <p style="color: rgba(255, 255, 255, 0.8); margin-top: 15px;">
                        Professional interview preparation platform powered by AI.
                    </p>
                </div>
                
                <div class="footer-section">
                    <h3>Modules</h3>
                    <ul class="footer-links">
                        <li><a href="mcq.jsp">MCQ Practice</a></li>
                        <li><a href="hr.jsp">HR Interview</a></li>
                        <li><a href="coding.jsp">Coding Practice</a></li>
                        <li><a href="notes.jsp">Smart Notes</a></li>
                    </ul>
                </div>
                
                <div class="footer-section">
                    <h3>Account</h3>
                    <ul class="footer-links">
                        <% if(isLoggedIn) { %>
                            <li><a href="dashboard.jsp">Dashboard</a></li>
                            <li><a href="profile.jsp">Profile</a></li>
                            <li><a href="auth?action=logout">Logout</a></li>
                        <% } else { %>
                            <li><a href="login.jsp">Login</a></li>
                            <li><a href="register.jsp">Register</a></li>
                        <% } %>
                    </ul>
                </div>
                
                <div class="footer-section">
                    <h3>Contact</h3>
                    <ul class="footer-links">
                        <li><a href="pranayuike053@gmail.com">pranayuike053@gmail.com</a></li>
                        <li><a href="tel:+919529498958">+91 9529498958</a></li>
                        <li><a href="#">Pune, Maharashatra</a></li>
                    </ul>
                </div>
            </div>
            
            <div class="footer-bottom">
                <p>&copy; 2024 NextHire. All rights reserved.</p>
            </div>
        </div>
    </footer>

    <script>
        let isGenerated = false;
        let generationTimeout = null;

        // Mobile Menu Toggle
        const mobileMenuBtn = document.getElementById('mobileMenuBtn');
        const navMenu = document.getElementById('navMenu');
        const authButtons = document.getElementById('authButtons');

        mobileMenuBtn.addEventListener('click', function() {
            navMenu.classList.toggle('active');
            authButtons.classList.toggle('active');
            
            // Change icon
            const icon = this.querySelector('i');
            if (icon.classList.contains('fa-bars')) {
                icon.classList.remove('fa-bars');
                icon.classList.add('fa-times');
            } else {
                icon.classList.remove('fa-times');
                icon.classList.add('fa-bars');
            }
        });

        // Close mobile menu when clicking outside
        document.addEventListener('click', function(event) {
            if (!event.target.closest('.nav-container')) {
                navMenu.classList.remove('active');
                authButtons.classList.remove('active');
                mobileMenuBtn.querySelector('i').classList.remove('fa-times');
                mobileMenuBtn.querySelector('i').classList.add('fa-bars');
            }
        });

        function fillRole(role) {
            document.getElementById('jobRole').value = role;
            document.getElementById('jobRole').focus();
            
            if (isGenerated) {
                resetActiveState();
            }
        }

        function generateInterview() {
            const jobRole = document.getElementById('jobRole').value.trim();
            if (!jobRole) {
                alert('Please enter a job role!');
                return;
            }
            
            const btn = document.getElementById('generateBtn');
            const badge = document.getElementById('activeBadge');
            
            btn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Generating...';
            btn.disabled = true;
            
            badge.classList.add('active');
            badge.innerHTML = '<i class="fas fa-check-circle"></i> Active & Generated';
            
            isGenerated = true;
            
            clearTimeout(generationTimeout);
            generationTimeout = setTimeout(() => {
                btn.innerHTML = '<i class="fas fa-check"></i> Generated!';
                btn.disabled = true;
                
                sessionStorage.setItem('currentJobRole', jobRole);
            }, 1500);
        }

        function resetActiveState() {
            const btn = document.getElementById('generateBtn');
            const badge = document.getElementById('activeBadge');
            
            badge.classList.remove('active');
            badge.innerHTML = '<i class="fas fa-circle"></i> Active';
            
            btn.innerHTML = '<i class="fas fa-bolt"></i> Generate Questions';
            btn.disabled = false;
            
            isGenerated = false;
            clearTimeout(generationTimeout);
        }

        document.addEventListener('DOMContentLoaded', function() {
            document.getElementById('jobRole').focus();
            document.getElementById('jobRole').addEventListener('keypress', function(e) {
                if (e.key === 'Enter') generateInterview();
            });
            
            const urlParams = new URLSearchParams(window.location.search);
            const roleFromUrl = urlParams.get('role');
            if (roleFromUrl) {
                document.getElementById('jobRole').value = decodeURIComponent(roleFromUrl);
                
                const badge = document.getElementById('activeBadge');
                const btn = document.getElementById('generateBtn');
                
                badge.classList.add('active');
                badge.innerHTML = '<i class="fas fa-check-circle"></i> Active & Generated';
                btn.innerHTML = '<i class="fas fa-check"></i> Generated!';
                btn.disabled = true;
                isGenerated = true;
            }
            
            document.getElementById('jobRole').addEventListener('input', function() {
                if (isGenerated) {
                    resetActiveState();
                }
            });
        });
    </script>
</body>
</html>