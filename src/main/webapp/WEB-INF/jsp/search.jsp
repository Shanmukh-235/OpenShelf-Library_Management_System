<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.lms.model.Book" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Search Results - OpenShelf</title>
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
        
        .navbar {
            background: rgba(26, 26, 46, 0.9);
            backdrop-filter: blur(20px);
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            padding: 1rem 0;
        }
        
        .search-hero {
            padding: 6rem 0 3rem;
            text-align: center;
        }
        
        .search-title {
            font-size: 3rem;
            font-weight: 800;
            background: linear-gradient(135deg, var(--primary), var(--accent));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 1rem;
        }
        
        .search-card {
            background: rgba(255, 255, 255, 0.08);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 20px;
            padding: 2rem;
            transition: all 0.4s ease;
            position: relative;
            overflow: hidden;
            height: 100%;
        }
        
        .search-card::before {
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
        
        .search-card:hover {
            transform: translateY(-8px);
            border-color: rgba(102, 126, 234, 0.3);
            box-shadow: 0 20px 40px rgba(0,0,0,0.3);
        }
        
        .book-cover {
            width: 100%;
            height: 180px;
            background: linear-gradient(135deg, var(--primary), var(--accent));
            border-radius: 15px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 1.5rem;
        }
        
        .book-cover i {
            font-size: 3.5rem;
            color: white;
            opacity: 0.8;
        }
        
        .book-title {
            font-size: 1.2rem;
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
        
        .search-box {
            background: rgba(255, 255, 255, 0.08);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 15px;
            padding: 1rem 1.5rem;
            color: white;
            transition: all 0.3s ease;
            font-size: 1.1rem;
        }
        
        .search-box:focus {
            background: rgba(255, 255, 255, 0.12);
            border-color: var(--primary);
            box-shadow: 0 0 0 0.2rem rgba(102, 126, 234, 0.25);
            color: white;
        }
        
        .search-box::placeholder {
            color: rgba(255, 255, 255, 0.6);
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
        
        .results-count {
            color: rgba(255, 255, 255, 0.7);
            font-size: 1.1rem;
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
    <nav class="navbar navbar-expand-lg navbar-dark fixed-top">
        <div class="container">
            <a class="navbar-brand logo" href="/">
                <i class="fas fa-book-open me-2"></i>OpenShelf
            </a>
            <div class="navbar-nav ms-auto">
                <a class="nav-link" href="/">Home</a>
                <a class="nav-link" href="/login">Login</a>
                <a class="nav-link" href="/register">Register</a>
                <a class="nav-link" href="/aboutus">About Us</a>
                <a class="nav-link" href="/contactus">Contact</a>
            </div>
        </div>
    </nav>

    <!-- Search Hero -->
    <section class="search-hero">
        <div class="container">
            <h1 class="search-title animate__animated animate__fadeInDown">Search Results</h1>
            
            <!-- Search Form -->
            <form action="/search" method="get" class="animate__animated animate__fadeInUp animate__delay-1s">
                <div class="row justify-content-center">
                    <div class="col-lg-8">
                        <div class="input-group">
                            <input type="text" class="form-control search-box" name="query" 
                                   value="<%= request.getParameter("query") != null ? request.getParameter("query") : "" %>"
                                   placeholder="Search by title, author, genre, or ISBN...">
                            <button class="btn btn-primary" type="submit" style="border-radius: 0 15px 15px 0;">
                                <i class="fas fa-search"></i>
                            </button>
                        </div>
                    </div>
                </div>
            </form>
        </div>
    </section>

    <!-- Main Content -->
    <div class="container mb-5">
        <!-- Results Header -->
        <div class="d-flex justify-content-between align-items-center mb-4 animate__animated animate__fadeIn">
            <h4>Search Results</h4>
            <div class="results-count">
                <% 
                    List<Book> books = (List<Book>) request.getAttribute("books");
                    String query = (String) request.getAttribute("query");
                    if (books != null) {
                        out.print(books.size() + " books found");
                        if (query != null && !query.isEmpty()) {
                            out.print(" for \"" + query + "\"");
                        }
                    } else {
                        out.print("0 books found");
                    }
                %>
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
                <div class="search-card animate__animated animate__fadeInUp" style="animation-delay: <%= animationDelay %>ms;">
                    <div class="card-content">
                        <div class="book-cover">
                            <i class="fas fa-book"></i>
                        </div>
                        
                        <h5 class="book-title"><%= book.getTitle() %></h5>
                        <p class="book-author">by <%= book.getAuthor() %></p>
                        
                        <div class="book-meta">
                            <span class="book-genre"><%= book.getGenre() %></span>
                            <span class="book-copies">
                                <%= book.getAvailableCopies() %> available
                            </span>
                        </div>
                        
                        <p class="book-description small text-muted mb-3">
                            <%= book.getDescription() != null && book.getDescription().length() > 80 ? 
                                book.getDescription().substring(0, 80) + "..." : 
                                book.getDescription() != null ? book.getDescription() : "No description available" %>
                        </p>
                        
                        <div class="d-grid">
                            <a href="/login" class="btn btn-outline-primary">
                                <i class="fas fa-sign-in-alt me-2"></i>Login to Borrow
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
                <div class="search-card text-center p-5 animate__animated animate__fadeIn">
                    <div class="card-content">
                        <i class="fas fa-search fa-4x text-muted mb-3"></i>
                        <h4>No Books Found</h4>
                        <p class="text-muted mb-4">
                            <% if (query != null && !query.isEmpty()) { %>
                            No books found matching "<%= query %>". Try different keywords or browse all books.
                            <% } else { %>
                            Start searching to find books in our library collection.
                            <% } %>
                        </p>
                        <div class="d-flex gap-3 justify-content-center">
                            <a href="/search" class="btn btn-primary">
                                <i class="fas fa-redo me-2"></i>Browse All Books
                            </a>
                            <a href="/login" class="btn btn-outline-primary">
                                <i class="fas fa-sign-in-alt me-2"></i>Member Login
                            </a>
                        </div>
                    </div>
                </div>
            </div>
            <%
                }
            %>
        </div>

        <!-- Call to Action -->
        <div class="row mt-5">
            <div class="col-12">
                <div class="search-card text-center">
                    <div class="card-content">
                        <h3 class="mb-3">Become a Library Member</h3>
                        <p class="text-muted mb-4">Join thousands of readers and get access to our entire book collection</p>
                        <div class="d-flex gap-3 justify-content-center">
                            <a href="/register" class="btn btn-primary btn-lg">
                                <i class="fas fa-user-plus me-2"></i>Sign Up Free
                            </a>
                            <a href="/login" class="btn btn-outline-primary btn-lg">
                                <i class="fas fa-sign-in-alt me-2"></i>Member Login
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>