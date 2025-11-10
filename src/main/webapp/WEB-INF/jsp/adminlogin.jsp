<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Login - OpenShelf</title>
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
        
        .admin-background {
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
        
        .admin-container {
            max-width: 450px;
            margin: 0 auto;
        }
        
        .admin-card {
            background: rgba(255, 255, 255, 0.08);
            backdrop-filter: blur(20px);
            border-radius: 25px;
            border: 1px solid rgba(255, 255, 255, 0.1);
            padding: 3rem;
            box-shadow: 0 25px 50px rgba(0,0,0,0.3);
            position: relative;
            overflow: hidden;
        }
        
        .admin-card::before {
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
            animation: rotate 10s linear infinite;
        }
        
        @keyframes rotate {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }
        
        .admin-content {
            position: relative;
            z-index: 2;
        }
        
        .admin-header {
            text-align: center;
            margin-bottom: 2.5rem;
        }
        
        .admin-icon {
            font-size: 4rem;
            background: linear-gradient(135deg, var(--primary), var(--accent));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 1rem;
        }
        
        .admin-title {
            font-size: 2.2rem;
            font-weight: 700;
            background: linear-gradient(135deg, var(--primary), var(--accent));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 0.5rem;
        }
        
        .admin-subtitle {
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
        
        .btn-admin {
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
        
        .btn-admin:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(102, 126, 234, 0.4);
        }
        
        .admin-links {
            text-align: center;
            margin-top: 2rem;
        }
        
        .admin-link {
            color: var(--primary);
            text-decoration: none;
            transition: color 0.3s ease;
        }
        
        .admin-link:hover {
            color: var(--accent);
        }
        
        .security-badge {
            background: rgba(255, 255, 255, 0.1);
            border-radius: 10px;
            padding: 1rem;
            text-align: center;
            margin-top: 2rem;
        }
        
        .security-icon {
            color: #28a745;
            font-size: 1.5rem;
            margin-bottom: 0.5rem;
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
            width: 80px;
            height: 80px;
            top: 10%;
            right: 10%;
            animation-delay: 0s;
        }
        
        .shape:nth-child(2) {
            width: 120px;
            height: 120px;
            bottom: 15%;
            left: 5%;
            animation-delay: 2s;
            background: linear-gradient(135deg, var(--accent), transparent);
        }
        
        @keyframes floatShape {
            0%, 100% { transform: translateY(0) rotate(0deg); }
            50% { transform: translateY(-20px) rotate(180deg); }
        }
        
        .alert {
            border-radius: 15px;
            border: none;
            padding: 1rem 1.5rem;
        }
    </style>
</head>
<body>
    <div class="admin-background"></div>
    <div class="floating-shapes">
        <div class="shape"></div>
        <div class="shape"></div>
    </div>
    
    <div class="container">
        <div class="admin-container">
            <div class="admin-card animate__animated animate__zoomIn">
                <div class="admin-content">
                    <div class="admin-header">
                        <div class="admin-icon">
                            <i class="fas fa-user-shield"></i>
                        </div>
                        <h1 class="admin-title">Admin Access</h1>
                        <p class="admin-subtitle">Secure administrator portal</p>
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

					<form action="/checkadminlogin" method="post">
					    <div class="form-group">
					        <input type="email" class="form-control" name="email" placeholder="Admin Email" required>
					        <i class="fas fa-envelope input-icon"></i>
					    </div>
					    
					    <div class="form-group">
					        <input type="password" class="form-control" name="password" placeholder="Admin Password" required>
					        <i class="fas fa-lock input-icon"></i>
					    </div>
					    
					    <button type="submit" class="btn btn-admin">
					        <i class="fas fa-sign-in-alt me-2"></i>Access Dashboard
					    </button>
					</form>

                    <div class="security-badge">
                        <div class="security-icon">
                            <i class="fas fa-shield-alt"></i>
                        </div>
                        <small class="text-muted">Secure SSL Encrypted Connection</small>
                    </div>

                    <div class="admin-links">
                        <p class="mb-2">
                            <a href="/login" class="admin-link">← Back to Member Login</a>
                        </p>
                        <p class="mb-0">
                            <a href="/" class="admin-link">← Return to Homepage</a>
                        </p>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>