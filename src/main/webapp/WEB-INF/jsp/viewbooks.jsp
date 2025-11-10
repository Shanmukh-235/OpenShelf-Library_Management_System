<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.lms.model.Book" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Books - OpenShelf Admin</title>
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
        
        .card-glass {
            background: rgba(255, 255, 255, 0.08);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 20px;
            transition: all 0.4s ease;
            position: relative;
            overflow: hidden;
        }
        
        .card-glass::before {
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
        
        .card-glass:hover {
            transform: translateY(-8px);
            border-color: rgba(102, 126, 234, 0.3);
            box-shadow: 0 20px 40px rgba(0,0,0,0.3);
        }
        
        .book-cover {
            width: 100%;
            height: 200px;
            background: linear-gradient(135deg, var(--primary), var(--accent));
            border-radius: 15px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 1.5rem;
        }
        
        .book-cover i {
            font-size: 4rem;
            color: white;
            opacity: 0.8;
        }
        
        .book-title {
            font-size: 1.3rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
            color: white;
        }
        
        .book-author {
            color: rgba(255, 255, 255, 0.7);
            margin-bottom: 1rem;
        }
        
        .book-meta {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 1rem;
        }
        
        .book-genre {
            background: rgba(102, 126, 234, 0.2);
            color: var(--primary);
            padding: 0.3rem 0.8rem;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
        }
        
        .book-copies {
            color: rgba(255, 255, 255, 0.8);
            font-size: 0.9rem;
        }
        
        .btn-action {
            background: rgba(255, 255, 255, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
            color: white;
            padding: 0.5rem 1rem;
            border-radius: 10px;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-block;
            margin-right: 0.5rem;
        }
        
        .btn-action:hover {
            background: var(--primary);
            transform: translateY(-2px);
        }
        
        .search-box {
            background: rgba(255, 255, 255, 0.08);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 15px;
            padding: 1rem 1.5rem;
            color: white;
            transition: all 0.3s ease;
        }
        
        .search-box:focus {
            background: rgba(255, 255, 255, 0.12);
            border-color: var(--primary);
            box-shadow: 0 0 0 0.2rem rgba(102, 126, 234, 0.25);
            color: white;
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
        
        .alert {
            border-radius: 15px;
            border: none;
            padding: 1rem 1.5rem;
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
                        <h1 class="page-title">Book Collection</h1>
                        <p class="text-muted">Manage and view all books in the library</p>
                    </div>
                    <div class="col-md-6 text-end">
                        <a href="/addbook" class="btn btn-primary">
                            <i class="fas fa-plus-circle me-2"></i>Add New Book
                        </a>
                    </div>
                </div>
            </div>

            <!-- Display Messages -->
            <% if(request.getAttribute("success") != null) { %>
                <div class="alert alert-success animate__animated animate__bounceIn mb-4">
                    <i class="fas fa-check-circle me-2"></i>
                    <%= request.getAttribute("success") %>
                </div>
            <% } %>

            <!-- Search and Filters -->
            <div class="row mb-4">
                <div class="col-md-8">
                    <form action="/search" method="get">
                        <div class="input-group">
                            <input type="text" class="form-control search-box" name="query" placeholder="Search books by title, author, or genre...">
                            <button class="btn btn-primary" type="submit">
                                <i class="fas fa-search"></i>
                            </button>
                        </div>
                    </form>
                </div>
                <div class="col-md-4">
                    <select class="form-control search-box">
                        <option value="">All Genres</option>
                        <option value="Fiction">Fiction</option>
                        <option value="Non-Fiction">Non-Fiction</option>
                        <option value="Science">Science</option>
                        <option value="Technology">Technology</option>
                    </select>
                </div>
            </div>

            <!-- Statistics -->
            <div class="row mb-5">
                <div class="col-md-3">
                    <div class="stats-card animate__animated animate__fadeInUp">
                        <div class="stats-number">
                            <% 
                                List<Book> books = (List<Book>) request.getAttribute("books");
                                out.print(books != null ? books.size() : "0");
                            %>
                        </div>
                        <p class="mb-0">Total Books</p>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card animate__animated animate__fadeInUp animate__delay-1s">
                        <div class="stats-number">
                            <% 
                                long availableBooks = books != null ? 
                                    books.stream().filter(b -> b.getAvailableCopies() > 0).count() : 0;
                                out.print(availableBooks);
                            %>
                        </div>
                        <p class="mb-0">Available Now</p>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card animate__animated animate__fadeInUp animate__delay-2s">
                        <div class="stats-number">45</div>
                        <p class="mb-0">Genres</p>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card animate__animated animate__fadeInUp animate__delay-3s">
                        <div class="stats-number">28</div>
                        <p class="mb-0">New This Month</p>
                    </div>
                </div>
            </div>

            <!-- Books Grid -->
            <div class="row g-4">
                <%
                    if (books != null && !books.isEmpty()) {
                        int animationDelay = 0;
                        for (Book book : books) {
                %>
                <div class="col-xl-3 col-lg-4 col-md-6">
                    <div class="card-glass animate__animated animate__fadeInUp" style="animation-delay: <%= animationDelay %>ms;">
                        <div class="card-content p-4">
                            <div class="book-cover">
                                <i class="fas fa-book"></i>
                            </div>
                            
                            <h5 class="book-title"><%= book.getTitle() %></h5>
                            <p class="book-author">by <%= book.getAuthor() %></p>
                            
                            <div class="book-meta">
                                <span class="book-genre"><%= book.getGenre() %></span>
                                <span class="book-copies">
                                    <%= book.getAvailableCopies() %>/<%= book.getTotalCopies() %> available
                                </span>
                            </div>
                            
                            <p class="book-description small text-muted mb-3">
                                <%= book.getDescription() != null && book.getDescription().length() > 100 ? 
                                    book.getDescription().substring(0, 100) + "..." : 
                                    book.getDescription() != null ? book.getDescription() : "No description available" %>
                            </p>
                            
                            <div class="d-flex justify-content-between">
                                <a href="/editbook?id=<%= book.getId() %>" class="btn-action">
                                    <i class="fas fa-edit me-1"></i>Edit
                                </a>
                                <a href="/deletebook?id=<%= book.getId() %>" class="btn-action text-danger" 
                                   onclick="return confirm('Are you sure you want to delete this book?')">
                                    <i class="fas fa-trash me-1"></i>Delete
                                </a>
                                <a href="/issuebook?bookId=<%= book.getId() %>" class="btn-action text-success">
                                    <i class="fas fa-share me-1"></i>Issue
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
                <%
                            animationDelay += 100;
                        }
                    } else {
                %>
                <div class="col-12">
                    <div class="card-glass text-center p-5 animate__animated animate__fadeIn">
                        <div class="card-content">
                            <i class="fas fa-book fa-4x text-muted mb-3"></i>
                            <h4>No Books Found</h4>
                            <p class="text-muted">There are no books in the library yet.</p>
                            <a href="/addbook" class="btn btn-primary">
                                <i class="fas fa-plus-circle me-2"></i>Add First Book
                            </a>
                        </div>
                    </div>
                </div>
                <%
                    }
                %>
            </div>

            <!-- Pagination -->
            <div class="row mt-5">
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