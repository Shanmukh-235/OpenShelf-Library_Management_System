<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.lms.model.Member" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Member - OpenShelf Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        /* Add the same styles from your other admin pages */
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
            background: url('https://www.shutterstock.com/image-photo/book-open-pages-close-up-600nw-2562942291.jpg') center/cover;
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
                <h1 class="page-title">Edit Member</h1>
                <p class="page-subtitle">Update member information</p>
            </div>

            <!-- Display Messages -->
            <% if(request.getAttribute("error") != null) { %>
                <div class="alert alert-danger animate__animated animate__shakeX mb-4">
                    <i class="fas fa-exclamation-triangle me-2"></i>
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>
            
            <% if(request.getAttribute("success") != null) { %>
                <div class="alert alert-success animate__animated animate__bounceIn mb-4">
                    <i class="fas fa-check-circle me-2"></i>
                    <%= request.getAttribute("success") %>
                </div>
            <% } %>

            <!-- Edit Member Form -->
            <div class="row justify-content-center">
                <div class="col-lg-8">
                    <div class="form-card animate__animated animate__fadeInUp">
                        <div class="form-content">
							<form action="/updatemember" method="post">
							    <input type="hidden" name="id" value="<%= ((Member) request.getAttribute("member")).getId() %>">
							    
							    <!-- HIDDEN PASSWORD FIELD - FIXES THE NULL PASSWORD ERROR -->
							    <input type="hidden" name="password" value="<%= ((Member) request.getAttribute("member")).getPassword() %>">
							    
							    <div class="row g-4">
							        <div class="col-md-6">
							            <label class="form-label">First Name *</label>
							            <input type="text" class="form-control" name="firstName" 
							                   value="<%= ((Member) request.getAttribute("member")).getFirstName() %>" required>
							        </div>
							        
							        <div class="col-md-6">
							            <label class="form-label">Last Name *</label>
							            <input type="text" class="form-control" name="lastName" 
							                   value="<%= ((Member) request.getAttribute("member")).getLastName() %>" required>
							        </div>
							        
							        <div class="col-12">
							            <label class="form-label">Email Address *</label>
							            <input type="email" class="form-control" name="email" 
							                   value="<%= ((Member) request.getAttribute("member")).getEmail() %>" required>
							        </div>
							        
							        <div class="col-md-6">
							            <label class="form-label">Phone Number</label>
							            <input type="tel" class="form-control" name="phone" 
							                   value="<%= ((Member) request.getAttribute("member")).getPhone() != null ? ((Member) request.getAttribute("member")).getPhone() : "" %>">
							        </div>
							        
							        <div class="col-md-6">
							            <label class="form-label">Role</label>
							            <select class="form-control" name="role" required>
							                <option value="MEMBER" <%= "MEMBER".equals(((Member) request.getAttribute("member")).getRole()) ? "selected" : "" %>>Member</option>
							                <option value="ADMIN" <%= "ADMIN".equals(((Member) request.getAttribute("member")).getRole()) ? "selected" : "" %>>Admin</option>
							            </select>
							        </div>
							        
							        <div class="col-12">
							            <label class="form-label">Address</label>
							            <textarea class="form-control" name="address" rows="3"><%= ((Member) request.getAttribute("member")).getAddress() != null ? ((Member) request.getAttribute("member")).getAddress() : "" %></textarea>
							        </div>
							        
							        <div class="col-md-6">
							            <div class="form-check form-switch">
							                <input class="form-check-input" type="checkbox" name="active" 
							                       <%= ((Member) request.getAttribute("member")).isActive() ? "checked" : "" %>>
							                <label class="form-check-label">Active Member</label>
							            </div>
							        </div>
							        
							        <div class="col-12">
							            <div class="d-flex gap-3 pt-3">
							                <button type="submit" class="btn btn-primary">
							                    <i class="fas fa-save me-2"></i>Update Member
							                </button>
							                <a href="/viewmembers" class="btn btn-outline-light">
							                    <i class="fas fa-times me-2"></i>Cancel
							                </a>
							            </div>
							        </div>
							    </div>
							</form>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>