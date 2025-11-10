<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.lms.model.Member" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Members - OpenShelf Admin</title>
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
        
        .member-avatar {
            width: 45px;
            height: 45px;
            border-radius: 50%;
            background: linear-gradient(135deg, var(--primary), var(--accent));
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: 600;
            font-size: 0.9rem;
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
        
        .status-inactive {
            background: rgba(108, 117, 125, 0.2);
            color: #6c757d;
        }
        
        .role-badge {
            background: rgba(102, 126, 234, 0.2);
            color: var(--primary);
            padding: 0.3rem 0.7rem;
            border-radius: 15px;
            font-size: 0.75rem;
            font-weight: 600;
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
                        <h1 class="page-title">Library Members</h1>
                        <p class="text-muted">Manage and view all library members</p>
                    </div>
                    <div class="col-md-6 text-end">
                        <div class="btn-group">
                            <button class="btn btn-outline-primary">
                                <i class="fas fa-download me-2"></i>Export
                            </button>
                            <button class="btn btn-outline-primary">
                                <i class="fas fa-print me-2"></i>Print
                            </button>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Statistics -->
            <div class="row mb-5">
                <div class="col-md-3">
                    <div class="stats-card animate__animated animate__fadeInUp">
                        <div class="stats-number">
                            <% 
                                List<Member> members = (List<Member>) request.getAttribute("members");
                                out.print(members != null ? members.size() : "0");
                            %>
                        </div>
                        <p class="mb-0">Total Members</p>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card animate__animated animate__fadeInUp animate__delay-1s">
                        <div class="stats-number">
                            <% 
                                long activeMembers = members != null ? 
                                    members.stream().filter(Member::isActive).count() : 0;
                                out.print(activeMembers);
                            %>
                        </div>
                        <p class="mb-0">Active Members</p>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card animate__animated animate__fadeInUp animate__delay-2s">
                        <div class="stats-number">324</div>
                        <p class="mb-0">Active Loans</p>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card animate__animated animate__fadeInUp animate__delay-3s">
                        <div class="stats-number">28</div>
                        <p class="mb-0">New This Month</p>
                    </div>
                </div>
            </div>

            <!-- Search and Filters -->
            <div class="row mb-4">
                <div class="col-md-8">
                    <div class="input-group">
                        <input type="text" class="form-control search-box" placeholder="Search members by name or email...">
                        <button class="btn btn-primary">
                            <i class="fas fa-search"></i>
                        </button>
                    </div>
                </div>
                <div class="col-md-4">
                    <select class="form-control search-box">
                        <option value="">All Status</option>
                        <option value="active">Active</option>
                        <option value="inactive">Inactive</option>
                    </select>
                </div>
            </div>

            <!-- Members Table -->
            <div class="table-glass animate__animated animate__fadeInUp">
                <div class="table-responsive">
                    <table class="table table-hover mb-0">
                        <thead>
                            <tr>
                                <th>Member</th>
                                <th>Contact</th>
                                <th>Registration</th>
                                <th>Role</th>
                                <th>Status</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                if (members != null && !members.isEmpty()) {
                                    for (Member member : members) {
                                        String initials = member.getFirstName().substring(0, 1) + member.getLastName().substring(0, 1);
                            %>
                            <tr>
                                <td>
                                    <div class="d-flex align-items-center">
                                        <div class="member-avatar me-3">
                                            <%= initials %>
                                        </div>
                                        <div>
                                            <div class="fw-bold"><%= member.getFullName() %></div>
                                            <small class="text-muted">ID: <%= member.getId() %></small>
                                        </div>
                                    </div>
                                </td>
                                <td>
                                    <div><%= member.getEmail() %></div>
                                    <small class="text-muted"><%= member.getPhone() != null ? member.getPhone() : "No phone" %></small>
                                </td>
                                <td>
                                    <div><%= member.getRegistrationDate() %></div>
                                    <small class="text-muted">Member since</small>
                                </td>
                                <td>
                                    <span class="role-badge"><%= member.getRole() %></span>
                                </td>
                                <td>
                                    <span class="status-badge <%= member.isActive() ? "status-active" : "status-inactive" %>">
                                        <%= member.isActive() ? "Active" : "Inactive" %>
                                    </span>
                                </td>
                                <td>
                                    <div class="d-flex gap-2">
                                        <a href="/editmember?id=<%= member.getId() %>" class="btn-action">
                                            <i class="fas fa-edit"></i>Edit
                                        </a>
                                        <a href="/deletemember?id=<%= member.getId() %>" class="btn-action text-danger" 
                                           onclick="return confirm('Delete <%= member.getFullName() %>?')">
                                            <i class="fas fa-trash"></i>Delete
                                        </a>
                                        <a href="/togglememberstatus?id=<%= member.getId() %>" class="btn-action text-warning">
                                            <i class="fas fa-ban"></i><%= member.isActive() ? "Deactivate" : "Activate" %>
                                        </a>
                                    </div>
                                </td>
                            </tr>
                            <%
                                    }
                                } else {
                            %>
                            <tr>
                                <td colspan="6" class="text-center py-5">
                                    <i class="fas fa-users fa-3x text-muted mb-3"></i>
                                    <h5>No Members Found</h5>
                                    <p class="text-muted">There are no members registered yet.</p>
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