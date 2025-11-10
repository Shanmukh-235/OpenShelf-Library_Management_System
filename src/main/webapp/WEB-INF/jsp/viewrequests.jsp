<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.lms.model.BookRequest" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Book Requests - OpenShelf Admin</title>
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
        
        .request-card {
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
        
        .request-card::before {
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
        
        .request-content {
            position: relative;
            z-index: 2;
        }
        
        .request-card:hover {
            transform: translateY(-5px);
            border-color: rgba(102, 126, 234, 0.3);
            box-shadow: 0 15px 30px rgba(0,0,0,0.3);
        }
        
        .status-badge {
            padding: 0.5rem 1rem;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
            display: inline-block;
        }
        
        .status-pending {
            background: rgba(255, 193, 7, 0.2);
            color: #ffc107;
            animation: pulse 2s infinite;
        }
        
        .status-approved {
            background: rgba(40, 167, 69, 0.2);
            color: #28a745;
        }
        
        .status-rejected {
            background: rgba(220, 53, 69, 0.2);
            color: #dc3545;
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
        
        .btn-approve:hover {
            background: #28a745;
        }
        
        .btn-reject:hover {
            background: #dc3545;
        }
        
        .member-avatar {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            background: linear-gradient(135deg, var(--primary), var(--accent));
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: 600;
            font-size: 1rem;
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
                        <h1 class="page-title">Book Requests</h1>
                        <p class="text-muted">Review and manage book acquisition requests</p>
                    </div>
                    <div class="col-md-6 text-end">
                        <div class="btn-group">
                            <button class="btn btn-outline-primary">
                                <i class="fas fa-filter me-2"></i>Filter
                            </button>
                            <button class="btn btn-outline-primary">
                                <i class="fas fa-download me-2"></i>Export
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
                                List<BookRequest> requests = (List<BookRequest>) request.getAttribute("requests");
                                out.print(requests != null ? requests.size() : "0");
                            %>
                        </div>
                        <p class="mb-0">Total Requests</p>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card animate__animated animate__fadeInUp animate__delay-1s">
                        <div class="stats-number">
                            <% 
                                long pendingRequests = requests != null ? 
                                    requests.stream().filter(r -> "PENDING".equals(r.getStatus())).count() : 0;
                                out.print(pendingRequests);
                            %>
                        </div>
                        <p class="mb-0">Pending Review</p>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card animate__animated animate__fadeInUp animate__delay-2s">
                        <div class="stats-number">
                            <% 
                                long approvedRequests = requests != null ? 
                                    requests.stream().filter(r -> "APPROVED".equals(r.getStatus())).count() : 0;
                                out.print(approvedRequests);
                            %>
                        </div>
                        <p class="mb-0">Approved</p>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card animate__animated animate__fadeInUp animate__delay-3s">
                        <div class="stats-number">
                            <% 
                                long rejectedRequests = requests != null ? 
                                    requests.stream().filter(r -> "REJECTED".equals(r.getStatus())).count() : 0;
                                out.print(rejectedRequests);
                            %>
                        </div>
                        <p class="mb-0">Rejected</p>
                    </div>
                </div>
            </div>

            <!-- Requests List -->
            <div class="requests-container">
                <%
                    if (requests != null && !requests.isEmpty()) {
                        int animationDelay = 0;
                        for (BookRequest requestItem : requests) {
                            String memberInitials = requestItem.getMember().getFirstName().substring(0, 1) + 
                                                  requestItem.getMember().getLastName().substring(0, 1);
                            String statusClass = "";
                            if ("PENDING".equals(requestItem.getStatus())) statusClass = "status-pending";
                            else if ("APPROVED".equals(requestItem.getStatus())) statusClass = "status-approved";
                            else if ("REJECTED".equals(requestItem.getStatus())) statusClass = "status-rejected";
                %>
                <div class="request-card animate__animated animate__fadeInUp" style="animation-delay: <%= animationDelay %>ms;">
                    <div class="request-content">
                        <div class="row align-items-start">
                            <div class="col-md-8">
                                <div class="d-flex align-items-start mb-3">
                                    <div class="member-avatar me-3">
                                        <%= memberInitials %>
                                    </div>
                                    <div>
                                        <h5 class="mb-1"><%= requestItem.getTitle() %></h5>
                                        <p class="text-muted mb-1">by <%= requestItem.getAuthor() %></p>
                                        <p class="mb-2">
                                            <small class="text-muted">
                                                Requested by <strong><%= requestItem.getMember().getFullName() %></strong> 
                                                on <%= requestItem.getRequestDate() %>
                                            </small>
                                        </p>
                                        <span class="status-badge <%= statusClass %>">
                                            <i class="fas fa-clock me-1"></i><%= requestItem.getStatus() %>
                                        </span>
                                    </div>
                                </div>
                                
                                <div class="row mb-3">
                                    <div class="col-md-4">
                                        <small class="text-muted">ISBN:</small>
                                        <div><%= requestItem.getIsbn() != null ? requestItem.getIsbn() : "Not provided" %></div>
                                    </div>
                                    <div class="col-md-4">
                                        <small class="text-muted">Genre:</small>
                                        <div><%= requestItem.getGenre() != null ? requestItem.getGenre() : "Not specified" %></div>
                                    </div>
                                    <div class="col-md-4">
                                        <small class="text-muted">Year:</small>
                                        <div><%= requestItem.getPublicationYear() != null ? requestItem.getPublicationYear() : "Not specified" %></div>
                                    </div>
                                </div>
                                
                                <% if (requestItem.getDescription() != null && !requestItem.getDescription().isEmpty()) { %>
                                <div class="mb-3">
                                    <small class="text-muted">Description:</small>
                                    <p class="mb-0"><%= requestItem.getDescription() %></p>
                                </div>
                                <% } %>
                                
                                <% if (requestItem.getAdminComments() != null && !requestItem.getAdminComments().isEmpty()) { %>
                                <div class="alert alert-info">
                                    <small class="text-muted">Admin Comments:</small>
                                    <p class="mb-0"><%= requestItem.getAdminComments() %></p>
                                </div>
                                <% } %>
                            </div>
                            
                            <div class="col-md-4">
                                <div class="d-flex flex-column gap-2">
                                    <% if ("PENDING".equals(requestItem.getStatus())) { %>
                                    <a href="/approverequest?requestId=<%= requestItem.getId() %>&comments=Approved for acquisition" 
                                       class="btn-action btn-approve">
                                        <i class="fas fa-check me-1"></i>Approve Request
                                    </a>
                                    <a href="/rejectrequest?requestId=<%= requestItem.getId() %>&comments=Not suitable for our collection" 
                                       class="btn-action btn-reject">
                                        <i class="fas fa-times me-1"></i>Reject Request
                                    </a>
                                    <% } %>
                                    <button class="btn-action" data-bs-toggle="modal" data-bs-target="#commentModal<%= requestItem.getId() %>">
                                        <i class="fas fa-comment me-1"></i>Add Comments
                                    </button>
                                    <a href="#" class="btn-action">
                                        <i class="fas fa-eye me-1"></i>View Details
                                    </a>
                                </div>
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
                        <i class="fas fa-clipboard-list"></i>
                    </div>
                    <h4>No Book Requests</h4>
                    <p class="text-muted mb-4">There are no book requests to review at this time.</p>
                    <div class="alert alert-info">
                        <i class="fas fa-info-circle me-2"></i>
                        Members can request new books to be added to the library collection.
                    </div>
                </div>
                <%
                    }
                %>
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

    <!-- Comment Modals -->
    <%
        if (requests != null) {
            for (BookRequest requestItem : requests) {
    %>
    <div class="modal fade" id="commentModal<%= requestItem.getId() %>" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content" style="background: rgba(26, 26, 46, 0.95); backdrop-filter: blur(20px);">
                <div class="modal-header border-0">
                    <h5 class="modal-title">Add Comments</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <form>
                        <div class="mb-3">
                            <label class="form-label">Comments for <%= requestItem.getTitle() %></label>
                            <textarea class="form-control" rows="4" placeholder="Enter your comments..."></textarea>
                        </div>
                    </form>
                </div>
                <div class="modal-footer border-0">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="button" class="btn btn-primary">Save Comments</button>
                </div>
            </div>
        </div>
    </div>
    <%
            }
        }
    %>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>