<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Register - AI Interview Generator</title>
    <style>
        * { 
            margin: 0; 
            padding: 0; 
            box-sizing: border-box; 
            font-family: 'Segoe UI', Arial, sans-serif; 
        }
        
        body { 
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); 
            display: flex; 
            justify-content: center; 
            align-items: center; 
            min-height: 100vh; 
            padding: 20px; 
        }
        
        .register-container { 
            background: white; 
            padding: 40px; 
            border-radius: 15px; 
            box-shadow: 0 10px 30px rgba(0,0,0,0.2); 
            width: 400px; 
            max-width: 100%; 
        }
        
        .logo { 
            text-align: center; 
            font-size: 28px; 
            font-weight: bold; 
            color: #667eea; 
            margin-bottom: 30px; 
        }
        
        .form-group { 
            margin-bottom: 20px; 
        }
        
        .form-group label { 
            display: block; 
            margin-bottom: 8px; 
            color: #555; 
            font-weight: 500; 
            font-size: 14px; 
        }
        
        .form-control { 
            width: 100%; 
            padding: 14px; 
            border: 2px solid #e0e0e0; 
            border-radius: 8px; 
            font-size: 16px; 
            transition: all 0.3s; 
        }
        
        .form-control:focus { 
            outline: none; 
            border-color: #667eea; 
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1); 
        }
        
        .btn { 
            width: 100%; 
            padding: 14px; 
            background: #667eea; 
            color: white; 
            border: none; 
            border-radius: 8px; 
            cursor: pointer; 
            font-size: 16px; 
            font-weight: 600; 
            transition: all 0.3s; 
            margin-top: 10px; 
        }
        
        .btn:hover { 
            background: #5a67d8; 
            transform: translateY(-2px); 
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4); 
        }
        
        .btn-google { 
            background: #fff; 
            color: #333; 
            border: 2px solid #e0e0e0; 
            display: flex; 
            align-items: center; 
            justify-content: center; 
            gap: 10px; 
            margin-top: 20px; 
        }
        
        .btn-google:hover { 
            background: #f8f9fa; 
            border-color: #ddd; 
            transform: translateY(-2px); 
            box-shadow: 0 5px 15px rgba(0,0,0,0.1); 
        }
        
        .google-icon { 
            font-weight: bold; 
            color: #db4437; 
            font-size: 18px; 
        }
        
        .message { 
            padding: 15px; 
            border-radius: 8px; 
            margin-bottom: 25px; 
            text-align: center; 
            font-size: 14px; 
        }
        
        .error { 
            background: #fee; 
            color: #c33; 
            border: 1px solid #fcc; 
        }
        
        .success { 
            background: #efe; 
            color: #383; 
            border: 1px solid #cfc; 
        }
        
        .divider { 
            display: flex; 
            align-items: center; 
            margin: 25px 0; 
            color: #999; 
            font-size: 14px; 
        }
        
        .divider::before, 
        .divider::after { 
            content: ""; 
            flex: 1; 
            border-bottom: 1px solid #e0e0e0; 
        }
        
        .divider span { 
            padding: 0 15px; 
        }
        
        .links { 
            text-align: center; 
            margin-top: 25px; 
            padding-top: 20px; 
            border-top: 1px solid #e0e0e0; 
        }
        
        .links a { 
            color: #667eea; 
            text-decoration: none; 
            font-size: 14px; 
            margin: 0 10px; 
            transition: color 0.3s; 
        }
        
        .links a:hover { 
            color: #5a67d8; 
            text-decoration: underline; 
        }
        
        .password-requirements { 
            background: #f8f9fa; 
            padding: 10px; 
            border-radius: 5px; 
            margin-top: 10px; 
            font-size: 12px; 
            color: #666; 
        }
        
        .demo-note { 
            background: #fff3cd; 
            color: #856404; 
            padding: 10px; 
            border-radius: 5px; 
            font-size: 12px; 
            margin-top: 20px; 
            text-align: center; 
            border: 1px solid #ffeaa7; 
        }
    </style>
