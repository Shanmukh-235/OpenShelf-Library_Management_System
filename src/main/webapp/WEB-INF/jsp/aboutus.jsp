<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>About Us - OpenShelf</title>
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
            color: white;
        }
        
        .about-background {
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
        
        .navbar {
            background: rgba(26, 26, 46, 0.9);
            backdrop-filter: blur(20px);
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            padding: 1rem 0;
        }
        
        .logo {
            font-size: 2rem;
            font-weight: 800;
            background: linear-gradient(135deg, var(--primary), var(--accent));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        
        .nav-link {
            color: rgba(255, 255, 255, 0.8) !important;
            font-weight: 500;
            padding: 0.5rem 1.5rem !important;
            border-radius: 25px;
            transition: all 0.3s ease;
        }
        
        .nav-link:hover {
            color: white !important;
            background: rgba(255, 255, 255, 0.05);
        }
        
        .hero-section {
            padding: 8rem 0 4rem;
            text-align: center;
        }
        
        .hero-title {
            font-size: 4rem;
            font-weight: 800;
            background: linear-gradient(135deg, var(--primary), var(--accent));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 1.5rem;
        }
        
        .hero-subtitle {
            font-size: 1.3rem;
            color: rgba(255, 255, 255, 0.8);
            max-width: 600px;
            margin: 0 auto;
        }
        
        .feature-card {
            background: rgba(255, 255, 255, 0.08);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 25px;
            padding: 3rem 2rem;
            text-align: center;
            transition: all 0.4s ease;
            height: 100%;
            position: relative;
            overflow: hidden;
        }
        
        .feature-card::before {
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
        
        .feature-content {
            position: relative;
            z-index: 2;
        }
        
        .feature-card:hover {
            transform: translateY(-10px);
            border-color: rgba(102, 126, 234, 0.3);
            box-shadow: 0 20px 40px rgba(0,0,0,0.3);
        }
        
        .feature-icon {
            font-size: 4rem;
            margin-bottom: 1.5rem;
            background: linear-gradient(135deg, var(--primary), var(--accent));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        
        .team-section {
            padding: 6rem 0;
        }
        
        .team-card {
            background: rgba(255, 255, 255, 0.08);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 25px;
            padding: 2.5rem;
            text-align: center;
            transition: all 0.4s ease;
        }
        
        .team-card:hover {
            transform: translateY(-8px);
            border-color: rgba(102, 126, 234, 0.3);
            box-shadow: 0 15px 30px rgba(0,0,0,0.2);
        }
        
        .team-avatar {
            width: 120px;
            height: 120px;
            border-radius: 50%;
            background: linear-gradient(135deg, var(--primary), var(--accent));
            margin: 0 auto 1.5rem;
            display: flex;
            align-items: center;
            justify-content: center;
            border: 3px solid rgba(255, 255, 255, 0.2);
        }
        
        .team-avatar i {
            font-size: 3rem;
            color: white;
        }
        
        .stats-section {
            background: rgba(255, 255, 255, 0.02);
            border-radius: 30px;
            padding: 5rem 2rem;
            margin: 4rem 0;
            border: 1px solid rgba(255, 255, 255, 0.05);
        }
        
        .stat-number {
            font-size: 3.5rem;
            font-weight: 800;
            background: linear-gradient(135deg, var(--primary), var(--accent));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 0.5rem;
        }
        
        .mission-section {
            padding: 6rem 0;
        }
        
        .mission-text {
            font-size: 1.2rem;
            line-height: 1.8;
            color: rgba(255, 255, 255, 0.9);
        }
    </style>
</head>
<body>
    <div class="about-background"></div>
    
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-dark fixed-top">
        <div class="container">
            <a class="navbar-brand logo" href="/">
                <i class="fas fa-book-open me-2"></i>OpenShelf
            </a>
            <div class="navbar-nav ms-auto">
                <a class="nav-link" href="/">Home</a>
                <a class="nav-link" href="/login">Login</a>
                <a class="nav-link" href="/register">Register</a>
                <a class="nav-link active" href="/aboutus">About Us</a>
                <a class="nav-link" href="/contactus">Contact</a>
            </div>
        </div>
    </nav>

    <!-- Hero Section -->
    <section class="hero-section">
        <div class="container">
            <h1 class="hero-title animate__animated animate__fadeInDown">About OpenShelf</h1>
            <p class="hero-subtitle animate__animated animate__fadeInUp animate__delay-1s">
                Revolutionizing library management with cutting-edge technology and unparalleled user experience
            </p>
        </div>
    </section>

    <!-- Mission Section -->
    <section class="mission-section">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-lg-6 animate__animated animate__fadeInLeft">
                    <h2 class="mb-4">Our Mission</h2>
                    <p class="mission-text">
                        At OpenShelf, we believe in the transformative power of knowledge. Our mission is to make 
                        reading accessible to everyone by providing a seamless, intuitive, and powerful library 
                        management system that connects readers with their next great adventure.
                    </p>
                    <p class="mission-text">
                        We're committed to fostering a love for reading through innovative technology, community 
                        engagement, and a constantly expanding collection of literary treasures from around the world.
                    </p>
                </div>
                <div class="col-lg-6 animate__animated animate__fadeInRight">
                    <div class="feature-card">
                        <div class="feature-content">
                            <div class="feature-icon">
                                <i class="fas fa-bullseye"></i>
                            </div>
                            <h4>Our Vision</h4>
                            <p>To create a world where every person has instant access to the books they love, 
                            fostering lifelong learning and literary exploration.</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Stats Section -->
    <section class="container">
        <div class="stats-section text-center">
            <div class="row">
                <div class="col-md-3 col-6 mb-4">
                    <div class="stat-number">50K+</div>
                    <p>Books Available</p>
                </div>
                <div class="col-md-3 col-6 mb-4">
                    <div class="stat-number">25K+</div>
                    <p>Happy Readers</p>
                </div>
                <div class="col-md-3 col-6 mb-4">
                    <div class="stat-number">150+</div>
                    <p>Genres Covered</p>
                </div>
                <div class="col-md-3 col-6 mb-4">
                    <div class="stat-number">24/7</div>
                    <p>Service Available</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Features Section -->
    <section class="container">
        <div class="row g-4">
            <div class="col-lg-4 col-md-6">
                <div class="feature-card animate__animated animate__fadeInUp">
                    <div class="feature-content">
                        <div class="feature-icon">
                            <i class="fas fa-rocket"></i>
                        </div>
                        <h4>Modern Technology</h4>
                        <p>Built with the latest web technologies for lightning-fast performance and seamless user experience</p>
                    </div>
                </div>
            </div>
            <div class="col-lg-4 col-md-6">
                <div class="feature-card animate__animated animate__fadeInUp animate__delay-1s">
                    <div class="feature-content">
                        <div class="feature-icon">
                            <i class="fas fa-shield-alt"></i>
                        </div>
                        <h4>Secure & Reliable</h4>
                        <p>Enterprise-grade security ensuring your data and reading history are always protected</p>
                    </div>
                </div>
            </div>
            <div class="col-lg-4 col-md-6">
                <div class="feature-card animate__animated animate__fadeInUp animate__delay-2s">
                    <div class="feature-content">
                        <div class="feature-icon">
                            <i class="fas fa-users"></i>
                        </div>
                        <h4>Community Focused</h4>
                        <p>Connect with fellow readers, join book clubs, and share your literary journey</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Team Section -->
    <section class="team-section">
        <div class="container">
            <h2 class="text-center mb-5">Meet Our Team</h2>
            <div class="row g-4">
                <div class="col-lg-3 col-md-6">
                    <div class="team-card animate__animated animate__fadeInUp">
                        <div class="team-avatar">
                            <i class="fas fa-user-tie"></i>
                        </div>
                        <h5>Sarah Johnson</h5>
                        <p class="text-primary">CEO & Founder</p>
                        <p class="text-muted">Visionary leader with 15+ years in library sciences</p>
                    </div>
                </div>
                <div class="col-lg-3 col-md-6">
                    <div class="team-card animate__animated animate__fadeInUp animate__delay-1s">
                        <div class="team-avatar">
                            <i class="fas fa-code"></i>
                        </div>
                        <h5>Mike Chen</h5>
                        <p class="text-primary">CTO</p>
                        <p class="text-muted">Tech innovator and software architecture expert</p>
                    </div>
                </div>
                <div class="col-lg-3 col-md-6">
                    <div class="team-card animate__animated animate__fadeInUp animate__delay-2s">
                        <div class="team-avatar">
                            <i class="fas fa-book"></i>
                        </div>
                        <h5>Emily Davis</h5>
                        <p class="text-primary">Head Librarian</p>
                        <p class="text-muted">Curator of our extensive book collection</p>
                    </div>
                </div>
                <div class="col-lg-3 col-md-6">
                    <div class="team-card animate__animated animate__fadeInUp animate__delay-3s">
                        <div class="team-avatar">
                            <i class="fas fa-headset"></i>
                        </div>
                        <h5>David Wilson</h5>
                        <p class="text-primary">Support Lead</p>
                        <p class="text-muted">Ensuring our users have the best experience</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>