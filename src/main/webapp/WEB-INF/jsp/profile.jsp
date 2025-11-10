<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.lms.model.Member" %>
<%
    Boolean isAdmin = (Boolean) request.getAttribute("isAdmin");
    if (isAdmin == null) isAdmin = false;
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profile - OpenShelf</title>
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
        
        .profile-container {
            max-width: 1200px;
            margin: 0 auto;
        }
        
        .profile-header {
            text-align: center;
            padding: 3rem 0;
        }
        
        .profile-title {
            font-size: 3rem;
            font-weight: 800;
            background: linear-gradient(135deg, var(--primary), var(--accent));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 1rem;
        }
        
        .profile-card {
            background: rgba(255, 255, 255, 0.08);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 25px;
            padding: 3rem;
            transition: all 0.4s ease;
            position: relative;
            overflow: hidden;
        }
        
        .profile-card::before {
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
        
        .profile-content {
            position: relative;
            z-index: 2;
        }
        
        .profile-card:hover {
            transform: translateY(-5px);
            border-color: rgba(102, 126, 234, 0.3);
            box-shadow: 0 20px 40px rgba(0,0,0,0.3);
        }
        
        .profile-avatar {
            width: 150px;
            height: 150px;
            border-radius: 50%;
            background: linear-gradient(135deg, var(--primary), var(--accent));
            margin: 0 auto 2rem;
            display: flex;
            align-items: center;
            justify-content: center;
            border: 5px solid rgba(255, 255, 255, 0.2);
            position: relative;
            overflow: hidden;
        }
        
        .profile-avatar i {
            font-size: 4rem;
            color: white;
        }
        
        .avatar-edit {
            position: absolute;
            bottom: 10px;
            right: 10px;
            background: var(--primary);
            width: 40px;
            height: 40px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        
        .avatar-edit:hover {
            transform: scale(1.1);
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
        
        .btn-save {
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            border: none;
            border-radius: 15px;
            padding: 15px 40px;
            font-size: 1.1rem;
            font-weight: 600;
            color: white;
            transition: all 0.3s ease;
        }
        
        .btn-save:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(102, 126, 234, 0.4);
        }
        
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1.5rem;
            margin-top: 2rem;
        }
        
        .stat-item {
            background: rgba(255, 255, 255, 0.05);
            border-radius: 15px;
            padding: 1.5rem;
            text-align: center;
            transition: all 0.3s ease;
        }
        
        .stat-item:hover {
            background: rgba(255, 255, 255, 0.08);
            transform: translateY(-3px);
        }
        
        .stat-number {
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
        
        .alert {
            border-radius: 15px;
            border: none;
            padding: 1rem 1.5rem;
        }
        
        .admin-badge {
            background: linear-gradient(135deg, #ff6b6b, #ee5a24);
            color: white;
            padding: 0.3rem 1rem;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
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
                <a class="nav-link" href="/member">Dashboard</a>
                <a class="nav-link" href="/member-search">Search Books</a>
                <a class="nav-link" href="/myloans">My Loans</a>
                <a class="nav-link active" href="/profile">Profile</a>
                <a class="nav-link" href="/logout">Logout</a>
            </div>
        </div>
    </nav>

    <!-- Profile Content -->
    <div class="main-content">
        <div class="profile-container">
            <!-- Profile Header -->
            <div class="profile-header animate__animated animate__fadeInDown">
                <h1 class="profile-title">
                    <%= isAdmin ? "Admin Profile" : "My Profile" %>
                </h1>
                <p class="text-muted">
                    <%= isAdmin ? "Manage your administrator account" : "Manage your account information and preferences" %>
                </p>
            </div>

            <div class="row g-5">
                <!-- Profile Information -->
                <div class="col-lg-8">
                    <div class="profile-card animate__animated animate__fadeInLeft">
                        <div class="profile-content">
                            <h3 class="mb-4">Personal Information</h3>
                            
                            <form>
                                <div class="row g-4">
                                    <div class="col-md-6">
                                        <label class="form-label">First Name</label>
                                        <input type="text" class="form-control" value="<%= ((Member) request.getAttribute("member")).getFirstName() %>">
                                    </div>
                                    <div class="col-md-6">
                                        <label class="form-label">Last Name</label>
                                        <input type="text" class="form-control" value="<%= ((Member) request.getAttribute("member")).getLastName() %>">
                                    </div>
                                    
                                    <div class="col-12">
                                        <label class="form-label">Email Address</label>
                                        <input type="email" class="form-control" value="<%= ((Member) request.getAttribute("member")).getEmail() %>">
                                    </div>
                                    
                                    <div class="col-md-6">
                                        <label class="form-label">Phone Number</label>
                                        <input type="tel" class="form-control" value="<%= ((Member) request.getAttribute("member")).getPhone() != null ? ((Member) request.getAttribute("member")).getPhone() : "" %>">
                                    </div>
                                    
                                    <div class="col-md-6">
                                        <label class="form-label">Role</label>
                                        <input type="text" class="form-control" value="<%= isAdmin ? "Administrator" : "Library Member" %>" disabled>
                                    </div>
                                    
                                    <div class="col-md-6">
                                        <label class="form-label">Member Since</label>
                                        <input type="text" class="form-control" value="<%= ((Member) request.getAttribute("member")).getRegistrationDate() %>" disabled>
                                    </div>
                                    
                                    <div class="col-12">
                                        <label class="form-label">Address</label>
                                        <textarea class="form-control" rows="3"><%= ((Member) request.getAttribute("member")).getAddress() != null ? ((Member) request.getAttribute("member")).getAddress() : "" %></textarea>
                                    </div>
                                    
                                    <div class="col-12">
                                        <hr class="my-4">
                                        <h5 class="mb-3">Change Password</h5>
                                        <div class="row g-3">
                                            <div class="col-md-4">
                                                <label class="form-label">Current Password</label>
                                                <input type="password" class="form-control" placeholder="Enter current password">
                                            </div>
                                            <div class="col-md-4">
                                                <label class="form-label">New Password</label>
                                                <input type="password" class="form-control" placeholder="Enter new password">
                                            </div>
                                            <div class="col-md-4">
                                                <label class="form-label">Confirm Password</label>
                                                <input type="password" class="form-control" placeholder="Confirm new password">
                                            </div>
                                        </div>
                                    </div>
                                    
                                    <div class="col-12">
                                        <div class="d-flex gap-3 pt-3">
                                            <button type="submit" class="btn btn-save">
                                                <i class="fas fa-save me-2"></i>Save Changes
                                            </button>
                                            <button type="reset" class="btn btn-outline-light">
                                                <i class="fas fa-redo me-2"></i>Reset
                                            </button>
                                        </div>
                                    </div>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
                
                <!-- Profile Sidebar -->
                <div class="col-lg-4">
                    <!-- Avatar Section -->
                    <div class="profile-card animate__animated animate__fadeInRight">
                        <div class="profile-content text-center">
                            <div class="profile-avatar">
                                <i class="fas fa-user"></i>
                                <div class="avatar-edit">
                                    <i class="fas fa-camera"></i>
                                </div>
                            </div>
                            <h4><%= ((Member) request.getAttribute("member")).getFullName() %></h4>
                            <p class="text-muted">
                                <%= isAdmin ? "Library Administrator" : "Library Member" %>
                                <% if (isAdmin) { %>
                                    <span class="admin-badge d-inline-block mt-1">ADMIN</span>
                                <% } %>
                            </p>
                            <div class="d-grid gap-2">
                                <button class="btn btn-outline-primary">
                                    <i class="fas fa-camera me-2"></i>Change Avatar
                                </button>
                                <button class="btn btn-outline-secondary">
                                    <i class="fas fa-download me-2"></i>Export Data
                                </button>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Reading Statistics -->
                    <div class="profile-card mt-4 animate__animated animate__fadeInRight animate__delay-1s">
                        <div class="profile-content">
                            <h5 class="mb-4">
                                <%= isAdmin ? "System Statistics" : "Reading Statistics" %>
                            </h5>
                            <div class="stats-grid">
                                <% if (isAdmin) { %>
                                    <div class="stat-item">
                                        <div class="stat-number">1,247</div>
                                        <small>Total Books</small>
                                    </div>
                                    <div class="stat-item">
                                        <div class="stat-number">89</div>
                                        <small>Active Loans</small>
                                    </div>
                                    <div class="stat-item">
                                        <div class="stat-number">92%</div>
                                        <small>Return Rate</small>
                                    </div>
                                    <div class="stat-item">
                                        <div class="stat-number">324</div>
                                        <small>Active Members</small>
                                    </div>
                                <% } else { %>
                                    <div class="stat-item">
                                        <div class="stat-number">12</div>
                                        <small>Books Read</small>
                                    </div>
                                    <div class="stat-item">
                                        <div class="stat-number">3</div>
                                        <small>Currently Reading</small>
                                    </div>
                                    <div class="stat-item">
                                        <div class="stat-number">85%</div>
                                        <small>Return Rate</small>
                                    </div>
                                    <div class="stat-item">
                                        <div class="stat-number">28</div>
                                        <small>Wishlist</small>
                                    </div>
                                <% } %>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Preferences -->
                    <div class="profile-card mt-4 animate__animated animate__fadeInRight animate__delay-2s">
                        <div class="profile-content">
                            <h5 class="mb-4">Preferences</h5>
                            <div class="form-check form-switch mb-3">
                                <input class="form-check-input" type="checkbox" id="emailNotifications" checked>
                                <label class="form-check-label" for="emailNotifications">
                                    <%= isAdmin ? "System Notifications" : "Email Notifications" %>
                                </label>
                            </div>
                            <div class="form-check form-switch mb-3">
                                <input class="form-check-input" type="checkbox" id="readingReminders" <%= isAdmin ? "" : "checked" %>>
                                <label class="form-check-label" for="readingReminders">
                                    <%= isAdmin ? "Overdue Alerts" : "Reading Reminders" %>
                                </label>
                            </div>
                            <div class="form-check form-switch mb-3">
                                <input class="form-check-input" type="checkbox" id="newBookAlerts" <%= isAdmin ? "checked" : "" %>>
                                <label class="form-check-label" for="newBookAlerts">
                                    <%= isAdmin ? "New Member Alerts" : "New Book Alerts" %>
                                </label>
                            </div>
                            <div class="form-check form-switch">
                                <input class="form-check-input" type="checkbox" id="newsletter" checked>
                                <label class="form-check-label" for="newsletter">
                                    <%= isAdmin ? "Monthly Reports" : "Monthly Newsletter" %>
                                </label>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>