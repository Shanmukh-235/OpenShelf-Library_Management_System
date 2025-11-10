<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>OpenShelf - Ultimate Library Management</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary: #667eea;
            --secondary: #764ba2;
            --accent: #f093fb;
            --dark: #1a1a2e;
            --light: #f8f9fa;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, var(--dark) 0%, #16213e 50%, #0f3460 100%);
            min-height: 100vh;
            color: var(--light);
            overflow-x: hidden;
        }
        
        .floating-bg {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: 
                radial-gradient(circle at 20% 80%, rgba(102, 126, 234, 0.1) 0%, transparent 50%),
                radial-gradient(circle at 80% 20%, rgba(240, 147, 251, 0.1) 0%, transparent 50%),
                radial-gradient(circle at 40% 40%, rgba(118, 75, 162, 0.1) 0%, transparent 50%);
            z-index: -2;
        }
        
        .book-background {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: 
                url('https://www.shutterstock.com/image-photo/book-open-pages-close-up-600nw-2562942291.jpg') center/cover;
            opacity: 0.15;
            z-index: -1;
        }
        
        .navbar {
            background: rgba(26, 26, 46, 0.9);
            backdrop-filter: blur(20px);
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            padding: 1rem 0;
        }
        
        .hero-section {
            min-height: 100vh;
            display: flex;
            align-items: center;
            position: relative;
        }
        
        .main-title {
            font-size: 4.5rem;
            font-weight: 800;
            background: linear-gradient(135deg, var(--primary), var(--accent));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 1.5rem;
            line-height: 1.1;
        }
        
        .subtitle {
            font-size: 1.5rem;
            color: rgba(255, 255, 255, 0.8);
            margin-bottom: 2rem;
            line-height: 1.6;
        }
        
        .btn-glow {
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            border: none;
            padding: 15px 35px;
            border-radius: 50px;
            color: white;
            font-weight: 600;
            font-size: 1.1rem;
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            position: relative;
            overflow: hidden;
        }
        
        .btn-glow::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.3), transparent);
            transition: 0.5s;
        }
        
        .btn-glow:hover::before {
            left: 100%;
        }
        
        .btn-glow:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 30px rgba(102, 126, 234, 0.4);
        }
        
        .floating-books {
            position: absolute;
            right: 10%;
            top: 50%;
            transform: translateY(-50%);
        }
        
        .book {
            width: 120px;
            height: 160px;
            background: linear-gradient(135deg, #667eea, #764ba2);
            border-radius: 10px;
            position: absolute;
            animation: float 6s ease-in-out infinite;
            box-shadow: 0 20px 40px rgba(0,0,0,0.3);
        }
        
        .book:nth-child(1) {
            top: -100px;
            right: 50px;
            animation-delay: 0s;
            background: linear-gradient(135deg, #667eea, #764ba2);
        }
        
        .book:nth-child(2) {
            top: 50px;
            right: 150px;
            animation-delay: 1s;
            background: linear-gradient(135deg, #f093fb, #f5576c);
        }
        
        .book:nth-child(3) {
            top: 200px;
            right: 80px;
            animation-delay: 2s;
            background: linear-gradient(135deg, #4facfe, #00f2fe);
        }
        
        @keyframes float {
            0%, 100% { transform: translateY(0) rotate(0deg); }
            50% { transform: translateY(-20px) rotate(5deg); }
        }
        
        .feature-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 2rem;
            margin-top: 4rem;
        }
        
        .feature-card {
            background: rgba(255, 255, 255, 0.05);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 20px;
            padding: 2.5rem;
            text-align: center;
            transition: all 0.4s ease;
            position: relative;
            overflow: hidden;
        }
        
        .feature-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.1), transparent);
            transition: 0.5s;
        }
        
        .feature-card:hover::before {
            left: 100%;
        }
        
        .feature-card:hover {
            transform: translateY(-10px);
            border-color: rgba(102, 126, 234, 0.5);
            box-shadow: 0 20px 40px rgba(0,0,0,0.2);
        }
        
        .feature-icon {
            font-size: 3.5rem;
            margin-bottom: 1.5rem;
            background: linear-gradient(135deg, var(--primary), var(--accent));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        
        .stats-section {
            background: rgba(255, 255, 255, 0.02);
            border-radius: 30px;
            padding: 4rem 2rem;
            margin: 6rem 0;
            border: 1px solid rgba(255, 255, 255, 0.05);
        }
        
        .stat-number {
            font-size: 3rem;
            font-weight: 800;
            background: linear-gradient(135deg, var(--primary), var(--accent));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        
        .pulse-animation {
            animation: pulse 2s infinite;
        }
        
        @keyframes pulse {
            0% { transform: scale(1); }
            50% { transform: scale(1.05); }
            100% { transform: scale(1); }
        }
        
        .nav-link {
            color: rgba(255, 255, 255, 0.8) !important;
            font-weight: 500;
            padding: 0.5rem 1.5rem !important;
            border-radius: 25px;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }
        
        .nav-link::before {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            width: 0;
            height: 2px;
            background: linear-gradient(135deg, var(--primary), var(--accent));
            transition: width 0.3s ease;
        }
        
        .nav-link:hover::before {
            width: 100%;
        }
        
        .nav-link:hover {
            color: white !important;
            background: rgba(255, 255, 255, 0.05);
        }
        
        .logo {
            font-size: 2rem;
            font-weight: 800;
            background: linear-gradient(135deg, var(--primary), var(--accent));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }
    </style>
</head>
<body>
    <!-- Background Elements -->
    <div class="floating-bg"></div>
    <div class="book-background"></div>
    
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-dark fixed-top">
        <div class="container">
            <a class="navbar-brand logo" href="/">
                <i class="fas fa-book-open me-2"></i>OpenShelf
            </a>
            <div class="navbar-nav ms-auto">
                <a class="nav-link animate__animated animate__fadeIn" href="/login">Login</a>
                <a class="nav-link animate__animated animate__fadeIn" href="/register">Register</a>
                <a class="nav-link animate__animated animate__fadeIn" href="/aboutus">About Us</a>
                <a class="nav-link animate__animated animate__fadeIn" href="/contactus">Contact</a>
            </div>
        </div>
    </nav>

    <!-- Hero Section -->
    <section class="hero-section">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-lg-6">
                    <h1 class="main-title animate__animated animate__fadeInUp">
                        Discover Your Next <span class="pulse-animation">Great Read</span>
                    </h1>
                    <p class="subtitle animate__animated animate__fadeInUp animate__delay-1s">
                        Welcome to OpenShelf - Where stories come to life. Explore our vast collection of books, 
                        manage your reading journey, and connect with fellow book lovers in our modern digital library.
                    </p>
                    <div class="d-flex gap-3 animate__animated animate__fadeInUp animate__delay-2s">
                        <a href="/login" class="btn btn-glow">
                            <i class="fas fa-rocket me-2"></i>Get Started
                        </a>
                        <a href="/aboutus" class="btn btn-outline-light btn-lg">
                            <i class="fas fa-play-circle me-2"></i>Watch Demo
                        </a>
                    </div>
                </div>
                <div class="col-lg-6">
                    <div class="floating-books">
                        <div class="book"></div>
                        <div class="book"></div>
                        <div class="book"></div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Features Section -->
    <section class="container">
        <div class="feature-grid">
            <div class="feature-card animate__animated animate__fadeInLeft">
                <div class="feature-icon">
                    <i class="fas fa-book"></i>
                </div>
                <h4>Extensive Collection</h4>
                <p>Access thousands of books across all genres with our constantly updated library</p>
            </div>
            <div class="feature-card animate__animated animate__fadeInUp">
                <div class="feature-icon">
                    <i class="fas fa-bolt"></i>
                </div>
                <h4>Lightning Fast</h4>
                <p>Find and borrow books in seconds with our optimized search and recommendation engine</p>
            </div>
            <div class="feature-card animate__animated animate__fadeInRight">
                <div class="feature-icon">
                    <i class="fas fa-users"></i>
                </div>
                <h4>Community Driven</h4>
                <p>Join reading groups, share reviews, and connect with fellow book enthusiasts</p>
            </div>
        </div>
    </section>

    <!-- Stats Section -->
    <section class="container">
        <div class="stats-section text-center">
            <div class="row">
                <div class="col-md-3 mb-4">
                    <div class="stat-number">50K+</div>
                    <p>Books Available</p>
                </div>
                <div class="col-md-3 mb-4">
                    <div class="stat-number">10K+</div>
                    <p>Active Members</p>
                </div>
                <div class="col-md-3 mb-4">
                    <div class="stat-number">99.9%</div>
                    <p>Uptime Guarantee</p>
                </div>
                <div class="col-md-3 mb-4">
                    <div class="stat-number">24/7</div>
                    <p>Support Available</p>
                </div>
            </div>
        </div>
    </section>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>