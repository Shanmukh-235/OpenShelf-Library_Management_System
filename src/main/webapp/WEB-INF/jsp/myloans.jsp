<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.lms.model.Loan" %>
<%@ page import="java.time.LocalDate" %>
<%@ page import="java.time.temporal.ChronoUnit" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Loans - OpenShelf</title>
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
        
        .page-header {
            padding: 3rem 0 2rem;
            text-align: center;
        }
        
        .page-title {
            font-size: 3.5rem;
            font-weight: 800;
            background: linear-gradient(135deg, var(--primary), var(--accent));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 1rem;
        }
        
        .loan-card {
            background: rgba(255, 255, 255, 0.08);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 20px;
            padding: 2rem;
            margin-bottom: 1.5rem;
            transition: all 0.4s ease;
            position: relative;
            overflow: hidden;
        }
        
        .loan-card::before {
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
        
        .loan-content {
            position: relative;
            z-index: 2;
        }
        
        .loan-card:hover {
            transform: translateY(-5px);
            border-color: rgba(102, 126, 234, 0.3);
            box-shadow: 0 15px 30px rgba(0,0,0,0.3);
        }
        
        .book-cover-small {
            width: 80px;
            height: 100px;
            background: linear-gradient(135deg, var(--primary), var(--accent));
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 1.5rem;
            flex-shrink: 0;
        }
        
        .status-badge {
            padding: 0.5rem 1rem;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
            display: inline-block;
        }
        
        .status-active {
            background: rgba(40, 167, 69, 0.2);
            color: #28a745;
        }
        
        .status-overdue {
            background: rgba(220, 53, 69, 0.2);
            color: #dc3545;
            animation: pulse 2s infinite;
        }
        
        .status-returned {
            background: rgba(108, 117, 125, 0.2);
            color: #6c757d;
        }
        
        @keyframes pulse {
            0% { opacity: 1; }
            50% { opacity: 0.7; }
            100% { opacity: 1; }
        }
        
        .due-date-warning {
            background: linear-gradient(135deg, #dc3545, #c82333);
            color: white;
            padding: 1rem;
            border-radius: 10px;
            margin: 1rem 0;
        }
        
        .due-date-normal {
            background: rgba(255, 255, 255, 0.05);
            color: white;
            padding: 1rem;
            border-radius: 10px;
            margin: 1rem 0;
        }
        
        .btn-action {
            background: rgba(255, 255, 255, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
            color: white;
            padding: 0.5rem 1.2rem;
            border-radius: 10px;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            font-size: 0.9rem;
        }
        
        .btn-action:hover {
            transform: translateY(-2px);
        }
        
        .btn-renew:hover {
            background: #28a745;
        }
        
        .stats-card {
            background: rgba(255, 255, 255, 0.08);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 15px;
            padding: 1.5rem;
            text-align: center;
            transition: all 0.3s ease;
        }
        
        .stats-card:hover {
            transform: translateY(-5px);
            border-color: rgba(102, 126, 234, 0.3);
        }
        
        .stats-number {
            font-size: 2rem;
            font-weight: 800;
            background: linear-gradient(135deg, var(--primary), var(--accent));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 0.5rem;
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
        
        .empty-state {
            text-align: center;
            padding: 4rem 2rem;
        }
        
        .empty-icon {
            font-size: 4rem;
            color: rgba(255, 255, 255, 0.3);
            margin-bottom: 1.5rem;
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
                <a class="nav-link active" href="/myloans">My Loans</a>
                <a class="nav-link" href="/profile">Profile</a>
                <a class="nav-link" href="/logout">Logout</a>
            </div>
        </div>
    </nav>

    <!-- Page Header -->
    <section class="page-header">
        <div class="container">
            <h1 class="page-title animate__animated animate__fadeInDown">My Book Loans</h1>
            <p class="text-muted animate__animated animate__fadeInUp">Manage your current and past book loans</p>
        </div>
    </section>

    <!-- Main Content -->
    <div class="main-content">
        <div class="container">
            <!-- Statistics -->
            <div class="row mb-5">
                <div class="col-md-3">
                    <div class="stats-card animate__animated animate__fadeInUp">
                        <div class="stats-number">
                            <% 
                                List<Loan> loans = (List<Loan>) request.getAttribute("loans");
                                out.print(loans != null ? loans.size() : "0");
                            %>
                        </div>
                        <p class="mb-0">Total Loans</p>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card animate__animated animate__fadeInUp animate__delay-1s">
                        <div class="stats-number">
                            <% 
                                long activeLoans = loans != null ? 
                                    loans.stream().filter(l -> "ACTIVE".equals(l.getStatus())).count() : 0;
                                out.print(activeLoans);
                            %>
                        </div>
                        <p class="mb-0">Currently Reading</p>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card animate__animated animate__fadeInUp animate__delay-2s">
                        <div class="stats-number">
                            <% 
                                long overdueLoans = loans != null ? 
                                    loans.stream().filter(l -> "ACTIVE".equals(l.getStatus()) && 
                                        l.getDueDate().isBefore(LocalDate.now())).count() : 0;
                                out.print(overdueLoans);
                            %>
                        </div>
                        <p class="mb-0">Overdue</p>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card animate__animated animate__fadeInUp animate__delay-3s">
                        <div class="stats-number">$<%
                            double totalFines = loans != null ? 
                                loans.stream().mapToDouble(Loan::getFineAmount).sum() : 0;
                            out.print(String.format("%.2f", totalFines));
                        %></div>
                        <p class="mb-0">Total Fines</p>
                    </div>
                </div>
            </div>

            <!-- Loans List -->
            <div class="loans-container">
                <%
                    if (loans != null && !loans.isEmpty()) {
                        int animationDelay = 0;
                        for (Loan loan : loans) {
                            long daysBetween = ChronoUnit.DAYS.between(LocalDate.now(), loan.getDueDate());
                            String statusClass = "";
                            if ("ACTIVE".equals(loan.getStatus())) {
                                statusClass = daysBetween >= 0 ? "status-active" : "status-overdue";
                            } else if ("RETURNED".equals(loan.getStatus())) {
                                statusClass = "status-returned";
                            }
                %>
                <div class="loan-card animate__animated animate__fadeInUp" style="animation-delay: <%= animationDelay %>ms;">
                    <div class="loan-content">
                        <div class="row align-items-center">
                            <div class="col-md-2">
                                <div class="book-cover-small">
                                    <i class="fas fa-book"></i>
                                </div>
                            </div>
                            
                            <div class="col-md-6">
                                <h5 class="mb-2"><%= loan.getBook().getTitle() %></h5>
                                <p class="text-muted mb-2">by <%= loan.getBook().getAuthor() %></p>
                                <p class="mb-2">
                                    <small class="text-muted">
                                        Loaned on: <strong><%= loan.getLoanDate() %></strong>
                                    </small>
                                </p>
                                <span class="status-badge <%= statusClass %>">
                                    <i class="fas fa-circle me-1" style="font-size: 0.6rem;"></i>
                                    <%= loan.getStatus() %>
                                    <% if ("ACTIVE".equals(loan.getStatus()) && daysBetween < 0) { %>
                                     (Overdue)
                                    <% } %>
                                </span>
                            </div>
                            
                            <div class="col-md-4">
                                <!-- Due Date Info -->
                                <% if ("ACTIVE".equals(loan.getStatus())) { %>
                                    <% if (daysBetween < 0) { %>
                                    <div class="due-date-warning">
                                        <h6 class="mb-1">OVERDUE!</h6>
                                        <p class="mb-1">Due: <%= loan.getDueDate() %></p>
                                        <small><%= Math.abs(daysBetween) %> days late</small>
                                    </div>
                                    <% } else if (daysBetween <= 3) { %>
                                    <div class="due-date-warning">
                                        <h6 class="mb-1">Due Soon!</h6>
                                        <p class="mb-1">Due: <%= loan.getDueDate() %></p>
                                        <small><%= daysBetween %> days remaining</small>
                                    </div>
                                    <% } else { %>
                                    <div class="due-date-normal">
                                        <h6 class="mb-1">Due Date</h6>
                                        <p class="mb-1"><%= loan.getDueDate() %></p>
                                        <small><%= daysBetween %> days remaining</small>
                                    </div>
                                    <% } %>
                                    
                                    <!-- Action Buttons -->
                                    <div class="d-flex gap-2 mt-3">
                                        <a href="/returnbook?loanId=<%= loan.getId() %>" class="btn-action">
                                            <i class="fas fa-check me-1"></i>Return
                                        </a>
                                        <% if (daysBetween > 0) { %>
                                        <a href="#" class="btn-action btn-renew">
                                            <i class="fas fa-sync-alt me-1"></i>Renew
                                        </a>
                                        <% } %>
                                    </div>
                                <% } else { %>
                                    <div class="due-date-normal">
                                        <h6 class="mb-1">Returned</h6>
                                        <p class="mb-1"><%= loan.getReturnDate() %></p>
                                        <small>Loan completed</small>
                                    </div>
                                    
                                    <% if (loan.getFineAmount() > 0) { %>
                                    <div class="alert alert-danger mt-2 mb-0">
                                        <small>
                                            <i class="fas fa-exclamation-triangle me-1"></i>
                                            Fine: $<%= String.format("%.2f", loan.getFineAmount()) %>
                                        </small>
                                    </div>
                                    <% } %>
                                <% } %>
                            </div>
                        </div>
                    </div>
                </div>
                <%
                            animationDelay += 100;
                        }
                    } else {
                %>
                <div class="empty-state animate__animated animate__fadeIn">
                    <div class="empty-icon">
                        <i class="fas fa-book-open"></i>
                    </div>
                    <h4>No Book Loans</h4>
                    <p class="text-muted mb-4">You haven't borrowed any books yet.</p>
                    <a href="/member-search" class="btn btn-primary">
                        <i class="fas fa-search me-2"></i>Browse Books
                    </a>
                </div>
                <%
                    }
                %>
            </div>

            <!-- Loan History -->
            <% if (loans != null && !loans.isEmpty()) { %>
            <div class="row mt-5">
                <div class="col-12">
                    <div class="loan-card">
                        <div class="loan-content">
                            <h5 class="mb-4">Loan History Summary</h5>
                            <div class="row text-center">
                                <div class="col-md-3">
                                    <div class="stats-number" style="font-size: 1.5rem;">
                                        <% 
                                            long totalBooksRead = loans.stream()
                                                .filter(l -> "RETURNED".equals(l.getStatus()))
                                                .count();
                                            out.print(totalBooksRead);
                                        %>
                                    </div>
                                    <small class="text-muted">Books Read</small>
                                </div>
                                <div class="col-md-3">
                                    <div class="stats-number" style="font-size: 1.5rem;">95%</div>
                                    <small class="text-muted">On-time Returns</small>
                                </div>
                                <div class="col-md-3">
                                    <div class="stats-number" style="font-size: 1.5rem;">12</div>
                                    <small class="text-muted">Avg. Days per Book</small>
                                </div>
                                <div class="col-md-3">
                                    <div class="stats-number" style="font-size: 1.5rem;">3.2</div>
                                    <small class="text-muted">Books/Month</small>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <% } %>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>