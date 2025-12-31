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
    
    // Get questions from database
    InterviewDAO dao = new InterviewDAO();
    List<Map<String, Object>> questions;
    
    // Try to get questions based on job role
    if (jobRole.toLowerCase().contains("java")) {
        questions = dao.getMCQQuestionsByCategory("Java");
    } else if (jobRole.toLowerCase().contains("react")) {
        questions = dao.getMCQQuestionsByCategory("Frontend");
    } else if (jobRole.toLowerCase().contains("data")) {
        questions = dao.getMCQQuestionsByCategory("Database");
    } else {
        questions = dao.getMCQQuestions();
    }
    
    // If no questions in DB, use sample questions
    if (questions == null || questions.isEmpty()) {
        questions = new ArrayList<>();
        
        // Sample Java questions
        Map<String, Object> q1 = new HashMap<>();
        q1.put("id", 1);
        q1.put("question", "What is JDBC in Java?");
        q1.put("option_a", "Java Database Connectivity");
        q1.put("option_b", "Java Development Basic Class");
        q1.put("option_c", "JavaScript Database Connection");
        q1.put("option_d", "Java Data Binding Configuration");
        q1.put("correct_answer", "A");
        q1.put("category", "Java");
        q1.put("difficulty", "Easy");
        
        Map<String, Object> q2 = new HashMap<>();
        q2.put("id", 2);
        q2.put("question", "Which keyword is used for inheritance in Java?");
        q2.put("option_a", "implements");
        q2.put("option_b", "inherits");
        q2.put("option_c", "extends");
        q2.put("option_d", "super");
        q2.put("correct_answer", "C");
        q2.put("category", "Java");
        q2.put("difficulty", "Easy");
        
        Map<String, Object> q3 = new HashMap<>();
        q3.put("id", 3);
        q3.put("question", "What is the time complexity of binary search?");
        q3.put("option_a", "O(n)");
        q3.put("option_b", "O(log n)");
        q3.put("option_c", "O(n log n)");
        q3.put("option_d", "O(1)");
        q3.put("correct_answer", "B");
        q3.put("category", "DSA");
        q3.put("difficulty", "Medium");
        
        Map<String, Object> q4 = new HashMap<>();
        q4.put("id", 4);
        q4.put("question", "Which data structure uses LIFO principle?");
        q4.put("option_a", "Queue");
        q4.put("option_b", "Stack");
        q4.put("option_c", "Linked List");
        q4.put("option_d", "Tree");
        q4.put("correct_answer", "B");
        q4.put("category", "DSA");
        q4.put("difficulty", "Easy");
        
        Map<String, Object> q5 = new HashMap<>();
        q5.put("id", 5);
        q5.put("question", "What does SQL stand for?");
        q5.put("option_a", "Structured Query Language");
        q5.put("option_b", "Simple Query Language");
        q5.put("option_c", "Standard Query Language");
        q5.put("option_d", "System Query Language");
        q5.put("correct_answer", "A");
        q5.put("category", "Database");
        q5.put("difficulty", "Easy");
        
        questions.add(q1);
        questions.add(q2);
        questions.add(q3);
        questions.add(q4);
        questions.add(q5);
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MCQ Practice - NextHire</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        /* UPDATED COLOR THEME TO MATCH HOME PAGE */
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

        /* NAVBAR - RESPONSIVE VERSION */
        .navbar {
            background: rgba(255, 255, 255, 0.9);
            padding: 15px 0;
            position: sticky;
            top: 0;
            z-index: 1000;
            backdrop-filter: blur(10px);
            border-bottom: 1px solid rgba(0, 0, 0, 0.1);
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.05);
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
            order: 1;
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

        /* USER PROFILE - RESPONSIVE */
        .user-profile {
            display: flex;
            align-items: center;
            gap: 10px;
            flex-shrink: 0;
            order: 2;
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
            border: 2px solid rgba(255, 255, 255, 0.8);
            box-shadow: 0 4px 8px rgba(140, 82, 254, 0.2);
        }

        .user-info {
            display: flex;
            flex-direction: column;
        }

        .user-name {
            font-weight: 600;
            font-size: 14px;
        }

        .user-role {
            font-size: 11px;
            color: var(--text-gray);
        }

        /* TEST CONTENT */
        .test-content {
            display: flex;
            flex-direction: column;
            gap: 25px;
            margin-top: 25px;
            padding-bottom: 30px;
        }

        .test-header {
            background: var(--color-white);
            border-radius: 15px;
            padding: 20px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.05);
            border: 1px solid var(--border-light);
            position: relative;
            overflow: hidden;
        }

        .test-header::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 4px;
            background: var(--gradient-primary);
        }

        .test-title h2 {
            color: var(--color-dark);
            font-size: 24px;
            margin-bottom: 8px;
            font-weight: 700;
            line-height: 1.3;
        }

        .test-title p {
            color: var(--text-gray);
            font-size: 14px;
            line-height: 1.5;
            margin-bottom: 12px;
        }

        .job-role-badge {
            background: var(--gradient-primary);
            color: white;
            padding: 10px 20px;
            border-radius: 25px;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            box-shadow: 0 4px 12px rgba(140, 82, 254, 0.2);
            font-size: 14px;
        }

        /* SCORE BOARD */
        .score-board {
            background: var(--color-white);
            border-radius: 15px;
            padding: 20px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.05);
            border: 1px solid var(--border-light);
        }

        .score-board h3 {
            color: var(--color-dark);
            margin-bottom: 15px;
            font-size: 20px;
            font-weight: 600;
        }

        .score-stats {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 15px;
        }

        .stat-item {
            background: var(--light-bg);
            padding: 15px;
            border-radius: 10px;
            border: 1px solid var(--border-light);
            transition: all 0.3s;
        }

        .stat-item:hover {
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
        }

        .stat-label {
            color: var(--text-gray);
            font-size: 12px;
            margin-bottom: 5px;
            font-weight: 500;
        }

        .stat-value {
            color: var(--color-dark);
            font-weight: 700;
            font-size: 20px;
        }

        /* QUESTIONS CONTAINER */
        .questions-container {
            display: flex;
            flex-direction: column;
            gap: 20px;
        }

        .question-card {
            background: var(--color-white);
            border-radius: 15px;
            padding: 20px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.05);
            border: 1px solid var(--border-light);
            transition: all 0.3s;
            position: relative;
            overflow: hidden;
        }

        .question-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
        }

        .question-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 4px;
            background: var(--gradient-primary);
        }

        .question-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 15px;
            flex-wrap: wrap;
            gap: 10px;
        }

        .question-number {
            background: var(--gradient-primary);
            color: white;
            width: 40px;
            height: 40px;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 700;
            font-size: 18px;
            box-shadow: 0 4px 12px rgba(140, 82, 254, 0.2);
            flex-shrink: 0;
        }

        .difficulty {
            padding: 6px 15px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .difficulty-easy {
            background: rgba(6, 214, 160, 0.1);
            color: var(--success);
            border: 1px solid var(--success);
        }

        .difficulty-medium {
            background: rgba(255, 209, 102, 0.1);
            color: var(--warning);
            border: 1px solid var(--warning);
        }

        .difficulty-hard {
            background: rgba(239, 71, 111, 0.1);
            color: var(--danger);
            border: 1px solid var(--danger);
        }

        .question-text {
            font-size: 16px;
            line-height: 1.5;
            margin-bottom: 20px;
            color: var(--text-dark);
            font-weight: 500;
        }

        .options-container {
            display: grid;
            grid-template-columns: 1fr;
            gap: 10px;
        }

        .option {
            padding: 15px;
            background: var(--light-bg);
            border: 2px solid var(--border-light);
            border-radius: 10px;
            cursor: pointer;
            transition: all 0.3s;
            display: flex;
            align-items: center;
            gap: 12px;
            font-size: 15px;
        }

        .option:hover {
            border-color: var(--color-primary);
            transform: translateX(3px);
        }

        .option.selected {
            border-color: var(--success);
            background: rgba(6, 214, 160, 0.1);
        }

        .option.correct {
            border-color: var(--success);
            background: rgba(6, 214, 160, 0.2);
        }

        .option.incorrect {
            border-color: var(--danger);
            background: rgba(239, 71, 111, 0.2);
        }

        .option-label {
            width: 35px;
            height: 35px;
            border-radius: 8px;
            background: var(--color-white);
            border: 2px solid var(--border-light);
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 600;
            flex-shrink: 0;
            transition: all 0.3s;
        }

        .option.selected .option-label {
            background: var(--success);
            color: white;
            border-color: var(--success);
        }

        .option.correct .option-label {
            background: var(--success);
            color: white;
            border-color: var(--success);
        }

        .option.incorrect .option-label {
            background: var(--danger);
            color: white;
            border-color: var(--danger);
        }

        .option-content {
            flex: 1;
            font-weight: 500;
            word-break: break-word;
        }

        /* ACTION BUTTONS */
        .action-buttons {
            display: flex;
            flex-direction: column;
            gap: 15px;
            margin: 30px 0;
        }

        .btn {
            padding: 14px 20px;
            border-radius: 10px;
            border: none;
            font-weight: 600;
            font-size: 15px;
            cursor: pointer;
            transition: all 0.3s;
            display: flex;
            align-items: center;
            gap: 10px;
            justify-content: center;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            width: 100%;
        }

        .btn-submit {
            background: var(--gradient-button);
            color: white;
        }

        .btn-submit:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 20px rgba(140, 82, 254, 0.4);
        }

        .btn-reset {
            background: transparent;
            color: var(--color-primary);
            border: 2px solid var(--color-primary);
        }

        .btn-reset:hover {
            background: rgba(140, 82, 254, 0.1);
            transform: translateY(-3px);
        }

        .btn-home {
            background: var(--color-dark);
            color: white;
            text-decoration: none;
            padding: 14px 20px;
            border-radius: 10px;
            display: flex;
            align-items: center;
            gap: 10px;
            transition: all 0.3s;
            box-shadow: 0 4px 12px rgba(74, 43, 143, 0.2);
            justify-content: center;
        }

        .btn-home:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 20px rgba(74, 43, 143, 0.3);
        }

        /* FOOTER */
        .footer {
            background: #4A2B8F;
            padding: 30px 0 15px;
            margin-top: 30px;
            text-align: center;
            color: white;
            border-radius: 20px 20px 0 0;
        }

        .footer-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 15px;
        }

        /* RESULTS MODAL */
        .modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.8);
            z-index: 2000;
            align-items: center;
            justify-content: center;
            padding: 15px;
        }

        .modal-content {
            background: var(--color-white);
            border-radius: 15px;
            padding: 25px;
            max-width: 500px;
            width: 100%;
            border: 1px solid var(--border-light);
            position: relative;
            box-shadow: 0 15px 40px rgba(0, 0, 0, 0.3);
            max-height: 90vh;
            overflow-y: auto;
        }

        .modal-close {
            position: absolute;
            top: 15px;
            right: 15px;
            background: none;
            border: none;
            color: var(--text-gray);
            font-size: 24px;
            cursor: pointer;
            transition: color 0.3s;
            z-index: 1;
        }

        .modal-close:hover {
            color: var(--color-primary);
        }

        .modal-title {
            color: var(--color-dark);
            font-size: 26px;
            margin-bottom: 15px;
            text-align: center;
            font-weight: 700;
        }

        .result-stats {
            background: var(--light-bg);
            padding: 20px;
            border-radius: 12px;
            margin: 15px 0;
            border: 1px solid var(--border-light);
        }

        .stat-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 12px;
            padding-bottom: 12px;
            border-bottom: 1px solid var(--border-light);
        }

        .stat-row:last-child {
            margin-bottom: 0;
            padding-bottom: 0;
            border-bottom: none;
        }

        .stat-label {
            color: var(--text-gray);
            font-size: 14px;
        }

        .stat-value {
            color: var(--text-dark);
            font-weight: 600;
            font-size: 14px;
        }

        .score-percentage {
            font-size: 48px;
            font-weight: 800;
            text-align: center;
            margin: 15px 0;
            background: var(--gradient-primary);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        /* LOADING ANIMATION */
        .fa-spinner {
            animation: spin 1s linear infinite;
        }

        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }

        /* ========== MEDIA QUERIES ========== */

        /* Tablet */
        @media (min-width: 768px) {
            .menu-toggle {
                display: none;
            }
            
            .nav-brand {
                font-size: 22px;
            }
            
            .logo-icon {
                width: 40px;
                height: 40px;
            }
            
            .nav-menu {
                display: flex;
                position: static;
                background: transparent;
                box-shadow: none;
                border: none;
                padding: 0;
                margin-top: 0;
                flex-direction: row;
                order: 0;
            }
            
            .nav-link {
                padding: 10px 18px;
                font-size: 15px;
            }
            
            .user-avatar {
                width: 40px;
                height: 40px;
                font-size: 18px;
            }
            
            .user-name {
                font-size: 15px;
            }
            
            .user-role {
                font-size: 12px;
            }
            
            .test-content {
                margin-top: 30px;
                gap: 30px;
            }
            
            .test-header {
                padding: 30px;
                border-radius: 16px;
            }
            
            .test-title h2 {
                font-size: 28px;
            }
            
            .test-title p {
                font-size: 16px;
            }
            
            .job-role-badge {
                font-size: 16px;
                padding: 12px 24px;
            }
            
            .score-board {
                padding: 25px;
            }
            
            .score-board h3 {
                font-size: 22px;
            }
            
            .score-stats {
                grid-template-columns: repeat(4, 1fr);
                gap: 20px;
            }
            
            .stat-item {
                padding: 20px;
            }
            
            .stat-value {
                font-size: 24px;
            }
            
            .questions-container {
                gap: 25px;
            }
            
            .question-card {
                padding: 30px;
            }
            
            .question-text {
                font-size: 18px;
            }
            
            .options-container {
                gap: 15px;
            }
            
            .option {
                padding: 20px;
            }
            
            .action-buttons {
                flex-direction: row;
                justify-content: center;
                gap: 20px;
            }
            
            .btn {
                width: auto;
                min-width: 180px;
                padding: 16px 30px;
            }
            
            .btn-home {
                min-width: 180px;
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
                width: 42px;
                height: 42px;
            }
            
            .test-content {
                margin-top: 40px;
            }
            
            .test-header {
                padding: 35px;
            }
            
            .test-title h2 {
                font-size: 32px;
            }
            
            .action-buttons {
                gap: 25px;
            }
            
            .modal-content {
                padding: 40px;
            }
            
            .modal-title {
                font-size: 32px;
            }
            
            .score-percentage {
                font-size: 56px;
            }
        }

        /* Small Mobile (Extra small screens) */
        @media (max-width: 480px) {
            .nav-container {
                padding: 5px 0;
            }
            
            .menu-toggle {
                font-size: 22px;
            }
            
            .nav-brand {
                font-size: 18px;
                gap: 8px;
            }
            
            .logo-icon {
                width: 32px;
                height: 32px;
                font-size: 14px;
            }
            
            .user-info {
                display: none;
            }
            
            .nav-menu {
                flex-direction: column;
                width: 100%;
                background: white;
                border-radius: 10px;
                padding: 10px;
                margin-top: 10px;
                box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
                border: 1px solid var(--border-light);
                display: none;
            }
            
            .nav-menu.active {
                display: flex;
            }
            
            .nav-link {
                width: 100%;
                padding: 12px;
                justify-content: flex-start;
                border-radius: 6px;
            }
            
            .test-title h2 {
                font-size: 22px;
            }
            
            .test-title p {
                font-size: 13px;
            }
            
            .job-role-badge {
                font-size: 13px;
                padding: 8px 16px;
            }
            
            .question-text {
                font-size: 15px;
            }
            
            .option {
                padding: 12px;
                font-size: 14px;
            }
            
            .option-label {
                width: 30px;
                height: 30px;
                font-size: 14px;
            }
            
            .modal-content {
                padding: 20px 15px;
            }
            
            .modal-title {
                font-size: 22px;
            }
            
            .score-percentage {
                font-size: 36px;
            }
            
            .stat-label, .stat-value {
                font-size: 13px;
            }
        }

        /* Large Mobile */
        @media (min-width: 481px) and (max-width: 767px) {
            .nav-container {
                flex-wrap: nowrap;
            }
            
            .menu-toggle {
                display: block;
                margin-left: auto;
                margin-right: 10px;
            }
            
            .user-info {
                display: none;
            }
            
            .nav-menu {
                display: none;
                flex-direction: column;
                width: 100%;
                background: white;
                border-radius: 10px;
                padding: 15px;
                margin-top: 10px;
                box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
                border: 1px solid var(--border-light);
                order: 3;
            }
            
            .nav-menu.active {
                display: flex;
            }
            
            .nav-link {
                width: 100%;
                padding: 14px;
                justify-content: flex-start;
                font-size: 15px;
            }
            
            .score-stats {
                grid-template-columns: repeat(2, 1fr);
            }
            
            .action-buttons .btn {
                font-size: 14px;
                padding: 12px 15px;
            }
        }

        /* Prevent body scroll when modal is open */
        body.modal-open {
            overflow: hidden;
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
                <a href="index.jsp" class="nav-link">Home</a>
                <a href="mcq.jsp" class="nav-link active">MCQ Practice</a>
                <a href="hr.jsp" class="nav-link">HR Interview</a>
                <a href="coding.jsp" class="nav-link">Coding Practice</a>
                <a href="notes.jsp" class="nav-link">My Notes</a>
            </div>
            
            <!-- User Profile -->
            <div class="user-profile">
                <div class="user-avatar">
                    <%= userInitial %>
                </div>
                <div class="user-info">
                    <div class="user-name"><%= username %></div>
                    <div class="user-role">MCQ Practice</div>
                </div>
            </div>
        </div>
    </nav>

    <!-- Main Content -->
    <div class="container">
        <div class="test-content">
            <!-- Test Header -->
            <div class="test-header">
                <div class="test-title">
                    <h2>MCQ Practice Test</h2>
                    <p>Answer all questions. Click on an option to select your answer.</p>
                    <div class="job-role-badge">
                        <i class="fas fa-briefcase"></i> <%= jobRole %>
                    </div>
                </div>
            </div>

            <!-- Score Board -->
            <div class="score-board">
                <h3>Your Progress</h3>
                <div class="score-stats">
                    <div class="stat-item">
                        <div class="stat-label">Score</div>
                        <div class="stat-value" id="score">0</div>
                        <div style="font-size: 11px; color: var(--text-gray);">Max: <%= questions.size() %></div>
                    </div>
                    <div class="stat-item">
                        <div class="stat-label">Correct</div>
                        <div class="stat-value" id="correctCount">0</div>
                    </div>
                    <div class="stat-item">
                        <div class="stat-label">Incorrect</div>
                        <div class="stat-value" id="incorrectCount">0</div>
                    </div>
                    <div class="stat-item">
                        <div class="stat-label">Answered</div>
                        <div class="stat-value" id="answeredCount">0</div>
                        <div style="font-size: 11px; color: var(--text-gray);">Total: <%= questions.size() %></div>
                    </div>
                </div>
            </div>

            <!-- Questions Container -->
            <div class="questions-container">
                <% 
                int questionIndex = 1;
                for (Map<String, Object> question : questions) { 
                    String difficulty = (String) question.get("difficulty");
                    if (difficulty == null) difficulty = "Easy";
                    String difficultyClass = "difficulty-easy";
                    if ("Medium".equals(difficulty)) difficultyClass = "difficulty-medium";
                    else if ("Hard".equals(difficulty)) difficultyClass = "difficulty-hard";
                %>
                <div class="question-card" data-question-id="<%= question.get("id") %>" 
                     data-correct-answer="<%= question.get("correct_answer") %>">
                    <div class="question-header">
                        <div class="question-number">Q<%= questionIndex %></div>
                        <div class="difficulty <%= difficultyClass %>">
                            <%= difficulty %>
                        </div>
                    </div>
                    
                    <div class="question-text">
                        <%= question.get("question") %>
                    </div>
                    
                    <div class="options-container">
                        <div class="option" data-value="A">
                            <div class="option-label">A</div>
                            <div class="option-content"><%= question.get("option_a") != null ? question.get("option_a") : "" %></div>
                        </div>
                        <div class="option" data-value="B">
                            <div class="option-label">B</div>
                            <div class="option-content"><%= question.get("option_b") != null ? question.get("option_b") : "" %></div>
                        </div>
                        <div class="option" data-value="C">
                            <div class="option-label">C</div>
                            <div class="option-content"><%= question.get("option_c") != null ? question.get("option_c") : "" %></div>
                        </div>
                        <div class="option" data-value="D">
                            <div class="option-label">D</div>
                            <div class="option-content"><%= question.get("option_d") != null ? question.get("option_d") : "" %></div>
                        </div>
                    </div>
                </div>
                <% 
                    questionIndex++;
                } 
                %>
            </div>

            <!-- Action Buttons -->
            <div class="action-buttons">
                <button class="btn btn-reset" onclick="resetTest()">
                    <i class="fas fa-redo"></i> Reset Test
                </button>
                
                <button class="btn btn-submit" onclick="submitTest()">
                    <i class="fas fa-paper-plane"></i> Submit Test
                </button>
                
                <a href="index.jsp" class="btn btn-home">
                    <i class="fas fa-home"></i> Back to Home
                </a>
            </div>
        </div>
    </div>

    <!-- Results Modal -->
    <div class="modal" id="resultsModal">
        <div class="modal-content">
            <button class="modal-close" onclick="closeModal()">&times;</button>
            <h2 class="modal-title">Test Results</h2>
            
            <div class="score-percentage" id="finalPercentage">0%</div>
            
            <div class="result-stats">
                <div class="stat-row">
                    <span class="stat-label">Total Questions</span>
                    <span class="stat-value" id="finalTotal"><%= questions.size() %></span>
                </div>
                <div class="stat-row">
                    <span class="stat-label">Correct Answers</span>
                    <span class="stat-value" id="finalCorrect">0</span>
                </div>
                <div class="stat-row">
                    <span class="stat-label">Wrong Answers</span>
                    <span class="stat-value" id="finalWrong">0</span>
                </div>
                <div class="stat-row">
                    <span class="stat-label">Score</span>
                    <span class="stat-value" id="finalScore">0/<%= questions.size() %></span>
                </div>
                <div class="stat-row">
                    <span class="stat-label">Percentage</span>
                    <span class="stat-value" id="finalPercent">0%</span>
                </div>
            </div>
            
            <div style="text-align: center; margin-top: 20px;">
                <button class="btn btn-submit" onclick="saveScore()" style="margin-bottom: 15px; width: 100%;">
                    <i class="fas fa-save"></i> Save Score to Profile
                </button>
                <a href="mcq.jsp" class="btn btn-home" style="margin-top: 10px; width: 100%;">
                    <i class="fas fa-redo"></i> Take Another Test
                </a>
            </div>
        </div>
    </div>

    <!-- Footer -->
    <footer class="footer">
        <div class="footer-container">
            <p>&copy; 2024 NextHire. MCQ Practice Module</p>
            <p style="font-size: 12px; margin-top: 10px; color: rgba(255, 255, 255, 0.8);">
                Questions generated for: <strong><%= jobRole %></strong>
            </p>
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

        // Test state
        let score = 0;
        let correctCount = 0;
        let incorrectCount = 0;
        let answeredCount = 0;
        const totalQuestions = <%= questions.size() %>;
        const answers = {};

        // Initialize
        document.addEventListener('DOMContentLoaded', function() {
            setupOptionClickListeners();
            updateScoreBoard();
        });

        // Setup option click listeners
        function setupOptionClickListeners() {
            document.querySelectorAll('.option').forEach(option => {
                option.addEventListener('click', function() {
                    const questionCard = this.closest('.question-card');
                    const questionId = questionCard.dataset.questionId;
                    const correctAnswer = questionCard.dataset.correctAnswer;
                    const selectedValue = this.dataset.value;
                    
                    // Remove previous selection from this question
                    questionCard.querySelectorAll('.option').forEach(opt => {
                        opt.classList.remove('selected', 'correct', 'incorrect');
                    });
                    
                    // Mark this option as selected
                    this.classList.add('selected');
                    
                    // Show correct/incorrect
                    questionCard.querySelectorAll('.option').forEach(opt => {
                        if (opt.dataset.value === correctAnswer) {
                            opt.classList.add('correct');
                        }
                        if (opt.dataset.value === selectedValue && selectedValue !== correctAnswer) {
                            opt.classList.add('incorrect');
                        }
                    });
                    
                    // Update answer in storage
                    if (!answers[questionId]) {
                        answeredCount++;
                    }
                    
                    answers[questionId] = selectedValue;
                    
                    // Calculate new score
                    calculateScore();
                    updateScoreBoard();
                });
            });
        }

        // Calculate score
        function calculateScore() {
            score = 0;
            correctCount = 0;
            incorrectCount = 0;
            
            document.querySelectorAll('.question-card').forEach(card => {
                const questionId = card.dataset.questionId;
                const correctAnswer = card.dataset.correctAnswer;
                const userAnswer = answers[questionId];
                
                if (userAnswer) {
                    if (userAnswer === correctAnswer) {
                        score++;
                        correctCount++;
                    } else {
                        incorrectCount++;
                    }
                }
            });
        }

        // Update score board
        function updateScoreBoard() {
            document.getElementById('score').textContent = score;
            document.getElementById('correctCount').textContent = correctCount;
            document.getElementById('incorrectCount').textContent = incorrectCount;
            document.getElementById('answeredCount').textContent = answeredCount;
        }

        // Submit test
        function submitTest() {
            // Calculate final results
            const percentage = Math.round((score / totalQuestions) * 100);
            
            document.getElementById('finalCorrect').textContent = correctCount;
            document.getElementById('finalWrong').textContent = incorrectCount;
            document.getElementById('finalScore').textContent = score + '/' + totalQuestions;
            document.getElementById('finalPercentage').textContent = percentage + '%';
            document.getElementById('finalPercent').textContent = percentage + '%';
            
            // Show results modal
            const modal = document.getElementById('resultsModal');
            modal.style.display = 'flex';
            document.body.classList.add('modal-open');
            
            // Show alert
            alert(`Test Submitted!\n\nScore: ${score}/${totalQuestions}\nCorrect: ${correctCount}\nIncorrect: ${incorrectCount}\nPercentage: ${percentage}%`);
        }

        // Reset test
        function resetTest() {
            if (confirm('Reset all answers? All progress will be lost.')) {
                // Clear selections
                document.querySelectorAll('.option').forEach(option => {
                    option.classList.remove('selected', 'correct', 'incorrect');
                });
                
                // Reset variables
                score = 0;
                correctCount = 0;
                incorrectCount = 0;
                answeredCount = 0;
                
                // Clear answers object
                for (let key in answers) {
                    delete answers[key];
                }
                
                updateScoreBoard();
            }
        }

        // Close modal
        function closeModal() {
            document.getElementById('resultsModal').style.display = 'none';
            document.body.classList.remove('modal-open');
        }

        // Save score to database
        function saveScore() {
            const percentage = Math.round((score / totalQuestions) * 100);
            
            // Show loading
            const saveBtn = document.querySelector('#resultsModal .btn-submit');
            const originalText = saveBtn.innerHTML;
            saveBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Saving...';
            saveBtn.disabled = true;
            
            // Create form data
            const formData = new URLSearchParams();
            formData.append('userId', <%= userId %>);
            formData.append('score', score);
            formData.append('total', totalQuestions);
            formData.append('testType', 'mcq');
            formData.append('jobRole', '<%= jobRole %>');
            
            console.log('Saving score with data:', {
                userId: <%= userId %>,
                score: score,
                total: totalQuestions,
                testType: 'mcq',
                jobRole: '<%= jobRole %>'
            });
            
            // Send score to server
            fetch('saveScore', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded; charset=UTF-8',
                },
                body: formData.toString()
            })
            .then(response => {
                console.log('Response status:', response.status);
                if (!response.ok) {
                    throw new Error('Network response was not ok: ' + response.status);
                }
                return response.json();
            })
            .then(data => {
                console.log('Response data:', data);
                if (data.success) {
                    alert('✅ Score saved successfully to your profile!');
                    saveBtn.innerHTML = '<i class="fas fa-check"></i> Saved!';
                    saveBtn.style.background = '#06d6a0';
                    
                    // Automatically close modal after 1.5 seconds
                    setTimeout(() => {
                        closeModal();
                        // Reset button
                        saveBtn.innerHTML = originalText;
                        saveBtn.disabled = false;
                        saveBtn.style.background = '';
                    }, 1500);
                } else {
                    alert('❌ Failed to save score: ' + (data.message || 'Database error.'));
                    saveBtn.innerHTML = originalText;
                    saveBtn.disabled = false;
                }
            })
            .catch(error => {
                console.error('Error:', error);
                alert('⚠️ Network error: ' + error.message + '\nPlease check your connection and try again.');
                saveBtn.innerHTML = originalText;
                saveBtn.disabled = false;
            });
        }
    </script>
</body> 
</html>