</head>
<body>
    <div class="register-container">
        <div class="logo">🤖 Create Account</div>
        
        <% if(request.getParameter("error") != null) { %>
            <div class="message error">
                <%= request.getParameter("error") %>
            </div>
        <% } %>
        
        <% if(request.getParameter("msg") != null) { %>
            <div class="message success">
                <%= request.getParameter("msg") %>
            </div>
        <% } %>
        
        <form action="auth" method="POST">
            <input type="hidden" name="action" value="register">
            
            <div class="form-group">
                <label for="name">Full Name</label>
                <input type="text" 
                       id="name" 
                       name="name" 
                       class="form-control" 
                       placeholder="Enter your full name" 
                       required>
            </div>
            
            <div class="form-group">
                <label for="email">Email Address</label>
                <input type="email" 
                       id="email" 
                       name="email" 
                       class="form-control" 
                       placeholder="Enter your email" 
                       required>
            </div>
            
            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" 
                       id="password" 
                       name="password" 
                       class="form-control" 
                       placeholder="Create a strong password" 
                       required
                       minlength="6">
                
                <div class="password-requirements">
                    <small>Password must be at least 6 characters long</small>
                </div>
            </div>
            
            <div class="form-group">
                <label for="confirmPassword">Confirm Password</label>
                <input type="password" 
                       id="confirmPassword" 
                       class="form-control" 
                       placeholder="Confirm your password" 
                       required
                       oninput="checkPasswordMatch()">
                
                <div id="passwordMatch" style="display: none; font-size: 12px; margin-top: 5px;"></div>
            </div>
            
            <button type="submit" class="btn" id="submitBtn">
                Create Account
            </button>
        </form>
        
        <div class="divider">
            <span>Or register with</span>
        </div>
        
        <!-- Demo Google Register -->
        <button class="btn btn-google" onclick="demoGoogleRegister()">
            <span class="google-icon">G</span>
            <span>Register with Google</span>
        </button>
        
        <div class="demo-note">
            Demo: Google registration simulates account creation
        </div>
        
        <div class="links">
            <p>Already have an account? 
                <a href="login.jsp">Login here</a>
            </p>
            <p>
                <a href="index.jsp">← Back to Home</a>
            </p>
        </div>
    </div>
    
    <script>
        function checkPasswordMatch() {
            const password = document.getElementById('password').value;
            const confirmPassword = document.getElementById('confirmPassword').value;
            const messageDiv = document.getElementById('passwordMatch');
            const submitBtn = document.getElementById('submitBtn');
            
            if (password === '' || confirmPassword === '') {
                messageDiv.style.display = 'none';
                submitBtn.disabled = false;
                return;
            }
            
            if (password === confirmPassword) {
                messageDiv.innerHTML = '<span style="color: green;">✓ Passwords match</span>';
                messageDiv.style.display = 'block';
                submitBtn.disabled = false;
            } else {
                messageDiv.innerHTML = '<span style="color: red;">✗ Passwords do not match</span>';
                messageDiv.style.display = 'block';
                submitBtn.disabled = true;
            }
        }
        
        function demoGoogleRegister() {
            // Simple demo Google registration
            let name = prompt("Enter your name (for demo Google registration):", "Google User");
            let email = prompt("Enter your email (for demo Google registration):", "google@example.com");
            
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
        
        // Form validation
        document.addEventListener('DOMContentLoaded', function() {
            const form = document.querySelector('form');
            const submitBtn = document.getElementById('submitBtn');
            
            form.addEventListener('submit', function(e) {
                const password = document.getElementById('password').value;
                const confirmPassword = document.getElementById('confirmPassword').value;
                
                if (password !== confirmPassword) {
                    e.preventDefault();
                    alert('Passwords do not match!');
                    return false;
                }
                
                if (password.length < 6) {
                    e.preventDefault();
                    alert('Password must be at least 6 characters long!');
                    return false;
                }
                
                submitBtn.disabled = true;
                submitBtn.innerHTML = 'Creating Account...';
                return true;
            });
            
            // Auto-focus on name field
            document.getElementById('name').focus();
        });
    </script>
    
    <!-- Real Google Registration Script (Commented for now) -->
    <!--
    <script src="https://accounts.google.com/gsi/client" async defer></script>
    <script>
        function handleCredentialResponse(response) {
            // Send credential to your backend
            fetch('/google-register', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify({ credential: response.credential })
            })
            .then(response => response.json())
            .then(data => {
                if(data.success) {
                    window.location.href = 'dashboard.jsp';
                } else {
                    alert('Google registration failed');
                }
            });
        }
        
        window.onload = function () {
            google.accounts.id.initialize({
                client_id: "YOUR_GOOGLE_CLIENT_ID",
                callback: handleCredentialResponse,
                auto_select: false,
                cancel_on_tap_outside: true
            });
            
            google.accounts.id.renderButton(
                document.getElementById("googleRegister"),
                { 
                    theme: "outline", 
                    size: "large",
                    width: "100%",
                    text: "signup_with",
                    shape: "rectangular",
                    logo_alignment: "left"
                }
            );
        }
    </script>
    -->
</body>
</html>