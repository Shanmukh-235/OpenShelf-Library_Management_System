<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Issue Book - OpenShelf</title>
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
        
        .issue-container {
            max-width: 800px;
            margin: 2rem auto;
            padding: 0 1rem;
        }
        
        .issue-card {
            background: rgba(255, 255, 255, 0.08);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 25px;
            padding: 3rem;
            transition: all 0.4s ease;
            position: relative;
            overflow: hidden;
        }
        
        .issue-card::before {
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
        
        .issue-content {
            position: relative;
            z-index: 2;
        }
        
        .issue-card:hover {
            transform: translateY(-5px);
            border-color: rgba(102, 126, 234, 0.3);
            box-shadow: 0 20px 40px rgba(0,0,0,0.3);
        }
        
        .success-icon {
            font-size: 5rem;
            color: #28a745;
            margin-bottom: 2rem;
            animation: bounce 2s infinite;
        }
        
        @keyframes bounce {
            0%, 20%, 50%, 80%, 100% {transform: translateY(0);}
            40% {transform: translateY(-10px);}
            60% {transform: translateY(-5px);}
        }
        
        .book-details {
            background: rgba(255, 255, 255, 0.05);
            border-radius: 15px;
            padding: 2rem;
            margin: 2rem 0;
        }
        
        .book-cover {
            width: 120px;
            height: 150px;
            background: linear-gradient(135deg, var(--primary), var(--accent));
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 2rem;
            margin-right: 2rem;
        }
        
        .due-date {
            background: linear-gradient(135deg, var(--primary), var(--accent));
            color: white;
            padding: 1rem 2rem;
            border-radius: 15px;
            text-align: center;
            margin: 2rem 0;
        }
        
        .btn-continue {
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            border: none;
            border-radius: 15px;
            padding: 15px 40px;
            font-size: 1.1rem;
            font-weight: 600;
            color: white;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-block;
        }
        
        .btn-continue:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(102, 126, 234, 0.4);
            color: white;
        }
        
        .alert {
            border-radius: 15px;
            border: none;
            padding: 1rem 1.5rem;
        }
        
        .navbar-member {
            background: rgba(26, 26, 46, 0.9);
            backdrop-filter: blur(20px);
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            padding: 1rem 0;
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
    </style>
</head>
<body>
    <div class="book-background"></div>
    
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-member">
        <div class="container">
            <a class="navbar-brand logo" href="/member">
                <i class="fas fa-book-open me-2"></i>OpenShelf
            </a>
            <div class="navbar-nav ms-auto">
                <a class="nav-link" href="/member">Dashboard</a>
                <a class="nav-link" href="/member-search">Search Books</a>
                <a class="nav-link" href="/myloans">My Loans</a>
                <a class="nav-link" href="/profile">Profile</a>
                <a class="nav-link" href="/logout">Logout</a>
            </div>
        </div>
    </nav>

    <!-- Issue Book Content -->
    <div class="issue-container">
        <div class="issue-card animate__animated animate__zoomIn">
            <div class="issue-content text-center">
                <!-- Display Messages -->
                <% if(request.getAttribute("success") != null) { %>
                    <div class="success-icon">
                        <i class="fas fa-check-circle"></i>
                    </div>
                    <h2 class="mb-3">Book Issued Successfully!</h2>
                    <p class="text-muted mb-4">Your book has been successfully issued and added to your account.</p>
                    
                    <!-- Book Details -->
                    <div class="book-details">
                        <div class="d-flex align-items-center justify-content-center">
                            <div class="book-cover">
                                <i class="fas fa-book"></i>
                            </div>
                            <div class="text-start">
                                <h4 class="mb-2">The Great Gatsby</h4>
                                <p class="text-muted mb-1">by F. Scott Fitzgerald</p>
                                <p class="mb-0"><small>Fiction • ISBN: 978-0-7432-7356-5</small></p>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Due Date -->
                    <div class="due-date">
                        <h5 class="mb-1">Due Date</h5>
                        <h3 class="mb-0">January 29, 2024</h3>
                        <small>14 days from today</small>
                    </div>
                    
                    <!-- Important Notes -->
                    <div class="alert alert-info text-start">
                        <h6><i class="fas fa-info-circle me-2"></i>Important Information</h6>
                        <ul class="mb-0 ps-3">
                            <li>Please return the book on or before the due date to avoid late fees</li>
                            <li>Late returns incur a fee of $2 per day</li>
                            <li>You can renew the book online if no one else has reserved it</li>
                            <li>Maximum of 5 books can be borrowed at a time</li>
                        </ul>
                    </div>
                    
                    <!-- Action Buttons -->
                    <div class="d-flex gap-3 justify-content-center mt-4">
                        <a href="/myloans" class="btn btn-continue">
                            <i class="fas fa-list me-2"></i>View My Loans
                        </a>
                        <a href="/member-search" class="btn btn-outline-light">
                            <i class="fas fa-search me-2"></i>Find More Books
                        </a>
                    </div>
                <% } else if(request.getAttribute("error") != null) { %>
                    <div class="alert alert-danger animate__animated animate__shakeX">
                        <i class="fas fa-exclamation-triangle me-2"></i>
                        <h4 class="mb-2">Unable to Issue Book</h4>
                        <p class="mb-0"><%= request.getAttribute("error") %></p>
                    </div>
                    
                    <div class="d-flex gap-3 justify-content-center mt-4">
                        <a href="/member-search" class="btn btn-continue">
                            <i class="fas fa-search me-2"></i>Browse Other Books
                        </a>
                        <a href="/myloans" class="btn btn-outline-light">
                            <i class="fas fa-list me-2"></i>View My Loans
                        </a>
                    </div>
                <% } else { %>
                    <div class="alert alert-warning">
                        <i class="fas fa-exclamation-circle me-2"></i>
                        <h4 class="mb-2">Book Issue Processing</h4>
                        <p class="mb-0">Please wait while we process your book issue request...</p>
                    </div>
                <% } %>
            </div>
        </div>

        <!-- Additional Information -->
        <div class="row mt-5">
            <div class="col-md-4">
                <div class="issue-card text-center">
                    <div class="issue-content">
                        <i class="fas fa-clock fa-2x text-warning mb-3"></i>
                        <h5>Loan Period</h5>
                        <p class="text-muted mb-0">14 days standard loan period</p>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="issue-card text-center">
                    <div class="issue-content">
                        <i class="fas fa-sync-alt fa-2x text-info mb-3"></i>
                        <h5>Renewals</h5>
                        <p class="text-muted mb-0">Up to 2 renewals if available</p>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="issue-card text-center">
                    <div class="issue-content">
                        <i class="fas fa-dollar-sign fa-2x text-danger mb-3"></i>
                        <h5>Late Fees</h5>
                        <p class="text-muted mb-0">$2 per day for overdue books</p>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>