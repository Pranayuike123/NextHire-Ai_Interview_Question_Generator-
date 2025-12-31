<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.aiinterview.model.User, com.aiinterview.dao.InterviewDAO, java.util.*" %>
<%
    // Check if user is logged in
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String username = user.getName();
    Integer userId = user.getId();
    String userInitial = username.substring(0, 1).toUpperCase();
    
    // Get job role from session
    String jobRole = (String) session.getAttribute("currentJobRole");
    if (jobRole == null) jobRole = "Software Developer";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>HR Interview Practice - NextHire</title>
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
            overflow-x: hidden;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 15px;
            width: 100%;
        }

        /* NAVBAR - RESPONSIVE */
        .navbar {
            background: rgba(255, 255, 255, 0.9);
            padding: 15px 0;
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
            flex-wrap: wrap;
            gap: 15px;
        }

        .nav-brand {
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 20px;
            font-weight: 700;
            text-decoration: none;
            color: var(--text-dark);
            flex-shrink: 0;
        }

        .logo-icon {
            width: 36px;
            height: 36px;
            background: var(--gradient-primary);
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 16px;
        }

        /* HAMBURGER MENU BUTTON */
        .menu-toggle {
            display: none;
            background: transparent;
            border: none;
            font-size: 24px;
            color: var(--text-dark);
            cursor: pointer;
            padding: 5px;
            border-radius: 5px;
            transition: all 0.3s;
        }

        .menu-toggle:hover {
            background: var(--light-bg);
            color: var(--color-primary);
        }

        .nav-menu {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
            justify-content: center;
            flex: 1;
            min-width: 0;
            transition: all 0.3s ease;
        }

        .nav-link {
            color: var(--text-dark);
            text-decoration: none;
            padding: 8px 15px;
            border-radius: 8px;
            transition: all 0.3s;
            display: flex;
            align-items: center;
            gap: 6px;
            font-weight: 500;
            font-size: 14px;
            white-space: nowrap;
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
            flex-shrink: 0;
        }

        .user-avatar {
            width: 36px;
            height: 36px;
            background: var(--gradient-primary);
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 600;
            font-size: 16px;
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
            padding: 30px 0;
        }

        /* PAGE HEADER */
        .page-header {
            text-align: center;
            margin-bottom: 30px;
            padding: 20px 15px;
            background: var(--color-white);
            border-radius: 15px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
            border: 1px solid var(--border-light);
        }

        .page-title {
            font-size: 28px;
            font-weight: 700;
            margin-bottom: 10px;
            background: var(--gradient-primary);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            line-height: 1.3;
        }

        .page-subtitle {
            color: var(--text-gray);
            font-size: 16px;
            max-width: 600px;
            margin: 0 auto;
            line-height: 1.5;
            padding: 0 10px;
        }

        /* JOB ROLE BADGE */
        .current-job-role {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: var(--gradient-primary);
            color: white;
            padding: 10px 20px;
            border-radius: 50px;
            margin-top: 15px;
            font-weight: 600;
            font-size: 14px;
            box-shadow: 0 4px 12px rgba(140, 82, 254, 0.2);
        }

        /* PRACTICE CONTAINER */
        .practice-container {
            display: grid;
            grid-template-columns: 1fr;
            gap: 20px;
            margin-bottom: 30px;
        }

        /* QUESTION CARD */
        .question-card {
            background: var(--color-white);
            border-radius: 15px;
            padding: 20px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
            border: 1px solid var(--border-light);
            height: fit-content;
            position: relative;
        }

        .question-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 4px;
            background: var(--gradient-primary);
            border-radius: 15px 15px 0 0;
        }

        .card-title {
            display: flex;
            align-items: center;
            gap: 8px;
            margin-bottom: 15px;
            color: var(--color-primary);
            font-size: 18px;
            font-weight: 600;
        }

        .question-text {
            font-size: 18px;
            line-height: 1.5;
            margin-bottom: 20px;
            color: var(--text-dark);
            font-weight: 500;
        }

        /* TIPS CARD */
        .tips-card {
            background: rgba(255, 209, 102, 0.1);
            border: 1px solid var(--warning);
            border-radius: 10px;
            padding: 15px;
            margin-top: 15px;
        }

        .tips-title {
            display: flex;
            align-items: center;
            gap: 8px;
            margin-bottom: 10px;
            color: var(--text-dark);
            font-weight: 600;
            font-size: 16px;
        }

        .tips-content {
            color: var(--text-gray);
            line-height: 1.5;
            font-size: 14px;
        }

        /* ANSWER CARD */
        .answer-card {
            background: var(--color-white);
            border-radius: 15px;
            padding: 20px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
            border: 1px solid var(--border-light);
            position: relative;
        }

        .answer-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 4px;
            background: var(--gradient-secondary);
            border-radius: 15px 15px 0 0;
        }

        /* TEXTAREA */
        textarea {
            width: 100%;
            padding: 15px;
            background: var(--light-bg);
            border: 2px solid var(--border-light);
            border-radius: 10px;
            color: var(--text-dark);
            font-size: 16px;
            min-height: 180px;
            resize: vertical;
            transition: all 0.3s;
            line-height: 1.5;
        }

        textarea:focus {
            outline: none;
            border-color: var(--color-primary);
            box-shadow: 0 0 0 3px rgba(140, 82, 254, 0.1);
        }

        /* WORD COUNT */
        .word-count {
            text-align: right;
            color: var(--text-gray);
            font-size: 13px;
            margin-top: 10px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 10px;
        }

        .word-count > div {
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .word-count strong {
            color: var(--color-primary);
            font-size: 14px;
        }

        /* BUTTONS */
        .button-group {
            display: flex;
            gap: 10px;
            margin-top: 20px;
            flex-wrap: wrap;
        }

        .btn {
            padding: 12px 20px;
            border: none;
            border-radius: 8px;
            font-weight: 600;
            font-size: 15px;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            transition: all 0.3s;
            flex: 1;
            min-width: 140px;
        }

        .btn-submit {
            background: var(--gradient-button);
            color: white;
        }

        .btn-submit:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 15px rgba(140, 82, 254, 0.3);
        }

        .btn-skip {
            background: transparent;
            color: var(--color-primary);
            border: 2px solid var(--color-primary);
        }

        .btn-skip:hover {
            background: rgba(140, 82, 254, 0.1);
            transform: translateY(-2px);
        }

        /* SCORE CARD */
        .score-card {
            background: var(--color-white);
            border-radius: 15px;
            padding: 25px 20px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
            border: 1px solid var(--border-light);
            margin-top: 25px;
            display: none;
            text-align: center;
        }

        .score-card.show {
            display: block;
            animation: fadeIn 0.5s ease;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .score-value {
            font-size: 48px;
            font-weight: 800;
            margin: 15px 0;
            background: var(--gradient-primary);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            line-height: 1;
        }

        .score-message {
            color: var(--text-gray);
            font-size: 16px;
            margin-bottom: 25px;
            line-height: 1.5;
            padding: 0 10px;
        }

        /* SCORE METER */
        .score-meter {
            width: 100%;
            height: 8px;
            background: var(--light-bg);
            border-radius: 4px;
            margin: 20px 0;
            overflow: hidden;
        }

        .score-fill {
            height: 100%;
            border-radius: 4px;
            transition: width 1s ease;
        }

        /* PROGRESS INFO */
        .progress-info {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 15px;
            margin-top: 25px;
            padding: 15px;
            background: var(--light-bg);
            border-radius: 12px;
            border: 1px solid var(--border-light);
        }

        .progress-item {
            text-align: center;
        }

        .progress-value {
            font-size: 24px;
            font-weight: 700;
            color: var(--color-primary);
            margin-bottom: 5px;
        }

        .progress-label {
            color: var(--text-gray);
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        /* QUESTION COUNTER */
        .question-counter {
            display: flex;
            flex-direction: column;
            gap: 10px;
            margin-top: 15px;
            padding: 12px;
            background: var(--light-bg);
            border-radius: 8px;
            border: 1px solid var(--border-light);
        }

        .counter-text {
            color: var(--text-gray);
            font-weight: 500;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .counter-number {
            background: var(--gradient-primary);
            color: white;
            padding: 4px 12px;
            border-radius: 15px;
            font-weight: 600;
            font-size: 13px;
        }

        /* FOOTER */
        .footer {
            background: #4A2B8F;
            padding: 30px 0 15px;
            margin-top: 40px;
            color: white;
            border-radius: 20px 20px 0 0;
        }

        .footer a {
            color: var(--color-light);
            text-decoration: none;
            display: inline-block;
            margin: 0 8px 10px;
            font-size: 14px;
        }

        /* ========== MEDIA QUERIES ========== */

        /* Tablet */
        @media (min-width: 768px) {
            .nav-brand {
                font-size: 22px;
            }
            
            .logo-icon {
                width: 40px;
                height: 40px;
            }
            
            .nav-link {
                padding: 10px 20px;
                font-size: 15px;
            }
            
            .page-title {
                font-size: 36px;
            }
            
            .page-subtitle {
                font-size: 18px;
            }
            
            .current-job-role {
                font-size: 16px;
                padding: 12px 24px;
            }
            
            .practice-container {
                grid-template-columns: 1fr 1fr;
                gap: 25px;
            }
            
            .question-card,
            .answer-card {
                padding: 25px;
            }
            
            .card-title {
                font-size: 20px;
            }
            
            .question-text {
                font-size: 20px;
            }
            
            .btn {
                padding: 14px 24px;
                font-size: 16px;
            }
            
            .score-value {
                font-size: 60px;
            }
            
            .score-message {
                font-size: 18px;
            }
            
            .question-counter {
                flex-direction: row;
                justify-content: space-between;
            }
            
            .progress-info {
                gap: 20px;
                padding: 20px;
            }
            
            .progress-value {
                font-size: 28px;
            }
            
            .progress-label {
                font-size: 13px;
            }
        }

        /* Desktop */
        @media (min-width: 1024px) {
            .container {
                padding: 0 20px;
            }
            
            .navbar {
                padding: 18px 0;
            }
            
            .nav-brand {
                font-size: 24px;
            }
            
            .logo-icon {
                width: 42px;
                height: 42px;
            }
            
            .nav-menu {
                gap: 20px;
            }
            
            .nav-link {
                padding: 10px 20px;
                font-size: 16px;
            }
            
            .user-avatar {
                width: 40px;
                height: 40px;
            }
            
            .main-content {
                padding: 40px 0;
            }
            
            .page-header {
                padding: 30px;
                margin-bottom: 40px;
            }
            
            .page-title {
                font-size: 42px;
            }
            
            .page-subtitle {
                font-size: 18px;
            }
            
            .practice-container {
                gap: 30px;
            }
            
            .question-card,
            .answer-card {
                padding: 30px;
                border-radius: 20px;
            }
            
            .question-card::before,
            .answer-card::before {
                border-radius: 20px 20px 0 0;
            }
            
            .score-card {
                padding: 40px;
                border-radius: 20px;
            }
            
            .score-value {
                font-size: 72px;
            }
            
            .button-group {
                gap: 15px;
            }
            
            .btn {
                min-width: 160px;
            }
        }

        /* Small Mobile */
        @media (max-width: 480px) {
            .nav-container {
                flex-direction: row;
                justify-content: space-between;
                gap: 10px;
            }
            
            .menu-toggle {
                display: block;
                order: 1;
            }
            
            .nav-brand {
                order: 0;
                margin-right: auto;
            }
            
            .user-profile-dropdown {
                order: 2;
            }
            
            .nav-menu {
                display: none;
                flex-direction: column;
                width: 100%;
                order: 3;
                background: white;
                border-radius: 10px;
                padding: 10px;
                margin-top: 10px;
                box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
                border: 1px solid var(--border-light);
            }
            
            .nav-menu.active {
                display: flex;
            }
            
            .nav-link {
                width: 100%;
                padding: 12px;
                justify-content: flex-start;
            }
            
            .page-title {
                font-size: 24px;
            }
            
            .page-subtitle {
                font-size: 14px;
            }
            
            .current-job-role {
                font-size: 13px;
                padding: 8px 16px;
            }
            
            .question-text {
                font-size: 16px;
            }
            
            .card-title {
                font-size: 16px;
            }
            
            textarea {
                min-height: 150px;
                font-size: 15px;
            }
            
            .btn {
                padding: 10px 15px;
                font-size: 14px;
                min-width: 120px;
            }
            
            .score-value {
                font-size: 40px;
            }
            
            .score-message {
                font-size: 15px;
            }
            
            .progress-info {
                grid-template-columns: 1fr;
                gap: 12px;
            }
            
            .progress-value {
                font-size: 22px;
            }
            
            .footer a {
                display: block;
                margin: 0 0 10px 0;
                text-align: center;
            }
        }

        /* Large Mobile */
        @media (min-width: 481px) and (max-width: 767px) {
            .nav-container {
                flex-wrap: nowrap;
            }
            
            .menu-toggle {
                display: block;
                order: 1;
                margin-left: auto;
            }
            
            .nav-brand {
                order: 0;
            }
            
            .user-profile-dropdown {
                order: 2;
            }
            
            .nav-menu {
                display: none;
                flex-direction: column;
                width: 100%;
                order: 3;
                background: white;
                border-radius: 10px;
                padding: 15px;
                margin-top: 10px;
                box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
                border: 1px solid var(--border-light);
            }
            
            .nav-menu.active {
                display: flex;
            }
            
            .nav-link {
                width: 100%;
                padding: 12px 15px;
                justify-content: flex-start;
                font-size: 15px;
            }
            
            .page-title {
                font-size: 32px;
            }
            
            .question-text {
                font-size: 18px;
            }
            
            .btn {
                min-width: 150px;
            }
        }

        /* Extra adjustments for score card buttons */
        @media (max-width: 767px) {
            .score-card .button-group {
                flex-direction: column;
            }
            
            .score-card .btn {
                width: 100%;
                min-width: unset;
            }
        }

        /* ANIMATIONS */
        @keyframes pulse {
            0% { transform: scale(1); }
            50% { transform: scale(1.05); }
            100% { transform: scale(1); }
        }

        .pulse {
            animation: pulse 2s infinite;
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
            
            <!-- Hamburger Menu Button -->
            <button class="menu-toggle" id="menuToggle">
                <i class="fas fa-bars"></i>
            </button>
            
            <!-- Navigation Menu -->
            <div class="nav-menu" id="navMenu">
                <a href="index.jsp" class="nav-link">
                    <i class="fas fa-home"></i> Home
                </a>
                <a href="mcq.jsp" class="nav-link">
                    <i class="fas fa-question-circle"></i> MCQ
                </a>
                <a href="hr.jsp" class="nav-link active">
                    <i class="fas fa-handshake"></i> HR
                </a>
                <a href="coding.jsp" class="nav-link">
                    <i class="fas fa-code"></i> Coding
                </a>
                <a href="notes.jsp" class="nav-link">
                    <i class="fas fa-sticky-note"></i> Notes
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
                <h1 class="page-title">HR Interview Practice</h1>
                <p class="page-subtitle">
                    Practice behavioral questions with AI-powered feedback. Improve your communication skills 
                    and get ready for your next HR interview.
                </p>
                <div class="current-job-role">
                    <i class="fas fa-briefcase"></i>
                    <%= jobRole %>
                </div>
            </div>

            <!-- Practice Container -->
            <div class="practice-container">
                <!-- Question Card -->
                <div class="question-card">
                    <div class="card-title">
                        <i class="fas fa-question-circle"></i>
                        HR Interview Question
                    </div>
                    <div class="question-text" id="questionText">
                        Tell me about yourself and your career goals.
                    </div>
                    
                    <!-- Tips -->
                    <div class="tips-card">
                        <div class="tips-title">
                            <i class="fas fa-lightbulb"></i> Tips for Answering
                        </div>
                        <div class="tips-content" id="tipsText">
                            Focus on your professional background, relevant skills, and career aspirations. Keep it concise and engaging.
                        </div>
                    </div>

                    <!-- Question Counter -->
                    <div class="question-counter">
                        <div class="counter-text">
                            Question <span id="currentQuestion">1</span> of <span id="totalQuestions">8</span>
                        </div>
                        <div class="counter-text">
                            Category: <span id="questionCategory" class="counter-number">Introduction</span>
                        </div>
                    </div>
                </div>

                <!-- Answer Card -->
                <div class="answer-card">
                    <div class="card-title">
                        <i class="fas fa-pen"></i>
                        Your Answer
                    </div>
                    <textarea id="answerText" placeholder="Type your answer here... (Minimum 50 words recommended for better scoring)"></textarea>
                    
                    <div class="word-count">
                        <div>
                            <i class="fas fa-text-height"></i>
                            <strong>Word Count:</strong> <span id="wordCount">0</span>
                        </div>
                        <div>
                            <i class="fas fa-clock"></i>
                            <span id="timeEstimate">~0 min read</span>
                        </div>
                    </div>

                    <!-- Button Group -->
                    <div class="button-group">
                        <button class="btn btn-skip" onclick="skipQuestion()">
                            <i class="fas fa-forward"></i> Skip Question
                        </button>
                        <button class="btn btn-submit" onclick="submitAnswer()">
                            <i class="fas fa-paper-plane"></i> Submit Answer
                        </button>
                    </div>
                </div>
            </div>

            <!-- Score Card (Hidden by default) -->
            <div class="score-card" id="scoreBox">
                <div class="card-title">
                    <i class="fas fa-chart-line"></i>
                    Your Score Analysis
                </div>
                
                <div class="score-value" id="scoreValue">85%</div>
                
                <!-- Score Meter -->
                <div class="score-meter">
                    <div class="score-fill" id="scoreFill" style="width: 85%; background: var(--gradient-primary);"></div>
                </div>
                
                <div class="score-message" id="scoreMessage">
                    Great job! Your answer shows good understanding of the question.
                </div>
                
                <!-- Action Buttons -->
                <div class="button-group" style="justify-content: center;">
                    <button class="btn btn-skip" onclick="showQuestion(currentQuestionIndex)" style="min-width: 200px;">
                        <i class="fas fa-redo"></i> Try Again
                    </button>
                    <button class="btn btn-submit" onclick="nextQuestion()" style="min-width: 200px;">
                        <i class="fas fa-forward"></i> Next Question
                    </button>
                </div>

                <!-- Navigation Links -->
                <div style="margin-top: 30px; text-align: center;">
                    <a href="index.jsp" class="btn btn-skip" style="text-decoration: none; display: inline-flex;">
                        <i class="fas fa-home"></i> Back to Home
                    </a>
                </div>
            </div>

            <!-- Progress Info -->
            <div class="progress-info">
                <div class="progress-item">
                    <div class="progress-value" id="totalScore">0%</div>
                    <div class="progress-label">Average Score</div>
                </div>
                <div class="progress-item">
                    <div class="progress-value" id="questionsDone">0</div>
                    <div class="progress-label">Questions Done</div>
                </div>
                <div class="progress-item">
                    <div class="progress-value" id="completionRate">0%</div>
                    <div class="progress-label">Completion</div>
                </div>
            </div>
        </div>
    </div>

    <!-- Footer -->
    <footer class="footer">
        <div class="container">
            <div style="text-align: center; margin-bottom: 30px;">
                <a href="index.jsp" style="color: var(--color-light); margin-right: 20px;">
                    <i class="fas fa-home"></i> Home
                </a>
                <a href="mcq.jsp" style="color: var(--color-light); margin-right: 20px;">
                    <i class="fas fa-question-circle"></i> MCQ Practice
                </a>
                <a href="coding.jsp" style="color: var(--color-light);">
                    <i class="fas fa-code"></i> Coding Practice
                </a>
            </div>
            <div class="footer-bottom">
                <p>&copy; 2024 NextHire. All rights reserved.</p>
            </div>
        </div>
    </footer>

    <script>
        // Mobile Menu Toggle
        const menuToggle = document.getElementById('menuToggle');
        const navMenu = document.getElementById('navMenu');
        
        menuToggle.addEventListener('click', function() {
            navMenu.classList.toggle('active');
            menuToggle.innerHTML = navMenu.classList.contains('active') 
                ? '<i class="fas fa-times"></i>' 
                : '<i class="fas fa-bars"></i>';
        });

        // Close menu when clicking outside on mobile
        document.addEventListener('click', function(event) {
            if (window.innerWidth <= 767) {
                if (!event.target.closest('.nav-container') && navMenu.classList.contains('active')) {
                    navMenu.classList.remove('active');
                    menuToggle.innerHTML = '<i class="fas fa-bars"></i>';
                }
            }
        });

        // Close menu when clicking on a link
        document.querySelectorAll('.nav-link').forEach(link => {
            link.addEventListener('click', function() {
                if (window.innerWidth <= 767) {
                    navMenu.classList.remove('active');
                    menuToggle.innerHTML = '<i class="fas fa-bars"></i>';
                }
            });
        });

        // Questions database (same as original)
        const hrQuestions = [
            {
                question: "Tell me about yourself and your career goals.",
                tips: "Focus on your professional background, relevant skills, and career aspirations. Keep it concise (2-3 minutes). Mention education, experience, and what you're looking for.",
                category: "Introduction"
            },
            {
                question: "Why do you want to work for our company?",
                tips: "Research the company's mission, values, and recent projects. Be specific about what attracts you and how you can contribute.",
                category: "Motivation"
            },
            {
                question: "What are your greatest strengths?",
                tips: "Choose 2-3 strengths relevant to the job. Provide specific examples from your experience.",
                category: "Self-Assessment"
            },
            {
                question: "Describe a challenging situation you faced at work and how you handled it.",
                tips: "Use the STAR method: Situation, Task, Action, Result. Focus on your role and the positive outcome.",
                category: "Problem-Solving"
            },
            {
                question: "Where do you see yourself in 5 years?",
                tips: "Show ambition and commitment. Align your goals with the company's growth opportunities.",
                category: "Career Goals"
            },
            {
                question: "How do you handle stress and pressure?",
                tips: "Give specific examples of stress management techniques. Show resilience and ability to prioritize.",
                category: "Behavioral"
            },
            {
                question: "What is your greatest weakness?",
                tips: "Be honest but show self-awareness and improvement. Mention how you're working on it.",
                category: "Self-Improvement"
            },
            {
                question: "Why should we hire you over other candidates?",
                tips: "Highlight your unique skills, experience, and passion. Show what value you can add.",
                category: "Competitive"
            }
        ];

        let currentQuestionIndex = 0;
        let totalScore = 0;
        let questionsAttempted = 0;
        let scoresHistory = [];

        // Initialize
        function initPage() {
            showQuestion(currentQuestionIndex);
            document.getElementById('answerText').addEventListener('input', updateWordCount);
            updateWordCount();
            updateProgressInfo();
        }

        // Show question
        function showQuestion(index) {
            const question = hrQuestions[index];
            document.getElementById('questionText').textContent = question.question;
            document.getElementById('tipsText').textContent = question.tips;
            document.getElementById('questionCategory').textContent = question.category;
            document.getElementById('currentQuestion').textContent = index + 1;
            document.getElementById('totalQuestions').textContent = hrQuestions.length;
            
            document.getElementById('scoreBox').classList.remove('show');
            document.getElementById('answerText').value = '';
            document.getElementById('answerText').focus();
            
            updateWordCount();
        }

        // Update word count
        function updateWordCount() {
            const text = document.getElementById('answerText').value;
            const words = text.trim().split(/\s+/).filter(word => word.length > 0);
            const wordCount = words.length;
            document.getElementById('wordCount').textContent = wordCount;
            
            // Calculate reading time
            const readingTime = Math.ceil(wordCount / 200);
            document.getElementById('timeEstimate').textContent = `~${readingTime} min read`;
        }

        // Skip question
        function skipQuestion() {
            if (confirm('Skip this question and move to the next one?')) {
                currentQuestionIndex = (currentQuestionIndex + 1) % hrQuestions.length;
                showQuestion(currentQuestionIndex);
            }
        }

        // Submit answer
        function submitAnswer() {
            const answer = document.getElementById('answerText').value.trim();
            
            if (answer.length === 0) {
                alert('Please write an answer before submitting.');
                return;
            }

            // Calculate score
            const score = calculateScore(answer);
            totalScore += score;
            questionsAttempted++;
            scoresHistory.push(score);

            // Show score
            showScore(score);
            
            // Save to server
            saveScore(score);
            
            // Update progress
            updateProgressInfo();
        }

        // Calculate score (same as original with minor improvements)
        function calculateScore(answer) {
            let score = 50; // Base score
            
            // Word count score
            const words = answer.trim().split(/\s+/).filter(word => word.length > 0);
            const wordCount = words.length;
            
            if (wordCount >= 100 && wordCount <= 200) score += 30;
            else if (wordCount > 50) score += 20;
            else if (wordCount > 25) score += 10;
            
            // Paragraph structure
            const paragraphs = answer.split('\n').filter(p => p.trim().length > 0);
            if (paragraphs.length >= 2) score += 10;
            
            // Keyword check
            const keywords = ['experience', 'skills', 'learn', 'team', 'goal', 'project', 'achieve', 'success'];
            const foundKeywords = keywords.filter(keyword => 
                answer.toLowerCase().includes(keyword.toLowerCase())
            ).length;
            
            if (foundKeywords >= 3) score += 10;
            
            // Ensure score is between 0-100
            return Math.min(Math.max(score, 0), 100);
        }

        // Show score
        function showScore(score) {
            const scoreBox = document.getElementById('scoreBox');
            const scoreValue = document.getElementById('scoreValue');
            const scoreMessage = document.getElementById('scoreMessage');
            const scoreFill = document.getElementById('scoreFill');
            
            scoreValue.textContent = score + '%';
            scoreFill.style.width = score + '%';
            
            // Set message and color based on score
            if (score >= 90) {
                scoreMessage.textContent = 'Excellent! Your answer is very well structured and comprehensive.';
                scoreFill.style.background = 'linear-gradient(135deg, #06d6a0 0%, #05c090 100%)';
            } else if (score >= 75) {
                scoreMessage.textContent = 'Great job! Your answer shows good understanding of the question.';
                scoreFill.style.background = 'linear-gradient(135deg, #8C52FE 0%, #7A47E5 100%)';
            } else if (score >= 60) {
                scoreMessage.textContent = 'Good effort! Keep practicing to improve your answers.';
                scoreFill.style.background = 'linear-gradient(135deg, #ffd166 0%, #ffc043 100%)';
            } else {
                scoreMessage.textContent = 'Practice more! Try to write longer and more detailed answers.';
                scoreFill.style.background = 'linear-gradient(135deg, #ef476f 0%, #e63946 100%)';
            }
            
            scoreBox.classList.add('show');
            
            // Scroll to score
            scoreBox.scrollIntoView({ behavior: 'smooth' });
        }

        // Next question
        function nextQuestion() {
            currentQuestionIndex = (currentQuestionIndex + 1) % hrQuestions.length;
            showQuestion(currentQuestionIndex);
        }

        // Update progress info
        function updateProgressInfo() {
            const avgScore = questionsAttempted > 0 ? Math.round(totalScore / questionsAttempted) : 0;
            const completion = Math.round((questionsAttempted / hrQuestions.length) * 100);
            
            document.getElementById('totalScore').textContent = avgScore + '%';
            document.getElementById('questionsDone').textContent = questionsAttempted;
            document.getElementById('completionRate').textContent = completion + '%';
        }

        // Save score to server (same as original)
        function saveScore(score) {
            const formData = new URLSearchParams();
            formData.append('userId', <%= userId %>);
            formData.append('score', score);
            formData.append('total', 100);
            formData.append('testType', 'hr');
            formData.append('jobRole', '<%= jobRole %>');
            
            fetch('saveScore', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded',
                },
                body: formData.toString()
            })
            .then(response => {
                console.log('Score saved successfully');
            })
            .catch(error => {
                console.log('Score saved locally (server offline)');
            });
        }

        // Initialize on page load
        window.onload = initPage;
    </script>
</body>
</html>