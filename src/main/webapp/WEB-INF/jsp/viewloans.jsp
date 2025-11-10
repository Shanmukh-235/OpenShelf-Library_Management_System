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
    <title>View Loans - OpenShelf Admin</title>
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
        
        .navbar-admin {
            background: rgba(26, 26, 46, 0.9);
            backdrop-filter: blur(20px);
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            padding: 1rem 0;
        }
        
        .main-content {
            padding: 2rem;
            margin-left: 250px;
        }
        
        .sidebar {
            background: rgba(255, 255, 255, 0.08);
            backdrop-filter: blur(20px);
            border-right: 1px solid rgba(255, 255, 255, 0.1);
            min-height: 100vh;
            width: 250px;
            position: fixed;
            left: 0;
            top: 0;
            padding-top: 80px;
        }
        
        .page-header {
            margin-bottom: 2rem;
        }
        
        .page-title {
            font-size: 2.5rem;
            font-weight: 700;
            background: linear-gradient(135deg, var(--primary), var(--accent));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 0.5rem;
        }
        
        .table-glass {
            background: rgba(255, 255, 255, 0.08);
            backdrop-filter: blur(20px);
            border-radius: 20px;
            overflow: hidden;
            border: 1px solid rgba(255, 255, 255, 0.1);
        }
        
        .table-glass th {
            background: rgba(255, 255, 255, 0.1);
            border: none;
            color: var(--primary);
            font-weight: 600;
            padding: 1.5rem;
            font-size: 1rem;
        }
        
        .table-glass td {
            background: rgba(255, 255, 255, 0.05);
            border: none;
            color: rgba(255, 255, 255, 0.9);
            padding: 1.2rem 1.5rem;
            vertical-align: middle;
            border-bottom: 1px solid rgba(255, 255, 255, 0.05);
        }
        
        .table-glass tbody tr {
            transition: all 0.3s ease;
        }
        
        .table-glass tbody tr:hover {
            background: rgba(255, 255, 255, 0.1);
            transform: scale(1.01);
        }
        
        .status-badge {
            padding: 0.4rem 0.8rem;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
        }
        
        .status-active {
            background: rgba(40, 167, 69, 0.2);
            color: #28a745;
        }
        
        .status-returned {
            background: rgba(108, 117, 125, 0.2);
            color: #6c757d;
        }
        
        .status-overdue {
            background: rgba(220, 53, 69, 0.2);
            color: #dc3545;
            animation: pulse 2s infinite;
        }
        
        @keyframes pulse {
            0% { opacity: 1; }
            50% { opacity: 0.7; }
            100% { opacity: 1; }
        }
        
        .btn-action {
            background: rgba(255, 255, 255, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
            color: white;
            padding: 0.4rem 0.8rem;
            border-radius: 8px;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 0.3rem;
            font-size: 0.85rem;
        }
        
        .btn-action:hover {
            background: var(--primary);
            transform: translateY(-2px);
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
        
        .days-left {
            font-weight: 600;
            padding: 0.3rem 0.6rem;
            border-radius: 10px;
        }
        
        .days-positive {
            background: rgba(40, 167, 69, 0.2);
            color: #28a745;
        }
        
        .days-negative {
            background: rgba(220, 53, 69, 0.2);
            color: #dc3545;
        }
        
        .book-cover-small {
            width: 40px;
            height: 50px;
            background: linear-gradient(135deg, var(--primary), var(--accent));
            border-radius: 5px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 0.8rem;
        }
    </style>
</head>
<body>
    <div class="book-background"></div>
    
    <!-- Top Navigation -->
    <nav class="navbar-admin fixed-top">
        <div class="container-fluid">
            <a class="navbar-brand logo" href="/admin">
                <i class="fas fa-book-open me-2"></i>OpenShelf Admin
            </a>
            <div class="d-flex align-items-center">
                <span class="text-light me-3">
                    Welcome, <%= session.getAttribute("userName") != null ? session.getAttribute("userName") : "Admin" %>
                </span>
                <a href="/logout" class="btn btn-outline-light btn-sm">
                    <i class="fas fa-sign-out-alt me-1"></i>Logout
                </a>
            </div>
        </div>
    </nav>

    <!-- Sidebar -->
    <div class="sidebar">
        <%@ include file="admin-sidebar.jsp" %>
    </div>

    <!-- Main Content -->
    <div class="main-content">
        <div class="container-fluid">
            <!-- Page Header -->
            <div class="page-header animate__animated animate__fadeInDown">
                <div class="row align-items-center">
                    <div class="col-md-6">
                        <h1 class="page-title">Book Loans</h1>
                        <p class="text-muted">Manage and track all book loans</p>
                    </div>
                    <div class="col-md-6 text-end">
                        <a href="/issuebook" class="btn btn-primary">
                            <i class="fas fa-share-square me-2"></i>Issue New Book
                        </a>
                    </div>
                </div>
            </div>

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
                        <p class="mb-0">Active Loans</p>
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

            <!-- Loans Table -->
            <div class="table-glass animate__animated animate__fadeInUp">
                <div class="table-responsive">
                    <table class="table table-hover mb-0">
                        <thead>
                            <tr>
                                <th>Book</th>
                                <th>Member</th>
                                <th>Loan Date</th>
                                <th>Due Date</th>
                                <th>Days Left</th>
                                <th>Status</th>
                                <th>Fine</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                if (loans != null && !loans.isEmpty()) {
                                    for (Loan loan : loans) {
                                        long daysBetween = ChronoUnit.DAYS.between(LocalDate.now(), loan.getDueDate());
                                        String daysClass = daysBetween >= 0 ? "days-positive" : "days-negative";
                                        String daysText = daysBetween >= 0 ? daysBetween + " days" : Math.abs(daysBetween) + " days overdue";
                            %>
                            <tr>
                                <td>
                                    <div class="d-flex align-items-center">
                                        <div class="book-cover-small me-3">
                                            <i class="fas fa-book"></i>
                                        </div>
                                        <div>
                                            <div class="fw-bold"><%= loan.getBook().getTitle() %></div>
                                            <small class="text-muted"><%= loan.getBook().getAuthor() %></small>
                                        </div>
                                    </div>
                                </td>
                                <td>
                                    <div class="fw-bold"><%= loan.getMember().getFullName() %></div>
                                    <small class="text-muted"><%= loan.getMember().getEmail() %></small>
                                </td>
                                <td><%= loan.getLoanDate() %></td>
                                <td><%= loan.getDueDate() %></td>
                                <td>
                                    <span class="days-left <%= daysClass %>">
                                        <%= daysText %>
                                    </span>
                                </td>
                                <td>
                                    <span class="status-badge 
                                        <%= "ACTIVE".equals(loan.getStatus()) && daysBetween >= 0 ? "status-active" : "" %>
                                        <%= "ACTIVE".equals(loan.getStatus()) && daysBetween < 0 ? "status-overdue" : "" %>
                                        <%= "RETURNED".equals(loan.getStatus()) ? "status-returned" : "" %>">
                                        <%= loan.getStatus() %>
                                        <%= "ACTIVE".equals(loan.getStatus()) && daysBetween < 0 ? " (Overdue)" : "" %>
                                    </span>
                                </td>
                                <td>
                                    $<%= String.format("%.2f", loan.getFineAmount()) %>
                                </td>
                                <td>
                                    <div class="d-flex gap-2">
                                        <% if ("ACTIVE".equals(loan.getStatus())) { %>
                                        <a href="/returnbook?loanId=<%= loan.getId() %>" class="btn-action text-success">
                                            <i class="fas fa-check"></i>Return
                                        </a>
                                        <% } %>
                                        <a href="#" class="btn-action">
                                            <i class="fas fa-eye"></i>
                                        </a>
                                        <a href="#" class="btn-action text-warning">
                                            <i class="fas fa-edit"></i>
                                        </a>
                                    </div>
                                </td>
                            </tr>
                            <%
                                    }
                                } else {
                            %>
                            <tr>
                                <td colspan="8" class="text-center py-5">
                                    <i class="fas fa-exchange-alt fa-3x text-muted mb-3"></i>
                                    <h5>No Loans Found</h5>
                                    <p class="text-muted">There are no active or historical loans.</p>
                                    <a href="/issuebook" class="btn btn-primary">
                                        <i class="fas fa-share-square me-2"></i>Issue First Book
                                    </a>
                                </td>
                            </tr>
                            <%
                                }
                            %>
                        </tbody>
                    </table>
                </div>
            </div>

            <!-- Pagination -->
            <div class="row mt-4">
                <div class="col-12">
                    <nav>
                        <ul class="pagination justify-content-center">
                            <li class="page-item disabled">
                                <a class="page-link" href="#">Previous</a>
                            </li>
                            <li class="page-item active"><a class="page-link" href="#">1</a></li>
                            <li class="page-item"><a class="page-link" href="#">2</a></li>
                            <li class="page-item"><a class="page-link" href="#">3</a></li>
                            <li class="page-item">
                                <a class="page-link" href="#">Next</a>
                            </li>
                        </ul>
                    </nav>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>