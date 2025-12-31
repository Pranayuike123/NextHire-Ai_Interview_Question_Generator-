<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - AI Interview Generator</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --gradient-primary: linear-gradient(135deg, #E0D1FF 0%, #8C52FE 100%);
            --gradient-secondary: linear-gradient(135deg, #8C52FE 0%, #4A2B8F 100%);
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
            --danger: #ef476f;
        }

        * { 
            margin: 0; 
            padding: 0; 
            box-sizing: border-box; 
            font-family: 'Inter', sans-serif; 
        }
        
        body { 
            background: var(--light-bg);
            display: flex; 
            justify-content: center; 
            align-items: center; 
            min-height: 100vh; 
            padding: 20px; 
            color: var(--text-dark);
        }
        
        .login-container { 
            background: var(--color-white); 
            padding: 40px; 
            border-radius: 20px; 
            box-shadow: 0 10px 40px rgba(0,0,0,0.1); 
            width: 100%;
            max-width: 450px; 
            border: 1px solid var(--border-light);
            position: relative;
            overflow: hidden;
        }

        .login-container::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 4px;
            background: var(--gradient-primary);
        }
        
        .logo { 
            text-align: center; 
            font-size: 32px; 
            font-weight: 700; 
            margin-bottom: 30px; 
            background: var(--gradient-primary);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 12px;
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
        
        .form-group { 
            margin-bottom: 24px; 
        }
        
        .form-group label { 
            display: block; 
            margin-bottom: 8px; 
            color: var(--text-dark); 
            font-weight: 500; 
            font-size: 14px; 
        }
        
        .form-control { 
            width: 100%; 
            padding: 14px 16px; 
            background: var(--light-bg); 
            border: 1px solid var(--border-light); 
            border-radius: 10px; 
            font-size: 14px; 
            transition: all 0.3s; 
            color: var(--text-dark);
        }
        
        .form-control:focus { 
            outline: none; 
            border-color: var(--color-primary); 
            box-shadow: 0 0 0 3px rgba(140, 82, 254, 0.1); 
        }
        
        .btn { 
            width: 100%; 
            padding: 15px; 
            background: var(--gradient-primary); 
            color: white; 
            border: none; 
            border-radius: 10px; 
            cursor: pointer; 
            font-size: 15px; 
            font-weight: 600; 
            transition: all 0.3s; 
            margin-top: 10px; 
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }
        
        .btn:hover { 
            transform: translateY(-2px); 
            box-shadow: 0 8px 20px rgba(140, 82, 254, 0.25); 
        }
        
        .btn-google { 
            background: white; 
            color: var(--text-dark); 
            border: 1px solid var(--border-light); 
            display: flex; 
            align-items: center; 
            justify-content: center; 
            gap: 12px; 
            margin-top: 20px; 
        }
        
        .btn-google:hover { 
            background: var(--light-bg); 
            border-color: var(--color-primary);
            transform: translateY(-2px); 
            box-shadow: 0 8px 20px rgba(0,0,0,0.1); 
        }
        
        .google-logo {
            width: 20px;
            height: 20px;
            background: conic-gradient(from -45deg, #ea4335 110deg, #4285f4 90deg 180deg, #34a853 180deg 270deg, #fbbc05 270deg) 73% 55%/150% 150% no-repeat;
            border-radius: 3px;
            position: relative;
        }
        
        .google-logo::before {
            content: '';
            position: absolute;
            width: 10px;
            height: 10px;
            border-right: 2px solid white;
            border-bottom: 2px solid white;
            top: 5px;
            left: 5px;
        }
        
        .message { 
            padding: 15px 20px; 
            border-radius: 10px; 
            margin-bottom: 25px; 
            text-align: center; 
            font-size: 14px; 
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }
        
        .error { 
            background: linear-gradient(135deg, #ffebee 0%, #ffcdd2 100%); 
            color: #d32f2f; 
            border: 1px solid #ffcdd2; 
        }
        
        .success { 
            background: linear-gradient(135deg, #e8f5e9 0%, #c8e6c9 100%); 
            color: #388e3c; 
            border: 1px solid #c8e6c9; 
        }
        
        .divider { 
            display: flex; 
            align-items: center; 
            margin: 25px 0; 
            color: var(--text-gray);
            font-size: 14px; 
        }
        
        .divider::before, 
        .divider::after { 
            content: ""; 
            flex: 1; 
            border-bottom: 1px solid var(--border-light); 
        }
        
        .divider span { 
            padding: 0 15px; 
            color: var(--text-gray);
            opacity: 0.7;
        }
        
        .links { 
            text-align: center; 
            margin-top: 30px; 
            padding-top: 20px; 
            border-top: 1px solid var(--border-light); 
        }
        
        .links p {
            margin-bottom: 10px;
            color: var(--text-gray);
            font-size: 14px;
        }
        
        .links a { 
            color: var(--color-primary); 
            text-decoration: none; 
            font-size: 14px; 
            font-weight: 500;
            transition: all 0.3s; 
        }
        
        .links a:hover { 
            text-decoration: underline; 
        }
        
        .demo-note { 
            background: #fff8e1; 
            color: #ff8f00; 
            padding: 12px; 
            border-radius: 8px; 
            font-size: 12px; 
            margin-top: 20px; 
            text-align: center; 
            border: 1px solid #ffe082; 
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }
        
        .password-toggle {
            position: absolute;
            right: 16px;
            top: 50%;
            transform: translateY(-50%);
            background: none;
            border: none;
            color: var(--text-gray);
            cursor: pointer;
            font-size: 16px;
        }
        
        .password-container {
            position: relative;
        }

        /* Responsive Styles */
        @media (max-width: 480px) {
            .login-container { 
                padding: 30px 20px; 
                border-radius: 15px; 
            }
            
            .logo { 
                font-size: 28px; 
                margin-bottom: 25px; 
            }
            
            .logo-icon {
                width: 38px;
                height: 38px;
            }
            
            .form-control { 
                padding: 12px 14px; 
                font-size: 13px; 
            }
            
            .btn { 
                padding: 14px; 
                font-size: 14px; 
            }
            
            .message { 
                padding: 12px 15px; 
                font-size: 13px; 
            }
            
            .links { 
                margin-top: 25px; 
                padding-top: 15px; 
            }
        }

        @media (max-width: 360px) {
            .login-container { 
                padding: 25px 15px; 
            }
            
            .logo { 
                font-size: 24px; 
                flex-direction: column;
                gap: 8px;
            }
            
            .divider span { 
                padding: 0 10px; 
                font-size: 12px;
            }
        }

        /* Animation */
        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .login-container {
            animation: fadeIn 0.5s ease;
        }

        /* Footer link similar to notes.jsp */
        .footer-link {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            color: var(--text-gray);
            text-decoration: none;
            padding: 8px 12px;
            border-radius: 8px;
            transition: all 0.3s;
        }

        .footer-link:hover {
            color: var(--color-primary);
            background: var(--light-bg);
        }

        /* Input focus animation */
        .form-control:focus {
            animation: pulse 0.5s ease;
        }

        @keyframes pulse {
            0% { box-shadow: 0 0 0 0 rgba(140, 82, 254, 0.4); }
            70% { box-shadow: 0 0 0 6px rgba(140, 82, 254, 0); }
            100% { box-shadow: 0 0 0 0 rgba(140, 82, 254, 0); }
        }
    </style>
</head>
<body>
    <div class="login-container">
        <div class="logo">
            <div class="logo-icon">
                <i class="fas fa-brain"></i>
            </div>
            NextHire
        </div>
        
        <% if(request.getParameter("error") != null) { %>
            <div class="message error">
                <i class="fas fa-exclamation-circle"></i>
                <%= request.getParameter("error") %>
            </div>
        <% } %>
        
        <% if(request.getParameter("msg") != null) { %>
            <div class="message success">
                <i class="fas fa-check-circle"></i>
                <%= request.getParameter("msg") %>
            </div>
        <% } %>
        
        <form action="auth" method="POST" id="loginForm">
            <input type="hidden" name="action" value="login">
            
            <div class="form-group">
                <label for="email">Email Address</label>
                <input type="email" 
                       id="email" 
                       name="email" 
                       class="form-control" 
                       placeholder="Enter your email" 
                       required
                       autocomplete="email">
            </div>
            
            <div class="form-group">
                <label for="password">Password</label>
                <div class="password-container">
                    <input type="password" 
                           id="password" 
                           name="password" 
                           class="form-control" 
                           placeholder="Enter your password" 
                           required
                           autocomplete="current-password">
                    <button type="button" class="password-toggle" id="togglePassword">
                        <i class="far fa-eye"></i>
                    </button>
                </div>
            </div>
            
            <button type="submit" class="btn">
                <i class="fas fa-sign-in-alt"></i>
                Login to Account
            </button>
        </form>
        
        <div class="divider">
            <span>Or continue with</span>
        </div>
        
        <!-- Demo Google Login -->
        <button class="btn btn-google" onclick="demoGoogleLogin()">
            <div class="google-logo"></div>
            <span>Continue with Google</span>
        </button>
        
        <div class="demo-note">
            <i class="fas fa-info-circle"></i>
            Demo: Google login simulates registration/login process
        </div>
        
        <div class="links">
            <p>Don't have an account? 
                <a href="register.jsp">Create Account</a>
            </p>
            <p>
                <a href="index.jsp" class="footer-link">
                    <i class="fas fa-home"></i> Back to Home
                </a>
            </p>
        </div>
    </div>
    
    <script>
        function demoGoogleLogin() {
            // Simple demo Google login - In real app, use Google OAuth 2.0
            let name = prompt("Enter your name (for demo Google login):", "Google User");
            let email = prompt("Enter your email (for demo Google login):", "google@example.com");
            
            if (email && name) {
                // Create form and submit to servlet
                let form = document.createElement('form');
                form.method = 'GET';
                form.action = 'auth';
                
                // Add action parameter
                let actionInput = document.createElement('input');
                actionInput.type = 'hidden';
                actionInput.name = 'action';
                actionInput.value = 'google';
                form.appendChild(actionInput);
                
                // Add email parameter
                let emailInput = document.createElement('input');
                emailInput.type = 'hidden';
                emailInput.name = 'email';
                emailInput.value = email;
                form.appendChild(emailInput);
                
                // Add name parameter
                let nameInput = document.createElement('input');
                nameInput.type = 'hidden';
                nameInput.name = 'name';
                nameInput.value = name;
                form.appendChild(nameInput);
                
                // Submit form
                document.body.appendChild(form);
                form.submit();
            }
        }
        
        // Password visibility toggle
        document.getElementById('togglePassword').addEventListener('click', function() {
            const passwordInput = document.getElementById('password');
            const icon = this.querySelector('i');
            
            if (passwordInput.type === 'password') {
                passwordInput.type = 'text';
                icon.classList.remove('fa-eye');
                icon.classList.add('fa-eye-slash');
            } else {
                passwordInput.type = 'password';
                icon.classList.remove('fa-eye-slash');
                icon.classList.add('fa-eye');
            }
        });
        
        // Enter key support
        document.addEventListener('DOMContentLoaded', function() {
            const inputs = document.querySelectorAll('input[type="email"], input[type="password"]');
            inputs.forEach(input => {
                input.addEventListener('keypress', function(e) {
                    if (e.key === 'Enter') {
                        e.preventDefault();
                        if (input.type === 'password') {
                            document.getElementById('loginForm').submit();
                        }
                    }
                });
            });
            
            // Auto-focus on email field
            document.getElementById('email').focus();
            
            // Add input focus effect
            inputs.forEach(input => {
                input.addEventListener('focus', function() {
                    this.parentElement.classList.add('focused');
                });
                
                input.addEventListener('blur', function() {
                    this.parentElement.classList.remove('focused');
                });
            });
        });

        // Form validation
        document.getElementById('loginForm').addEventListener('submit', function(e) {
            const email = document.getElementById('email').value;
            const password = document.getElementById('password').value;
            
            if (!email || !password) {
                e.preventDefault();
                alert('Please fill in all fields');
                return false;
            }
            
            // Email validation
            const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (!emailRegex.test(email)) {
                e.preventDefault();
                alert('Please enter a valid email address');
                return false;
            }
            
            return true;
        });
    </script>
</body>
</html>