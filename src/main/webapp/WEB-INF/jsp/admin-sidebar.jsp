<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<style>
    .sidebar-sticky {
        position: relative;
        height: 100%;
        padding: 2rem 0;
    }
    
    .nav {
        gap: 0.5rem;
    }
    
    .nav-item {
        position: relative;
        margin: 0.3rem 0;
    }
    
    .nav-link {
        color: rgba(255, 255, 255, 0.8) !important;
        padding: 1.2rem 1.5rem !important;
        margin: 0.2rem 1rem;
        border-radius: 15px;
        transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
        position: relative;
        overflow: hidden;
        border: 1px solid transparent;
        font-weight: 500;
        display: flex;
        align-items: center;
        gap: 1rem;
    }
    
    .nav-link::before {
        content: '';
        position: absolute;
        left: -100%;
        top: 0;
        width: 100%;
        height: 100%;
        background: linear-gradient(135deg, #667eea, #764ba2, #f093fb);
        transition: all 0.6s ease;
        z-index: -1;
        opacity: 0;
    }
    
    .nav-link::after {
        content: '';
        position: absolute;
        right: -10px;
        top: 50%;
        transform: translateY(-50%);
        width: 6px;
        height: 0;
        background: linear-gradient(135deg, #667eea, #f093fb);
        border-radius: 10px;
        transition: all 0.4s ease;
        opacity: 0;
    }
    
    .nav-link:hover::before,
    .nav-link.active::before {
        left: 0;
        opacity: 1;
    }
    
    .nav-link:hover::after,
    .nav-link.active::after {
        height: 40px;
        opacity: 1;
    }
    
    .nav-link:hover,
    .nav-link.active {
        color: white !important;
        transform: translateX(12px) scale(1.02);
        border-color: rgba(102, 126, 234, 0.3);
        box-shadow: 0 8px 25px rgba(102, 126, 234, 0.2);
    }
    
    .nav-link i {
        font-size: 1.3rem;
        width: 25px;
        text-align: center;
        transition: all 0.3s ease;
        background: linear-gradient(135deg, #667eea, #f093fb);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
    }
    
    .nav-link:hover i,
    .nav-link.active i {
        transform: scale(1.2) rotate(5deg);
        -webkit-text-fill-color: white;
    }
    
    .nav-text {
        flex: 1;
        transition: all 0.3s ease;
    }
    
    .nav-link:hover .nav-text,
    .nav-link.active .nav-text {
        font-weight: 600;
        letter-spacing: 0.5px;
    }
    
    .nav-badge {
        background: linear-gradient(135deg, #ff6b6b, #ffa726);
        color: white;
        padding: 0.3rem 0.6rem;
        border-radius: 20px;
        font-size: 0.75rem;
        font-weight: 600;
        animation: pulse 2s infinite;
    }
    
    @keyframes pulse {
        0% { transform: scale(1); }
        50% { transform: scale(1.05); }
        100% { transform: scale(1); }
    }
    
    .sidebar-header {
        text-align: center;
        margin-bottom: 3rem;
        padding: 0 1.5rem;
    }
    
    .admin-avatar {
        width: 80px;
        height: 80px;
        border-radius: 50%;
        background: linear-gradient(135deg, #667eea, #f093fb);
        margin: 0 auto 1rem;
        display: flex;
        align-items: center;
        justify-content: center;
        border: 3px solid rgba(255, 255, 255, 0.2);
        box-shadow: 0 10px 30px rgba(102, 126, 234, 0.3);
        animation: floatAvatar 6s ease-in-out infinite;
    }
    
    @keyframes floatAvatar {
        0%, 100% { transform: translateY(0px) rotate(0deg); }
        50% { transform: translateY(-10px) rotate(5deg); }
    }
    
    .admin-avatar i {
        font-size: 2rem;
        color: white;
    }
    
    .admin-info h5 {
        background: linear-gradient(135deg, #667eea, #f093fb);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        font-weight: 700;
        margin-bottom: 0.3rem;
    }
    
    .admin-info p {
        color: rgba(255, 255, 255, 0.6);
        font-size: 0.9rem;
        margin: 0;
    }
    
    .nav-divider {
        height: 1px;
        background: linear-gradient(90deg, transparent, rgba(255,255,255,0.3), transparent);
        margin: 1.5rem 2rem;
        position: relative;
    }
    
    .nav-divider::before {
        content: '';
        position: absolute;
        top: -2px;
        left: 50%;
        transform: translateX(-50%);
        width: 20px;
        height: 5px;
        background: linear-gradient(135deg, #667eea, #f093fb);
        border-radius: 5px;
    }
    
    .sidebar-footer {
        position: absolute;
        bottom: 2rem;
        left: 0;
        right: 0;
        text-align: center;
        padding: 0 1.5rem;
    }
    
    .logout-btn {
        background: linear-gradient(135deg, #ff6b6b, #ee5a52);
        border: none;
        border-radius: 15px;
        padding: 1rem 1.5rem;
        color: white;
        font-weight: 600;
        width: 100%;
        transition: all 0.3s ease;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 0.8rem;
        box-shadow: 0 5px 20px rgba(255, 107, 107, 0.3);
    }
    
    .logout-btn:hover {
        transform: translateY(-3px);
        box-shadow: 0 10px 30px rgba(255, 107, 107, 0.4);
    }
    
    /* Animation delays for menu items */
    .nav-item:nth-child(1) .nav-link { animation-delay: 0.1s; }
    .nav-item:nth-child(2) .nav-link { animation-delay: 0.2s; }
    .nav-item:nth-child(3) .nav-link { animation-delay: 0.3s; }
    .nav-item:nth-child(4) .nav-link { animation-delay: 0.4s; }
    .nav-item:nth-child(5) .nav-link { animation-delay: 0.5s; }
    .nav-item:nth-child(6) .nav-link { animation-delay: 0.6s; }
    .nav-item:nth-child(7) .nav-link { animation-delay: 0.7s; }
    .nav-item:nth-child(8) .nav-link { animation-delay: 0.8s; }
</style>

<div class="sidebar-sticky">
    <!-- Admin Profile Header -->
    <div class="sidebar-header animate__animated animate__fadeInDown">
        <div class="admin-avatar">
            <i class="fas fa-user-shield"></i>
        </div>
        <div class="admin-info">
            <h5><%= session.getAttribute("userName") != null ? session.getAttribute("userName") : "Administrator" %></h5>
            <p>Library Administrator</p>
        </div>
    </div>

    <!-- Navigation Menu -->
    <ul class="nav flex-column">
        <li class="nav-item">
            <a class="nav-link active animate__animated animate__fadeInLeft" href="/admin">
                <i class="fas fa-tachometer-alt"></i>
                <span class="nav-text">Dashboard</span>
            </a>
        </li>
        
        <li class="nav-item">
            <a class="nav-link animate__animated animate__fadeInLeft" href="/addbook">
                <i class="fas fa-plus-circle"></i>
                <span class="nav-text">Add Book</span>
                <span class="nav-badge">New</span>
            </a>
        </li>
        
        <li class="nav-item">
            <a class="nav-link animate__animated animate__fadeInLeft" href="/viewbooks">
                <i class="fas fa-book"></i>
                <span class="nav-text">View Books</span>
                <span class="nav-badge">1.2K</span>
            </a>
        </li>
        
        <li class="nav-item">
            <a class="nav-link animate__animated animate__fadeInLeft" href="/viewmembers">
                <i class="fas fa-users"></i>
                <span class="nav-text">View Members</span>
                <span class="nav-badge">856</span>
            </a>
        </li>
        
        <li class="nav-item">
            <a class="nav-link animate__animated animate__fadeInLeft" href="/viewloans">
                <i class="fas fa-exchange-alt"></i>
                <span class="nav-text">View Loans</span>
                <span class="nav-badge">324</span>
            </a>
        </li>
        
        <li class="nav-item">
            <a class="nav-link animate__animated animate__fadeInLeft" href="/viewrequests">
                <i class="fas fa-clipboard-list"></i>
                <span class="nav-text">Book Requests</span>
                <span class="nav-badge">28</span>
            </a>
        </li>
        
        <!-- Divider -->
        <div class="nav-divider"></div>
        
        <li class="nav-item">
            <a class="nav-link animate__animated animate__fadeInLeft" href="/profile">
                <i class="fas fa-user-cog"></i>
                <span class="nav-text">Profile Settings</span>
            </a>
        </li>
    </ul>

    <!-- Footer Logout -->
    <div class="sidebar-footer animate__animated animate__fadeInUp">
        <a href="/logout" class="logout-btn">
            <i class="fas fa-sign-out-alt"></i>
            Logout System
        </a>
    </div>
</div>