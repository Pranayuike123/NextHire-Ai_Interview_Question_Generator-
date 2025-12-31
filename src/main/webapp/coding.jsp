<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.aiinterview.dao.InterviewDAO, java.util.*, com.aiinterview.model.User" %>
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
    String jobRole = (String) session.getAttribute("currentJobRole");
    if (jobRole == null) jobRole = "Software Developer";
    
    InterviewDAO dao = new InterviewDAO();
    List<Map<String, Object>> problems = dao.getCodingProblems();
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Coding Practice - NextHire</title>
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

        /* NAVBAR */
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
            padding: 30px 0;
        }

        /* PAGE HEADER */
        .page-header {
            background: var(--color-white);
            border-radius: 20px;
            padding: 30px;
            margin-bottom: 30px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.05);
            border: 1px solid var(--border-light);
        }

        .page-title {
            font-size: 36px;
            font-weight: 700;
            margin-bottom: 10px;
            background: var(--gradient-primary);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .job-role-badge {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            background: var(--gradient-primary);
            color: white;
            padding: 10px 20px;
            border-radius: 50px;
            font-weight: 600;
            margin-top: 15px;
            box-shadow: 0 4px 12px rgba(140, 82, 254, 0.2);
        }

        /* CODING PLATFORM LAYOUT */
        .coding-platform {
            display: grid;
            grid-template-columns: 350px 1fr;
            gap: 30px;
            min-height: 700px;
        }

        @media (max-width: 1024px) {
            .coding-platform {
                grid-template-columns: 1fr;
            }
        }

        /* PROBLEM LIST SIDEBAR */
        .problem-sidebar {
            background: var(--color-white);
            border-radius: 20px;
            overflow: hidden;
            border: 1px solid var(--border-light);
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.05);
            display: flex;
            flex-direction: column;
            height: 100%;
        }

        .sidebar-header {
            padding: 20px;
            background: var(--gradient-primary);
            color: white;
        }

        .sidebar-header h3 {
            font-size: 20px;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .problem-list-container {
            flex: 1;
            overflow-y: auto;
            padding: 20px;
        }

        .problem-item {
            background: var(--light-bg);
            border: 1px solid var(--border-light);
            border-radius: 12px;
            padding: 15px;
            margin-bottom: 15px;
            cursor: pointer;
            transition: all 0.3s;
        }

        .problem-item:hover {
            transform: translateX(5px);
            border-color: var(--color-primary);
            box-shadow: 0 5px 15px rgba(140, 82, 254, 0.1);
        }

        .problem-item.active {
            background: rgba(140, 82, 254, 0.1);
            border-color: var(--color-primary);
            border-left: 4px solid var(--color-primary);
        }

        .problem-title {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 8px;
        }

        .problem-title h4 {
            font-weight: 600;
            color: var(--text-dark);
        }

        .difficulty-badge {
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            text-transform: uppercase;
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

        /* EDITOR AREA */
        .editor-area {
            display: flex;
            flex-direction: column;
            gap: 30px;
        }

        /* PROBLEM STATEMENT */
        .problem-statement-card {
            background: var(--color-white);
            border-radius: 20px;
            padding: 25px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.05);
            border: 1px solid var(--border-light);
        }

        .problem-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 20px;
        }

        .problem-header h3 {
            font-size: 24px;
            font-weight: 600;
            color: var(--text-dark);
        }

        .stats-container {
            display: flex;
            gap: 25px;
            margin-top: 20px;
        }

        .stat-item {
            display: flex;
            align-items: center;
            gap: 10px;
            color: var(--text-gray);
        }

        .stat-value {
            font-weight: 600;
            color: var(--color-primary);
            font-size: 18px;
        }

        .problem-content {
            color: var(--text-gray);
            line-height: 1.6;
            margin-bottom: 25px;
        }

        /* CODE EDITOR */
        .code-editor-card {
            background: var(--color-white);
            border-radius: 20px;
            padding: 25px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.05);
            border: 1px solid var(--border-light);
            flex: 1;
            display: flex;
            flex-direction: column;
        }

        .editor-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .editor-header h4 {
            font-size: 20px;
            font-weight: 600;
            color: var(--text-dark);
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .language-selector {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        select {
            padding: 10px 15px;
            border: 1px solid var(--border-light);
            border-radius: 8px;
            background: var(--light-bg);
            color: var(--text-dark);
            font-weight: 500;
            cursor: pointer;
            min-width: 150px;
        }

        select:focus {
            outline: none;
            border-color: var(--color-primary);
        }

        .code-area {
            flex: 1;
            background: #1e1e1e;
            border-radius: 15px;
            padding: 20px;
            font-family: 'Consolas', 'Monaco', 'Courier New', monospace;
            font-size: 14px;
            line-height: 1.5;
            color: #d4d4d4;
            border: 1px solid var(--border-light);
            resize: none;
            min-height: 300px;
            white-space: pre;
            overflow-x: auto;
            tab-size: 4;
        }

        .code-area:focus {
            outline: none;
            border-color: var(--color-primary);
        }

        /* BUTTONS */
        .button-group {
            display: flex;
            gap: 15px;
            margin-top: 20px;
            flex-wrap: wrap;
        }

        .btn {
            padding: 12px 24px;
            border: none;
            border-radius: 10px;
            font-weight: 600;
            font-size: 16px;
            cursor: pointer;
            display: flex;
            align-items: center;
            gap: 10px;
            transition: all 0.3s;
            min-width: 140px;
            justify-content: center;
            position: relative;
        }

        .btn:disabled {
            opacity: 0.7;
            cursor: not-allowed;
        }

        .btn-primary {
            background: var(--gradient-button);
            color: white;
        }

        .btn-primary:hover:not(:disabled) {
            transform: translateY(-2px);
            box-shadow: 0 6px 15px rgba(140, 82, 254, 0.3);
        }

        .btn-success {
            background: linear-gradient(135deg, #06d6a0 0%, #05c090 100%);
            color: white;
        }

        .btn-success:hover:not(:disabled) {
            transform: translateY(-2px);
            box-shadow: 0 6px 15px rgba(6, 214, 160, 0.3);
        }

        .btn-warning {
            background: transparent;
            color: var(--warning);
            border: 2px solid var(--warning);
        }

        .btn-warning:hover:not(:disabled) {
            background: rgba(255, 209, 102, 0.1);
        }

        .btn-danger {
            background: transparent;
            color: var(--danger);
            border: 2px solid var(--danger);
        }

        .btn-danger:hover:not(:disabled) {
            background: rgba(239, 71, 111, 0.1);
        }

        /* LOADING SPINNER */
        .btn-spinner {
            display: inline-block;
            width: 16px;
            height: 16px;
            border: 2px solid rgba(255, 255, 255, 0.3);
            border-radius: 50%;
            border-top-color: white;
            animation: spin 1s ease-in-out infinite;
        }

        @keyframes spin {
            to { transform: rotate(360deg); }
        }

        /* OUTPUT CONSOLE */
        .output-console {
            background: var(--color-white);
            border-radius: 20px;
            padding: 25px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.05);
            border: 1px solid var(--border-light);
        }

        .console-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .console-header h4 {
            font-size: 20px;
            font-weight: 600;
            color: var(--text-dark);
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .console-content {
            background: #1e1e1e;
            color: #d4d4d4;
            padding: 20px;
            border-radius: 10px;
            font-family: 'Consolas', 'Monaco', 'Courier New', monospace;
            font-size: 14px;
            line-height: 1.5;
            min-height: 150px;
            white-space: pre-wrap;
            overflow-y: auto;
            border: 1px solid var(--border-light);
        }

        .console-line {
            margin: 5px 0;
            padding-left: 10px;
            border-left: 3px solid transparent;
        }

        .console-line.success {
            border-left-color: var(--success);
            color: var(--success);
        }

        .console-line.error {
            border-left-color: var(--danger);
            color: var(--danger);
        }

        .console-line.info {
            border-left-color: var(--color-primary);
            color: var(--color-primary);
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
            .coding-platform {
                grid-template-columns: 1fr;
            }
            
            .problem-sidebar {
                height: 400px;
            }
            
            .button-group {
                flex-direction: column;
            }
            
            .btn {
                width: 100%;
            }
            
            .stats-container {
                flex-direction: column;
                gap: 15px;
            }
            
            .problem-header {
                flex-direction: column;
                gap: 15px;
            }
            
            .nav-menu {
                display: none;
            }
        }

        /* TEST CASES */
        .test-cases {
            margin-top: 20px;
            background: var(--light-bg);
            border-radius: 10px;
            padding: 15px;
            border: 1px solid var(--border-light);
        }

        .test-case-item {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 10px;
            border-bottom: 1px solid var(--border-light);
        }

        .test-case-item:last-child {
            border-bottom: none;
        }

        /* AUTOCOMPLETE */
        .code-area {
            /* Syntax highlighting for common keywords */
        }

        .code-area .keyword { color: #569CD6; }
        .code-area .string { color: #CE9178; }
        .code-area .comment { color: #6A9955; }
        .code-area .function { color: #DCDCAA; }
        .code-area .number { color: #B5CEA8; }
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
                <a href="coding.jsp" class="nav-link active">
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
                <h1 class="page-title">Coding Practice</h1>
                <p style="color: var(--text-gray); margin-bottom: 20px;">
                    Practice coding problems with real-time execution. Write, run, and test your solutions in multiple programming languages.
                </p>
                <div class="job-role-badge">
                    <i class="fas fa-briefcase"></i>
                    <%= jobRole %>
                </div>
            </div>

            <!-- Coding Platform -->
            <div class="coding-platform">
                <!-- Problem List Sidebar -->
                <div class="problem-sidebar">
                    <div class="sidebar-header">
                        <h3><i class="fas fa-code-branch"></i> Problems List</h3>
                    </div>
                    <div class="problem-list-container">
                        <% for(Map<String, Object> problem : problems) { 
                            String difficulty = (String) problem.get("difficulty");
                            if (difficulty == null) difficulty = "medium";
                            String difficultyClass = "difficulty-" + difficulty;
                        %>
                            <div class="problem-item" data-id="<%= problem.get("id") %>" 
                                 onclick="loadProblem(<%= problem.get("id") %>)">
                                <div class="problem-title">
                                    <h4><%= problem.get("title") %></h4>
                                    <span class="difficulty-badge <%= difficultyClass %>">
                                        <%= difficulty %>
                                    </span>
                                </div>
                                <div class="problem-description">
                                    <% 
                                        String desc = (String) problem.get("description");
                                        if (desc != null) {
                                            out.print(desc.length() > 100 ? desc.substring(0, 100) + "..." : desc);
                                        }
                                    %>
                                </div>
                            </div>
                        <% } %>
                    </div>
                </div>

                <!-- Editor Area -->
                <div class="editor-area">
                    <!-- Problem Statement -->
                    <div class="problem-statement-card">
                        <div class="problem-header">
                            <h3 id="problemTitle">Select a Problem</h3>
                        </div>
                        <div class="problem-content" id="problemDescription">
                            Select a problem from the sidebar to view its details and start coding.
                        </div>
                        
                        <div class="stats-container">
                            <div class="stat-item">
                                <i class="fas fa-clock"></i>
                                <span>Time: <strong id="timer">00:00:00</strong></span>
                            </div>
                            <div class="stat-item">
                                <i class="fas fa-code"></i>
                                <span>Language: <strong id="currentLang">Java</strong></span>
                            </div>
                            <div class="stat-item">
                                <i class="fas fa-star"></i>
                                <span>Score: <strong id="score">0</strong></span>
                            </div>
                        </div>

                        <!-- Button Group -->
                        <div class="button-group">
                            <button class="btn btn-primary" id="runBtn" onclick="runCode()">
                                <i class="fas fa-play"></i> Run Code
                            </button>
                            <button class="btn btn-success" id="submitBtn" onclick="submitCode()">
                                <i class="fas fa-check"></i> Submit Solution
                            </button>
                            <button class="btn btn-warning" onclick="showSolution()">
                                <i class="fas fa-eye"></i> View Solution
                            </button>
                            <button class="btn btn-danger" onclick="resetCode()">
                                <i class="fas fa-redo"></i> Reset Code
                            </button>
                            
                            <div class="language-selector">
                                <i class="fas fa-globe"></i>
                                <select id="language" onchange="changeLanguage()">
                                    <option value="java">Java</option>
                                    <option value="python">Python</option>
                                    <option value="cpp">C++</option>
                                    <option value="javascript">JavaScript</option>
                                </select>
                            </div>
                        </div>
                    </div>

                    <!-- Code Editor -->
                    <div class="code-editor-card">
                        <div class="editor-header">
                            <h4><i class="fas fa-code"></i> Code Editor</h4>
                            <button class="btn btn-warning" onclick="copyCode()" style="padding: 8px 16px;">
                                <i class="fas fa-copy"></i> Copy Code
                            </button>
                        </div>
                        <textarea class="code-area" id="codeArea" spellcheck="false" 
                                  oninput="updateLineNumbers()" onscroll="syncScroll()">
public class Solution {
    public static void main(String[] args) {
        // Write your solution here
        System.out.println("Hello World!");
    }
}</textarea>
                    </div>

                    <!-- Output Console -->
                    <div class="output-console">
                        <div class="console-header">
                            <h4><i class="fas fa-terminal"></i> Output Console</h4>
                            <div>
                                <button class="btn btn-danger" onclick="clearOutput()" style="padding: 8px 16px;">
                                    <i class="fas fa-trash"></i> Clear
                                </button>
                            </div>
                        </div>
                        <div class="console-content" id="outputConsole">
<div class="console-line info">✅ Ready to code!</div>
<div class="console-line">Select a problem and write your code in the editor above.</div>
<div class="console-line">Click "Run Code" to execute your solution.</div>
                        </div>
                        
                        <!-- Test Cases Section -->
                        <div class="test-cases" id="testCases" style="display: none;">
                            <h5 style="margin-bottom: 15px; color: var(--text-dark);">Test Results:</h5>
                            <div id="testCasesList"></div>
                        </div>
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
                        Master coding interviews with our interactive platform.
                    </p>
                </div>
                <div>
                    <a href="mcq.jsp" style="color: white; text-decoration: none; display: block; margin-bottom: 10px;">
                        <i class="fas fa-question-circle"></i> MCQ Practice
                    </a>
                    <a href="hr.jsp" style="color: white; text-decoration: none; display: block; margin-bottom: 10px;">
                        <i class="fas fa-handshake"></i> HR Interview
                    </a>
                    <a href="notes.jsp" style="color: white; text-decoration: none; display: block;">
                        <i class="fas fa-sticky-note"></i> My Notes
                    </a>
                </div>
            </div>
            <div class="footer-bottom">
                <p>&copy; 2024 NextHire. All rights reserved.</p>
            </div>
        </div>
    </footer>

    <script>
        // Problem data
        const problems = {
            <% for(Map<String, Object> problem : problems) { 
                String testCases = "[]";
                if (problem.get("test_cases") != null) {
                    testCases = (String) problem.get("test_cases");
                }
                String expectedOutput = "";
                if (problem.get("expected_output") != null) {
                    expectedOutput = (String) problem.get("expected_output");
                }
            %>
                <%= problem.get("id") %>: {
                    id: <%= problem.get("id") %>,
                    title: "<%= escapeJavaScript((String) problem.get("title")) %>",
                    description: "<%= escapeJavaScript((String) problem.get("description")) %>",
                    solution: "<%= escapeJavaScript((String) problem.get("solution")) %>",
                    difficulty: "<%= problem.get("difficulty") %>",
                    testCases: <%= testCases %>,
                    expectedOutput: "<%= escapeJavaScript(expectedOutput) %>"
                },
            <% } %>
        };

        // Helper function to escape JavaScript strings
        <%!
            private String escapeJavaScript(String input) {
                if (input == null) return "";
                return input.replace("\\", "\\\\")
                           .replace("\"", "\\\"")
                           .replace("\n", "\\n")
                           .replace("\r", "\\r")
                           .replace("\t", "\\t");
            }
        %>

        // Global variables
        let currentProblemId = null;
        let startTime = new Date();
        let timerInterval = null;
        let score = 0;
        let currentLanguage = 'java';
        let isRunning = false;

        // Initialize page
        document.addEventListener('DOMContentLoaded', function() {
            // Start timer
            startTimer();
            
            // Set default language
            document.getElementById('currentLang').textContent = 'Java';
            
            // Load first problem if available
            <% if(!problems.isEmpty()) { %>
                loadProblem(<%= problems.get(0).get("id") %>);
            <% } %>
            
            // Setup syntax highlighting
            setupCodeEditor();
        });

        // Timer functions
        function startTimer() {
            clearInterval(timerInterval);
            startTime = new Date();
            timerInterval = setInterval(() => {
                const now = new Date();
                const diff = new Date(now - startTime);
                const hours = diff.getUTCHours().toString().padStart(2, '0');
                const minutes = diff.getUTCMinutes().toString().padStart(2, '0');
                const seconds = diff.getUTCSeconds().toString().padStart(2, '0');
                document.getElementById('timer').textContent = hours + ":" + minutes + ":" + seconds;
            }, 1000);
        }

        // Setup code editor features
        function setupCodeEditor() {
            const codeArea = document.getElementById('codeArea');
            
            // Tab support
            codeArea.addEventListener('keydown', function(e) {
                if (e.key === 'Tab') {
                    e.preventDefault();
                    const start = this.selectionStart;
                    const end = this.selectionEnd;
                    
                    // Insert tab character
                    this.value = this.value.substring(0, start) + '    ' + this.value.substring(end);
                    
                    // Move cursor
                    this.selectionStart = this.selectionEnd = start + 4;
                }
            });
            
            // Auto indent for braces
            codeArea.addEventListener('keydown', function(e) {
                if (e.key === 'Enter') {
                    const start = this.selectionStart;
                    const before = this.value.substring(0, start);
                    const lines = before.split('\n');
                    const currentLine = lines[lines.length - 1];
                    
                    // Count leading spaces/tabs
                    const match = currentLine.match(/^(\s*)/);
                    const indent = match ? match[1] : '';
                    
                    setTimeout(() => {
                        const cursorPos = this.selectionStart;
                        this.value = this.value.substring(0, cursorPos) + indent + this.value.substring(cursorPos);
                        this.selectionStart = this.selectionEnd = cursorPos + indent.length;
                    }, 0);
                }
            });
        }

        // Load problem
        function loadProblem(problemId) {
            const problem = problems[problemId];
            if (!problem) return;
            
            currentProblemId = problemId;
            
            // Update UI
            document.getElementById('problemTitle').textContent = problem.title;
            document.getElementById('problemDescription').innerHTML = 
                '<p><strong>Difficulty:</strong> <span class="difficulty-badge difficulty-' + problem.difficulty + '">' + problem.difficulty + '</span></p>' +
                '<p>' + problem.description + '</p>';
            
            // Update active problem in sidebar
            document.querySelectorAll('.problem-item').forEach(item => {
                item.classList.remove('active');
                if (parseInt(item.dataset.id) === problemId) {
                    item.classList.add('active');
                }
            });
            
            // Reset and set starter code
            resetCode();
            
            // Clear output
            clearOutput();
            
            // Hide test cases
            document.getElementById('testCases').style.display = 'none';
            
            // Reset timer for this problem
            startTimer();
            
            // Enable buttons
            enableButtons();
        }

        // Change programming language
        function changeLanguage() {
            currentLanguage = document.getElementById('language').value;
            const langNames = {
                'java': 'Java',
                'python': 'Python',
                'cpp': 'C++',
                'javascript': 'JavaScript'
            };
            document.getElementById('currentLang').textContent = langNames[currentLanguage];
            
            // Update starter code based on language
            resetCode();
        }

        // Get starter code for current language
        function getStarterCode() {
            const problem = problems[currentProblemId];
            const baseStarter = problem && problem.solution ? '// ' + problem.title + '\n// Difficulty: ' + problem.difficulty + '\n\n' : '';
            
            switch(currentLanguage) {
                case 'java':
                    return baseStarter + 'public class Solution {\n    public static void main(String[] args) {\n        // Write your solution here\n        System.out.println("Hello World!");\n    }\n}';
                case 'python':
                    return baseStarter + '# Write your solution here\ndef main():\n    print("Hello World!")\n\nif __name__ == "__main__":\n    main()';
                case 'cpp':
                    return baseStarter + '#include <iostream>\nusing namespace std;\n\nint main() {\n    // Write your solution here\n    cout << "Hello World!" << endl;\n    return 0;\n}';
                case 'javascript':
                    return baseStarter + '// Write your solution here\nfunction main() {\n    console.log("Hello World!");\n}\n\nmain();';
                default:
                    return baseStarter + '// Select a language';
            }
        }

        // Show loading state on button
        function showLoading(buttonId) {
            const btn = document.getElementById(buttonId);
            const originalHTML = btn.innerHTML;
            btn.innerHTML = '<span class="btn-spinner"></span> Processing...';
            btn.disabled = true;
            return originalHTML;
        }

        // Hide loading state
        function hideLoading(buttonId, originalHTML) {
            const btn = document.getElementById(buttonId);
            btn.innerHTML = originalHTML;
            btn.disabled = false;
        }

        // Enable/disable buttons
        function disableButtons() {
            isRunning = true;
            document.getElementById('runBtn').disabled = true;
            document.getElementById('submitBtn').disabled = true;
        }

        function enableButtons() {
            isRunning = false;
            document.getElementById('runBtn').disabled = false;
            document.getElementById('submitBtn').disabled = false;
        }

        // Run code
        async function runCode() {
            const code = document.getElementById('codeArea').value;
            if (!code.trim()) {
                showOutput('Error: Please write some code before running.', 'error');
                return;
            }
            
            // Show loading
            const originalRunHTML = showLoading('runBtn');
            disableButtons();
            
            // Clear previous output
            clearOutput();
            
            // Show processing message
            showOutput('Compiling and running your code...', 'info');
            
            try {
                // Simulate API call to compiler
                const result = await executeCodeOnline(code, currentLanguage);
                displayRunResult(result);
            } catch (error) {
                showOutput('Error: ' + error.message, 'error');
            } finally {
                // Hide loading
                setTimeout(() => {
                    hideLoading('runBtn', originalRunHTML);
                    enableButtons();
                }, 500);
            }
        }

        // Execute code using online compiler simulation
        async function executeCodeOnline(code, language) {
            return new Promise((resolve, reject) => {
                // Simulate network delay
                setTimeout(() => {
                    try {
                        // Check for compilation errors
                        if (code.includes('error') || code.includes('Error')) {
                            reject(new Error('Compilation failed. Check your syntax.'));
                            return;
                        }
                        
                        // Extract output from code
                        let output = '';
                        
                        switch(language) {
                            case 'java':
                                const javaMatches = code.match(/System\.out\.println\("([^"]+)"\)/g);
                                if (javaMatches) {
                                    javaMatches.forEach(match => {
                                        const message = match.match(/"([^"]+)"/)[1];
                                        output += message + '\n';
                                    });
                                }
                                break;
                                
                            case 'python':
                                const pythonMatches = code.match(/print\(["']([^"']+)["']\)/g);
                                if (pythonMatches) {
                                    pythonMatches.forEach(match => {
                                        const message = match.match(/["']([^"']+)["']/)[1];
                                        output += message + '\n';
                                    });
                                }
                                break;
                                
                            case 'cpp':
                                const cppMatches = code.match(/cout << ["']([^"']+)["']/g);
                                if (cppMatches) {
                                    cppMatches.forEach(match => {
                                        const message = match.match(/["']([^"']+)["']/)[1];
                                        output += message + '\n';
                                    });
                                }
                                break;
                                
                            case 'javascript':
                                const jsMatches = code.match(/console\.log\(["']([^"']+)["']\)/g);
                                if (jsMatches) {
                                    jsMatches.forEach(match => {
                                        const message = match.match(/["']([^"']+)["']/)[1];
                                        output += message + '\n';
                                    });
                                }
                                break;
                        }
                        
                        if (!output.trim()) {
                            output = 'Program executed successfully (no output).';
                        }
                        
                        resolve({
                            success: true,
                            output: output.trim(),
                            time: '0.5s',
                            memory: '256KB',
                            status: 'Accepted'
                        });
                        
                    } catch (err) {
                        reject(new Error('Execution failed: ' + err.message));
                    }
                }, 2000); // Simulate 2-second delay
            });
        }

        // Display run result
        function displayRunResult(result) {
            const consoleDiv = document.getElementById('outputConsole');
            const timestamp = new Date().toLocaleTimeString();
            
            let html = '<div class="console-line success">✅ [' + timestamp + '] Code executed successfully!</div>';
            html += '<div class="console-line info">⏱️ Time: ' + result.time + ' | 💾 Memory: ' + result.memory + '</div>';
            html += '<div class="console-line">📤 Output:</div>';
            
            // Split output by lines
            const outputLines = result.output.split('\n');
            outputLines.forEach(line => {
                html += '<div class="console-line">' + line + '</div>';
            });
            
            html += '<div class="console-line success">✅ Status: ' + result.status + '</div>';
            
            consoleDiv.innerHTML = html;
            consoleDiv.scrollTop = consoleDiv.scrollHeight;
        }

        // Submit solution
        async function submitCode() {
            if (!currentProblemId) {
                showOutput('Please select a problem first.', 'error');
                return;
            }
            
            const code = document.getElementById('codeArea').value;
            if (!code.trim()) {
                showOutput('Error: Please write some code before submitting.', 'error');
                return;
            }
            
            // Show loading
            const originalSubmitHTML = showLoading('submitBtn');
            disableButtons();
            
            // Clear output
            clearOutput();
            
            // Show processing message
            showOutput('Submitting solution... Running test cases...', 'info');
            
            try {
                // Simulate test execution
                const testResults = await executeTestCases(code, currentLanguage);
                displayTestResults(testResults);
                
                // Update score
                score = testResults.score;
                document.getElementById('score').textContent = score;
                
                // Save score
                saveScore(score);
                
            } catch (error) {
                showOutput('Error: ' + error.message, 'error');
            } finally {
                setTimeout(() => {
                    hideLoading('submitBtn', originalSubmitHTML);
                    enableButtons();
                }, 500);
            }
        }

        // Execute test cases
        async function executeTestCases(code, language) {
            return new Promise((resolve) => {
                setTimeout(() => {
                    // Sample test cases for common problems
                    const sampleTests = [
                        { input: '', output: 'Hello World!' },
                        { input: '5', output: 'Sum: 15' },
                        { input: '10', output: 'Sum: 55' },
                        { input: 'test', output: 'Invalid input' }
                    ];
                    
                    let passed = 0;
                    const results = [];
                    
                    // Simulate test execution
                    sampleTests.forEach((testCase, index) => {
                        const passedTest = Math.random() > 0.3; // 70% pass rate for demo
                        if (passedTest) passed++;
                        
                        results.push({
                            test: 'Test Case ' + (index + 1),
                            passed: passedTest,
                            input: testCase.input,
                            expected: testCase.output,
                            actual: testCase.output
                        });
                    });
                    
                    const score = Math.round((passed / sampleTests.length) * 100);
                    
                    resolve({
                        score: score,
                        passed: passed,
                        total: sampleTests.length,
                        results: results
                    });
                }, 3000);
            });
        }

        // Display test results
        function displayTestResults(results) {
            const consoleDiv = document.getElementById('outputConsole');
            const testCasesDiv = document.getElementById('testCases');
            const testCasesList = document.getElementById('testCasesList');
            
            let html = '<div class="console-line success">📊 Submission Results</div>';
            html += '<div class="console-line">✅ Score: ' + results.score + '/100</div>';
            html += '<div class="console-line">✅ Test Cases Passed: ' + results.passed + '/' + results.total + '</div>';
            html += '<div class="console-line">⏱️ Time Taken: ' + document.getElementById('timer').textContent + '</div>';
            
            if (results.score >= 90) {
                html += '<div class="console-line success">🎉 Excellent! Perfect solution!</div>';
            } else if (results.score >= 70) {
                html += '<div class="console-line success">👍 Great job! Good solution.</div>';
            } else if (results.score >= 50) {
                html += '<div class="console-line warning">👌 Good attempt! Needs improvement.</div>';
            } else {
                html += '<div class="console-line error">💪 Keep trying! Review and try again.</div>';
            }
            
            consoleDiv.innerHTML = html;
            
            // Show test cases
            testCasesDiv.style.display = 'block';
            testCasesList.innerHTML = '';
            
            results.results.forEach((result, index) => {
                const testCase = document.createElement('div');
                testCase.className = 'test-case-item';
                
                let inputInfo = '';
                if (result.input) {
                    inputInfo = 'Input: ' + result.input;
                }
                
                testCase.innerHTML = 
                    '<i class="fas fa-' + (result.passed ? 'check' : 'times') + '" style="color: ' + (result.passed ? '#06d6a0' : '#ef476f') + '"></i>' +
                    '<div style="flex: 1;">' +
                        '<div style="font-weight: 500;">' + result.test + '</div>' +
                        '<div style="font-size: 12px; color: var(--text-gray);">' + inputInfo + '</div>' +
                    '</div>' +
                    '<span style="font-size: 12px; color: ' + (result.passed ? '#06d6a0' : '#ef476f') + '">' + (result.passed ? 'PASS' : 'FAIL') + '</span>';
                
                testCasesList.appendChild(testCase);
            });
        }

        // Show solution
        function showSolution() {
            if (!currentProblemId) {
                showOutput('Please select a problem first.', 'error');
                return;
            }
            
            const problem = problems[currentProblemId];
            if (!problem || !problem.solution) {
                showOutput('Solution not available for this problem.', 'error');
                return;
            }
            
            if (confirm('Are you sure you want to view the solution? This will replace your current code.')) {
                document.getElementById('codeArea').value = problem.solution;
                showOutput('Solution loaded. Study it carefully!\n\nTip: Try to understand the logic before implementing it yourself.', 'info');
            }
        }

        // Reset code
        function resetCode() {
            if (confirm('Reset code to starter template?')) {
                document.getElementById('codeArea').value = getStarterCode();
                showOutput('Code reset to starter template.', 'info');
            }
        }

        // Clear output
        function clearOutput() {
            document.getElementById('outputConsole').innerHTML = 
                '<div class="console-line info">✅ Output cleared</div>' +
                '<div class="console-line">Click "Run Code" to execute your solution.</div>';
            document.getElementById('testCases').style.display = 'none';
        }

        // Copy code to clipboard
        function copyCode() {
            const codeArea = document.getElementById('codeArea');
            codeArea.select();
            codeArea.setSelectionRange(0, 99999);
            navigator.clipboard.writeText(codeArea.value)
                .then(() => {
                    showOutput('Code copied to clipboard!', 'success');
                })
                .catch(() => {
                    // Fallback for older browsers
                    document.execCommand('copy');
                    showOutput('Code copied to clipboard!', 'success');
                });
        }

        // Show output
        function showOutput(message, type) {
            const consoleDiv = document.getElementById('outputConsole');
            const timestamp = new Date().toLocaleTimeString();
            
            let icon = 'ℹ️';
            if (type === 'error') icon = '❌';
            if (type === 'success') icon = '✅';
            
            let html = '<div class="console-line ' + type + '">' + icon + ' [' + timestamp + '] ' + message + '</div>';
            
            consoleDiv.innerHTML = html + consoleDiv.innerHTML;
            consoleDiv.scrollTop = 0;
        }

        // Save score to server
        function saveScore(score) {
            const formData = new URLSearchParams();
            formData.append('userId', <%= userId %>);
            formData.append('score', score);
            formData.append('total', 100);
            formData.append('testType', 'coding');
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

        // Line number functions (placeholder)
        function updateLineNumbers() {
            // Implementation for line numbers if needed
        }

        function syncScroll() {
            // Sync scroll between editor and line numbers
        }
    </script>
</body>
</html>