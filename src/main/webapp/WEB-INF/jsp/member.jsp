<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.lms.model.Loan" %>
<%@ page import="com.lms.model.Book" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Member Dashboard - OpenShelf</title>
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
        
        .book-background {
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
        
        .navbar-member {
            background: rgba(26, 26, 46, 0.9);
            backdrop-filter: blur(20px);
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            padding: 1rem 0;
        }
        
        .main-content {
            padding: 2rem;
        }
        
        .welcome-section {
            padding: 4rem 0 2rem;
            text-align: center;
        }
        
        .welcome-title {
            font-size: 3.5rem;
            font-weight: 800;
            background: linear-gradient(135deg, var(--primary), var(--accent));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 1rem;
        }
        
        .welcome-subtitle {
            font-size: 1.3rem;
            color: rgba(255, 255, 255, 0.8);
            max-width: 600px;
            margin: 0 auto 3rem;
        }
        
        .dashboard-card {
            background: rgba(255, 255, 255, 0.08);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 20px;
            padding: 2.5rem;
            transition: all 0.4s ease;
            position: relative;
            overflow: hidden;
            height: 100%;
        }
        
        .dashboard-card::before {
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
        
        .card-content {
            position: relative;
            z-index: 2;
        }
        
        .dashboard-card:hover {
            transform: translateY(-8px);
            border-color: rgba(102, 126, 234, 0.3);
            box-shadow: 0 20px 40px rgba(0,0,0,0.3);
        }
        
        .card-icon {
            font-size: 3.5rem;
            margin-bottom: 1.5rem;
            background: linear-gradient(135deg, var(--primary), var(--accent));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        
        .card-number {
            font-size: 2.5rem;
            font-weight: 800;
            background: linear-gradient(135deg, var(--primary), var(--accent));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 0.5rem;
        }
        
        .quick-action {
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 15px;
            padding: 1.5rem;
            text-align: center;
            transition: all 0.3s ease;
            text-decoration: none;
            color: white;
            display: block;
        }
        
        .quick-action:hover {
            background: rgba(255, 255, 255, 0.1);
            transform: translateY(-3px);
            border-color: var(--primary);
            color: white;
            text-decoration: none;
        }
        
        .action-icon {
            font-size: 2.5rem;
            margin-bottom: 1rem;
            background: linear-gradient(135deg, var(--primary), var(--accent));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        
        .recent-books {
            background: rgba(255, 255, 255, 0.08);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 20px;
            padding: 2rem;
        }
        
        .book-item {
            display: flex;
            align-items: center;
            padding: 1rem;
            border-radius: 10px;
            transition: all 0.3s ease;
            margin-bottom: 0.5rem;
        }
        
        .book-item:hover {
            background: rgba(255, 255, 255, 0.05);
        }
        
        .book-cover-small {
            width: 50px;
            height: 65px;
            background: linear-gradient(135deg, var(--primary), var(--accent));
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            margin-right: 1rem;
            flex-shrink: 0;
        }
        
        .logo {
            font-size: 1.8rem;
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
        
        .alert {
            border-radius: 15px;
            border: none;
            padding: 1rem 1.5rem;
        }
    </style>
</head>
<body>
    <div class="book-background"></div>
    
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-member fixed-top">
        <div class="container">
            <a class="navbar-brand logo" href="/member">
                <i class="fas fa-book-open me-2"></i>OpenShelf
            </a>
            <div class="navbar-nav ms-auto">
                <a class="nav-link active" href="/member">Dashboard</a>
                <a class="nav-link" href="/member-search">Search Books</a>
                <a class="nav-link" href="/myloans">My Loans</a>
                <a class="nav-link" href="/profile">Profile</a>
                <a class="nav-link" href="/logout">Logout</a>
            </div>
        </div>
    </nav>

    <!-- Welcome Section -->
    <section class="welcome-section">
        <div class="container">
            <!-- Display Messages -->
            <% if(request.getAttribute("success") != null) { %>
                <div class="alert alert-success animate__animated animate__bounceIn mb-4 mx-auto" style="max-width: 600px;">
                    <i class="fas fa-check-circle me-2"></i>
                    <%= request.getAttribute("success") %>
                </div>
            <% } %>
            
            <% if(request.getAttribute("error") != null) { %>
                <div class="alert alert-danger animate__animated animate__shakeX mb-4 mx-auto" style="max-width: 600px;">
                    <i class="fas fa-exclamation-triangle me-2"></i>
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>

            <h1 class="welcome-title animate__animated animate__fadeInDown">
                Welcome back, <%= session.getAttribute("userName") != null ? session.getAttribute("userName") : "Member" %>!
            </h1>
            <p class="welcome-subtitle animate__animated animate__fadeInUp">
                Ready to discover your next great read? Explore our collection and continue your reading journey.
            </p>
        </div>
    </section>

    <!-- Dashboard Stats -->
    <section class="container mb-5">
        <div class="row g-4">
            <div class="col-xl-3 col-md-6">
                <div class="dashboard-card animate__animated animate__fadeInUp">
                    <div class="card-content text-center">
                        <div class="card-icon">
                            <i class="fas fa-book-open"></i>
                        </div>
                        <div class="card-number">3</div>
                        <p class="mb-0">Books Currently Reading</p>
                    </div>
                </div>
            </div>
            
            <div class="col-xl-3 col-md-6">
                <div class="dashboard-card animate__animated animate__fadeInUp animate__delay-1s">
                    <div class="card-content text-center">
                        <div class="card-icon">
                            <i class="fas fa-clock"></i>
                        </div>
                        <div class="card-number">12</div>
                        <p class="mb-0">Books Read This Year</p>
                    </div>
                </div>
            </div>
            
            <div class="col-xl-3 col-md-6">
                <div class="dashboard-card animate__animated animate__fadeInUp animate__delay-2s">
                    <div class="card-content text-center">
                        <div class="card-icon">
                            <i class="fas fa-star"></i>
                        </div>
                        <div class="card-number">28</div>
                        <p class="mb-0">Wishlist Items</p>
                    </div>
                </div>
            </div>
            
            <div class="col-xl-3 col-md-6">
                <div class="dashboard-card animate__animated animate__fadeInUp animate__delay-3s">
                    <div class="card-content text-center">
                        <div class="card-icon">
                            <i class="fas fa-trophy"></i>
                        </div>
                        <div class="card-number">5</div>
                        <p class="mb-0">Reading Streak (Days)</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Quick Actions & Recent Books -->
    <section class="container">
        <div class="row g-4">
            <!-- Quick Actions -->
            <div class="col-lg-8">
                <h3 class="mb-4 animate__animated animate__fadeInLeft">Quick Actions</h3>
                <div class="row g-3">
                    <div class="col-md-6">
                        <a href="/member-search" class="quick-action animate__animated animate__fadeInUp">
                            <div class="action-icon">
                                <i class="fas fa-search"></i>
                            </div>
                            <h5>Search Books</h5>
                            <p class="text-muted mb-0">Find your next favorite book</p>
                        </a>
                    </div>
                    <div class="col-md-6">
                        <a href="/myloans" class="quick-action animate__animated animate__fadeInUp animate__delay-1s">
                            <div class="action-icon">
                                <i class="fas fa-list"></i>
                            </div>
                            <h5>My Loans</h5>
                            <p class="text-muted mb-0">View current and past loans</p>
                        </a>
                    </div>
                    <div class="col-md-6">
                        <a href="#" class="quick-action animate__animated animate__fadeInUp animate__delay-2s" data-bs-toggle="modal" data-bs-target="#requestModal">
                            <div class="action-icon">
                                <i class="fas fa-plus-circle"></i>
                            </div>
                            <h5>Request Book</h5>
                            <p class="text-muted mb-0">Suggest new books for library</p>
                        </a>
                    </div>
                    <div class="col-md-6">
                        <a href="/profile" class="quick-action animate__animated animate__fadeInUp animate__delay-3s">
                            <div class="action-icon">
                                <i class="fas fa-user-cog"></i>
                            </div>
                            <h5>Profile Settings</h5>
                            <p class="text-muted mb-0">Manage your account</p>
                        </a>
                    </div>
                </div>

                <!-- Recent Activity -->
                <div class="recent-books mt-4 animate__animated animate__fadeInUp">
                    <h4 class="mb-4">Recently Added Books</h4>
                    <div class="book-item">
                        <div class="book-cover-small">
                                            <i class="fas fa-book"></i>
                                        </div>
                                        <div>
                                            <h6 class="mb-1">The Midnight Library</h6>
                                            <p class="text-muted mb-0 small">by Matt Haig • Fiction</p>
                                        </div>
                                    </div>
                                    <div class="book-item">
                                        <div class="book-cover-small">
                                            <i class="fas fa-book"></i>
                                        </div>
                                        <div>
                                            <h6 class="mb-1">Project Hail Mary</h6>
                                            <p class="text-muted mb-0 small">by Andy Weir • Science Fiction</p>
                                        </div>
                                    </div>
                                    <div class="book-item">
                                        <div class="book-cover-small">
                                            <i class="fas fa-book"></i>
                                        </div>
                                        <div>
                                            <h6 class="mb-1">Atomic Habits</h6>
                                            <p class="text-muted mb-0 small">by James Clear • Self-Help</p>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- Reading Goals -->
                            <div class="col-lg-4">
                                <h3 class="mb-4 animate__animated animate__fadeInRight">Reading Goals</h3>
                                <div class="dashboard-card animate__animated animate__fadeInRight">
                                    <div class="card-content">
                                        <h5 class="mb-3">2024 Reading Challenge</h5>
                                        <div class="mb-3">
                                            <div class="d-flex justify-content-between mb-1">
                                                <span>Progress</span>
                                                <span>12/50 books</span>
                                            </div>
                                            <div class="progress" style="height: 8px; background: rgba(255,255,255,0.1);">
                                                <div class="progress-bar" style="background: linear-gradient(135deg, var(--primary), var(--accent)); width: 24%;"></div>
                                            </div>
                                        </div>
                                        <div class="mb-3">
                                            <small class="text-muted">You're 24% complete with your goal</small>
                                        </div>
                                        <div class="text-center">
                                            <button class="btn btn-primary btn-sm">
                                                <i class="fas fa-plus me-1"></i>Add Books
                                            </button>
                                        </div>
                                    </div>
                                </div>

                                <!-- Quick Stats -->
                                <div class="dashboard-card mt-4 animate__animated animate__fadeInRight animate__delay-1s">
                                    <div class="card-content">
                                        <h5 class="mb-3">Reading Stats</h5>
                                        <div class="row text-center">
                                            <div class="col-6 mb-3">
                                                <div class="card-number" style="font-size: 1.5rem;">3.2</div>
                                                <small class="text-muted">Books/Month</small>
                                            </div>
                                            <div class="col-6 mb-3">
                                                <div class="card-number" style="font-size: 1.5rem;">85%</div>
                                                <small class="text-muted">On Time Returns</small>
                                            </div>
                                            <div class="col-6">
                                                <div class="card-number" style="font-size: 1.5rem;">12</div>
                                                <small class="text-muted">Favorites</small>
                                            </div>
                                            <div class="col-6">
                                                <div class="card-number" style="font-size: 1.5rem;">8</div>
                                                <small class="text-muted">Reviews</small>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </section>
                </div>

                <!-- Request Book Modal -->
                <div class="modal fade" id="requestModal" tabindex="-1">
                    <div class="modal-dialog">
                        <div class="modal-content" style="background: rgba(26, 26, 46, 0.95); backdrop-filter: blur(20px);">
                            <div class="modal-header border-0">
                                <h5 class="modal-title">Request New Book</h5>
                                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                            </div>
                            <div class="modal-body">
                                <form action="/requestbook" method="post">
                                    <div class="mb-3">
                                        <label class="form-label">Book Title *</label>
                                        <input type="text" class="form-control" name="title" required>
                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Author *</label>
                                        <input type="text" class="form-control" name="author" required>
                                    </div>
                                    <div class="row">
                                        <div class="col-md-6 mb-3">
                                            <label class="form-label">ISBN</label>
                                            <input type="text" class="form-control" name="isbn">
                                        </div>
                                        <div class="col-md-6 mb-3">
                                            <label class="form-label">Genre</label>
                                            <input type="text" class="form-control" name="genre">
                                        </div>
                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Description</label>
                                        <textarea class="form-control" name="description" rows="3"></textarea>
                                    </div>
                                </form>
                            </div>
                            <div class="modal-footer border-0">
                                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                                <button type="button" class="btn btn-primary">Submit Request</button>
                            </div>
                        </div>
                    </div>
                </div>

                <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
            </body>
            </html>