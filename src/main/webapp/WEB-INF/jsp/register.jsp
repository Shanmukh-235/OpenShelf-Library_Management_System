<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - OpenShelf</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary: #667eea;
            --secondary: #764ba2;
            --accent: #f093fb;
            --dark: #1a1a2e;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, var(--dark) 0%, #16213e 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            color: white;
        }
        
        .register-background {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: 
                url('https://www.shutterstock.com/image-photo/book-open-pages-close-up-600nw-2562942291.jpg') center/cover;
            opacity: 0.1;
            z-index: -1;
        }
        
        .register-container {
            max-width: 500px;
            margin: 2rem auto;
        }
        
        .glass-card {
            background: rgba(255, 255, 255, 0.08);
            backdrop-filter: blur(20px);
            border-radius: 25px;
            border: 1px solid rgba(255, 255, 255, 0.1);
            padding: 3rem;
            box-shadow: 0 25px 50px rgba(0,0,0,0.3);
            position: relative;
            overflow: hidden;
        }
        
        .glass-card::before {
            content: '';
            position: absolute;
            top: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: conic-gradient(
                from 0deg,
                transparent,
                rgba(168, 239, 255, 0.1),
                rgba(102, 126, 234, 0.1),
                rgba(240, 147, 251, 0.1),
                transparent
            );
            animation: rotate 15s linear infinite;
        }
        
        @keyframes rotate {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }
        
        .glass-content {
            position: relative;
            z-index: 2;
        }
        
        .register-header {
            text-align: center;
            margin-bottom: 2.5rem;
        }
        
        .register-title {
            font-size: 2.5rem;
            font-weight: 700;
            background: linear-gradient(135deg, var(--primary), var(--accent));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 0.5rem;
        }
        
        .register-subtitle {
            color: rgba(255, 255, 255, 0.7);
            font-size: 1.1rem;
        }
        
        .form-group {
            margin-bottom: 1.5rem;
            position: relative;
        }
        
        .form-control {
            background: rgba(255, 255, 255, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 15px;
            color: white;
            padding: 15px 20px;
            font-size: 1rem;
            transition: all 0.3s ease;
        }
        
        .form-control:focus {
            background: rgba(255, 255, 255, 0.15);
            border-color: var(--primary);
            box-shadow: 0 0 0 0.2rem rgba(102, 126, 234, 0.25);
            color: white;
        }
        
        .form-control::placeholder {
            color: rgba(255, 255, 255, 0.6);
        }
        
        .input-icon {
            position: absolute;
            right: 20px;
            top: 50%;
            transform: translateY(-50%);
            color: rgba(255, 255, 255, 0.6);
        }
        
        .btn-register {
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            border: none;
            border-radius: 15px;
            padding: 15px;
            font-size: 1.1rem;
            font-weight: 600;
            color: white;
            transition: all 0.3s ease;
            width: 100%;
            margin-top: 1rem;
        }
        
        .btn-register:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(102, 126, 234, 0.4);
        }
        
        .register-links {
            text-align: center;
            margin-top: 2rem;
        }
        
        .register-link {
            color: var(--primary);
            text-decoration: none;
            transition: color 0.3s ease;
        }
        
        .register-link:hover {
            color: var(--accent);
        }
        
        .floating-shapes {
            position: absolute;
            width: 100%;
            height: 100%;
            top: 0;
            left: 0;
            z-index: -1;
        }
        
        .shape {
            position: absolute;
            background: linear-gradient(135deg, var(--primary), transparent);
            border-radius: 50%;
            animation: floatShape 8s ease-in-out infinite;
        }
        
        .shape:nth-child(1) {
            width: 100px;
            height: 100px;
            top: 5%;
            right: 10%;
            animation-delay: 0s;
        }
        
        .shape:nth-child(2) {
            width: 150px;
            height: 150px;
            bottom: 10%;
            left: 5%;
            animation-delay: 2s;
            background: linear-gradient(135deg, var(--accent), transparent);
        }
        
        .shape:nth-child(3) {
            width: 70px;
            height: 70px;
            top: 40%;
            left: 10%;
            animation-delay: 4s;
        }
        
        @keyframes floatShape {
            0%, 100% { transform: translateY(0) rotate(0deg); }
            50% { transform: translateY(-25px) rotate(180deg); }
        }
        
        .row {
            margin: 0 -10px;
        }
        
        .col-md-6 {
            padding: 0 10px;
        }
        
        .alert {
            border-radius: 15px;
            border: none;
            padding: 1rem 1.5rem;
        }
    </style>
</head>
<body>
    <div class="register-background"></div>
    <div class="floating-shapes">
        <div class="shape"></div>
        <div class="shape"></div>
        <div class="shape"></div>
    </div>
    
    <div class="container">
        <div class="register-container">
            <div class="glass-card animate__animated animate__zoomIn">
                <div class="glass-content">
                    <div class="register-header">
                        <h1 class="register-title">Join OpenShelf</h1>
                        <p class="register-subtitle">Create your account and start your reading journey</p>
                    </div>

                    <!-- Display Messages -->
                    <% if(request.getAttribute("error") != null) { %>
                        <div class="alert alert-danger animate__animated animate__shakeX">
                            <i class="fas fa-exclamation-triangle me-2"></i>
                            <%= request.getAttribute("error") %>
                        </div>
                    <% } %>
                    
                    <% if(request.getAttribute("success") != null) { %>
                        <div class="alert alert-success animate__animated animate__bounceIn">
                            <i class="fas fa-check-circle me-2"></i>
                            <%= request.getAttribute("success") %>
                        </div>
                    <% } %>

					<form action="/registermember" method="post">
					    <div class="row">
					        <div class="col-md-6">
					            <div class="form-group">
					                <input type="text" class="form-control" name="firstName" placeholder="First Name" required>
					                <i class="fas fa-user input-icon"></i>
					            </div>
					        </div>
					        <div class="col-md-6">
					            <div class="form-group">
					                <input type="text" class="form-control" name="lastName" placeholder="Last Name" required>
					                <i class="fas fa-user input-icon"></i>
					            </div>
					        </div>
					    </div>
					    
					    <div class="form-group">
					        <input type="email" class="form-control" name="email" placeholder="Email Address" required>
					        <i class="fas fa-envelope input-icon"></i>
					    </div>
					    
					    <div class="form-group">
					        <input type="password" class="form-control" name="password" placeholder="Password" required>
					        <i class="fas fa-lock input-icon"></i>
					    </div>
					    
					    <div class="form-group">
					        <input type="tel" class="form-control" name="phone" placeholder="Phone Number">
					        <i class="fas fa-phone input-icon"></i>
					    </div>
					    
					    <div class="form-group">
					        <textarea class="form-control" name="address" placeholder="Address" rows="3"></textarea>
					        <i class="fas fa-home input-icon" style="top: 20px;"></i>
					    </div>
					    
					    <button type="submit" class="btn btn-register">
					        <i class="fas fa-user-plus me-2"></i>Create Account
					    </button>
					</form>

                    <div class="register-links">
                        <p class="mb-0">
                            Already have an account? 
                            <a href="/login" class="register-link">Sign In</a>
                        </p>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>