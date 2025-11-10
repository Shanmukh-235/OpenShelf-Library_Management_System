<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.lms.model.Book" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Book - OpenShelf Admin</title>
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
        
        .form-card {
            background: rgba(255, 255, 255, 0.08);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 25px;
            padding: 3rem;
            transition: all 0.4s ease;
            position: relative;
            overflow: hidden;
        }
        
        .form-card::before {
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
        
        .form-content {
            position: relative;
            z-index: 2;
        }
        
        .form-card:hover {
            border-color: rgba(102, 126, 234, 0.3);
            box-shadow: 0 20px 40px rgba(0,0,0,0.3);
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
        
        .form-label {
            font-weight: 600;
            color: rgba(255, 255, 255, 0.9);
            margin-bottom: 0.8rem;
        }
        
        .btn-submit {
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            border: none;
            border-radius: 15px;
            padding: 15px 40px;
            font-size: 1.1rem;
            font-weight: 600;
            color: white;
            transition: all 0.3s ease;
        }
        
        .btn-submit:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(102, 126, 234, 0.4);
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
        
        .page-subtitle {
            color: rgba(255, 255, 255, 0.7);
            font-size: 1.1rem;
        }
        
        .book-preview {
            background: rgba(255, 255, 255, 0.05);
            border-radius: 20px;
            padding: 2rem;
            text-align: center;
        }
        
        .book-cover-large {
            width: 200px;
            height: 250px;
            background: linear-gradient(135deg, var(--primary), var(--accent));
            border-radius: 15px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            margin: 0 auto 2rem;
            font-size: 3rem;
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
                <h1 class="page-title">Edit Book</h1>
                <p class="page-subtitle">Update book information in the library collection</p>
            </div>

            <!-- Display Messages -->
            <% if(request.getAttribute("error") != null) { %>
                <div class="alert alert-danger animate__animated animate__shakeX mb-4">
                    <i class="fas fa-exclamation-triangle me-2"></i>
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>

            <div class="row">
                <!-- Book Preview -->
                <div class="col-lg-4 mb-4">
                    <div class="book-preview animate__animated animate__fadeInLeft">
                        <div class="book-cover-large">
                            <i class="fas fa-book"></i>
                        </div>
                        <h4><%= ((Book) request.getAttribute("book")).getTitle() %></h4>
                        <p class="text-muted">by <%= ((Book) request.getAttribute("book")).getAuthor() %></p>
                        <div class="row text-center">
                            <div class="col-6">
                                <div class="fw-bold text-primary"><%= ((Book) request.getAttribute("book")).getAvailableCopies() %></div>
                                <small class="text-muted">Available</small>
                            </div>
                            <div class="col-6">
                                <div class="fw-bold text-info"><%= ((Book) request.getAttribute("book")).getTotalCopies() %></div>
                                <small class="text-muted">Total Copies</small>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Edit Form -->
                <div class="col-lg-8">
                    <div class="form-card animate__animated animate__fadeInRight">
                        <div class="form-content">
                            <form action="/editbook" method="post">
                                <input type="hidden" name="id" value="<%= ((Book) request.getAttribute("book")).getId() %>">
                                
                                <div class="row g-4">
                                    <div class="col-md-6">
                                        <label class="form-label">Book Title *</label>
                                        <input type="text" class="form-control" name="title" 
                                               value="<%= ((Book) request.getAttribute("book")).getTitle() %>" required>
                                    </div>
                                    
                                    <div class="col-md-6">
                                        <label class="form-label">Author *</label>
                                        <input type="text" class="form-control" name="author" 
                                               value="<%= ((Book) request.getAttribute("book")).getAuthor() %>" required>
                                    </div>
                                    
                                    <div class="col-md-6">
                                        <label class="form-label">ISBN *</label>
                                        <input type="text" class="form-control" name="isbn" 
                                               value="<%= ((Book) request.getAttribute("book")).getIsbn() %>" required>
                                    </div>
                                    
                                    <div class="col-md-6">
                                        <label class="form-label">Genre *</label>
                                        <select class="form-control" name="genre" required>
                                            <option value="<%= ((Book) request.getAttribute("book")).getGenre() %>" selected>
                                                <%= ((Book) request.getAttribute("book")).getGenre() %>
                                            </option>
                                            <option value="Fiction">Fiction</option>
                                            <option value="Non-Fiction">Non-Fiction</option>
                                            <option value="Science Fiction">Science Fiction</option>
                                            <option value="Fantasy">Fantasy</option>
                                            <option value="Mystery">Mystery</option>
                                            <option value="Romance">Romance</option>
                                            <option value="Thriller">Thriller</option>
                                            <option value="Biography">Biography</option>
                                            <option value="History">History</option>
                                            <option value="Science">Science</option>
                                            <option value="Technology">Technology</option>
                                            <option value="Art">Art</option>
                                            <option value="Children">Children</option>
                                            <option value="Young Adult">Young Adult</option>
                                        </select>
                                    </div>
                                    
                                    <div class="col-md-6">
                                        <label class="form-label">Publication Year</label>
                                        <input type="number" class="form-control" name="publicationYear" 
                                               value="<%= ((Book) request.getAttribute("book")).getPublicationYear() %>"
                                               min="1000" max="2030">
                                    </div>
                                    
                                    <div class="col-md-6">
                                        <label class="form-label">Total Copies *</label>
                                        <input type="number" class="form-control" name="totalCopies" 
                                               value="<%= ((Book) request.getAttribute("book")).getTotalCopies() %>" min="1" required>
                                    </div>
                                    
                                    <div class="col-md-6">
                                        <label class="form-label">Available Copies *</label>
                                        <input type="number" class="form-control" name="availableCopies" 
                                               value="<%= ((Book) request.getAttribute("book")).getAvailableCopies() %>" 
                                               min="0" max="<%= ((Book) request.getAttribute("book")).getTotalCopies() %>" required>
                                    </div>
                                    
                                    <div class="col-12">
                                        <label class="form-label">Book Description</label>
                                        <textarea class="form-control" name="description" rows="5" 
                                                  placeholder="Enter book description..."><%= ((Book) request.getAttribute("book")).getDescription() != null ? ((Book) request.getAttribute("book")).getDescription() : "" %></textarea>
                                    </div>
                                    
                                    <div class="col-12">
                                        <div class="d-flex gap-3 pt-3">
                                            <button type="submit" class="btn btn-submit">
                                                <i class="fas fa-save me-2"></i>Update Book
                                            </button>
                                            <a href="/viewbooks" class="btn btn-outline-light">
                                                <i class="fas fa-times me-2"></i>Cancel
                                            </a>
                                            <a href="/deletebook?id=<%= ((Book) request.getAttribute("book")).getId() %>" 
                                               class="btn btn-outline-danger"
                                               onclick="return confirm('Are you sure you want to delete this book? This action cannot be undone.')">
                                                <i class="fas fa-trash me-2"></i>Delete Book
                                            </a>
                                        </div>
                                    </div>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Book Statistics -->
            <div class="row mt-5">
                <div class="col-md-3">
                    <div class="form-card text-center">
                        <div class="form-content">
                            <i class="fas fa-exchange-alt fa-2x text-primary mb-3"></i>
                            <h4>15</h4>
                            <p class="mb-0">Total Loans</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="form-card text-center">
                        <div class="form-content">
                            <i class="fas fa-star fa-2x text-warning mb-3"></i>
                            <h4>4.2</h4>
                            <p class="mb-0">Average Rating</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="form-card text-center">
                        <div class="form-content">
                            <i class="fas fa-eye fa-2x text-info mb-3"></i>
                            <h4>128</h4>
                            <p class="mb-0">Views This Month</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="form-card text-center">
                        <div class="form-content">
                            <i class="fas fa-heart fa-2x text-danger mb-3"></i>
                            <h4>23</h4>
                            <p class="mb-0">In Wishlists</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>