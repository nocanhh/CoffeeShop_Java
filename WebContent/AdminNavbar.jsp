<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!-- Font Awesome -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css"/>

<style>
    /* ADMIN NAVBAR */
    .admin-navbar {
        position: sticky;
        top: 0;
        z-index: 1000;
        background: rgba(15, 13, 11, 0.95);
        backdrop-filter: blur(6px);
        box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
    }

    .admin-nav-container {
        max-width: 1400px;
        margin: auto;
        padding: 15px 30px;
        display: flex;
        align-items: center;
        justify-content: space-between;
    }

    /* LOGO */
    .admin-logo {
        display: flex;
        align-items: center;
        text-decoration: none;
        color: #fff;
        font-size: 24px;
        font-weight: 700;
        gap: 12px;
    }

    .admin-logo i {
        font-size: 28px;
    }

    .admin-logo span {
        letter-spacing: 1px;
    }

    /* MENU */
    .admin-nav-menu {
        display: flex;
        gap: 5px;
        align-items: center;
    }

    .admin-nav-item {
        position: relative;
        padding: 12px 20px;
        text-decoration: none;
        color: #fff;
        font-size: 15px;
        font-weight: 600;
        border-radius: 8px;
        transition: all 0.3s ease;
        display: flex;
        align-items: center;
        gap: 8px;
    }

    .admin-nav-item i {
        font-size: 18px;
    }

    .admin-nav-item:hover {
        color: #c7a17a;
        background: rgba(199, 161, 122, 0.1);
        transform: translateY(-2px);
    }

    .admin-nav-item.active {
        color: #c7a17a;
        background: rgba(199, 161, 122, 0.15);
        box-shadow: 0 2px 10px rgba(199, 161, 122, 0.2);
    }

    /* USER SECTION */
    .admin-user-section {
        display: flex;
        align-items: center;
        gap: 20px;
    }

    .admin-user-info {
        display: flex;
        flex-direction: column;
        align-items: flex-end;
        color: white;
    }

    .admin-user-name {
        font-size: 15px;
        font-weight: 600;
        display: flex;
        align-items: center;
        gap: 8px;
    }

    .admin-user-role {
        font-size: 12px;
        opacity: 0.9;
        background: rgba(199, 161, 122, 0.2);
        color: #c7a17a;
        padding: 2px 10px;
        border-radius: 10px;
        margin-top: 3px;
    }

    .admin-logout-btn {
        background: rgba(199, 161, 122, 0.15);
        color: white;
        padding: 10px 20px;
        border: 2px solid #c7a17a;
        border-radius: 25px;
        cursor: pointer;
        font-size: 14px;
        font-weight: 600;
        transition: all 0.3s ease;
        text-decoration: none;
        display: flex;
        align-items: center;
        gap: 8px;
    }

    .admin-logout-btn:hover {
        background: #c7a17a;
        color: #0f0d0b;
        transform: translateY(-2px);
        box-shadow: 0 5px 15px rgba(199, 161, 122, 0.4);
    }

    /* Mobile Menu Toggle */
    .admin-menu-toggle {
        display: none;
        background: none;
        border: none;
        color: white;
        font-size: 24px;
        cursor: pointer;
        padding: 5px;
    }

    /* RESPONSIVE */
    @media (max-width: 968px) {
        .admin-nav-container {
            flex-wrap: wrap;
            padding: 15px 20px;
        }

        .admin-menu-toggle {
            display: block;
            order: 3;
        }

        .admin-nav-menu {
            display: none;
            width: 100%;
            flex-direction: column;
            gap: 10px;
            margin-top: 15px;
            order: 4;
        }

        .admin-nav-menu.active {
            display: flex;
        }

        .admin-nav-item {
            width: 100%;
            justify-content: center;
        }

        .admin-user-section {
            order: 2;
            gap: 10px;
        }

        .admin-user-info {
            display: none;
        }

        .admin-logo {
            order: 1;
        }
    }

    @media (max-width: 576px) {
        .admin-logo span {
            display: none;
        }

        .admin-nav-container {
            padding: 12px 15px;
        }

        .admin-logout-btn {
            padding: 8px 15px;
            font-size: 13px;
        }
    }
</style>

<nav class="admin-navbar">
    <div class="admin-nav-container">
        <!-- Logo -->
        <a class="admin-logo">
            <i class="fas fa-coffee"></i>
            <span>Anh Coffee - Admin</span>
        </a>
        <!-- Mobile Menu Toggle -->
        <button class="admin-menu-toggle" id="adminMenuToggle">
            <i class="fas fa-bars"></i>
        </button>
        <!-- Navigation Menu -->
        <div class="admin-nav-menu" id="adminNavMenu">
            <a href="ThongKeController" class="admin-nav-item" id="nav-dashboard">
                <i class="fas fa-chart-line"></i>
                <span>Dashboard</span>
            </a>
            <a href="AdminQuanLyTaiKhoanController" class="admin-nav-item" id="nav-account">
                <i class="fas fa-users-cog"></i>
                <span>Tài khoản</span>
            </a>
            <a href="AdminQuanLyMenuController" class="admin-nav-item" id="nav-menu">
                <i class="fas fa-utensils"></i>
                <span>Menu</span>
            </a>
            <a href="AdminQuanLyKhoController" class="admin-nav-item" id="nav-inventory">
                <i class="fas fa-warehouse"></i>
                <span>Kho nguyên liệu</span>
            </a>
        </div>
        <!-- User Section -->
        <div class="admin-user-section">
            <div class="admin-user-info">
                <div class="admin-user-name">
                    <i class="fas fa-user-circle"></i>
                    ${sessionScope.nguoiDung != null ? sessionScope.nguoiDung.tenDangNhap : 'Admin'}
                </div>
                <div class="admin-user-role">
                    <i class="fas fa-id-badge"></i> Quản trị viên
                </div>
            </div>
            <a href="DangXuatController" class="admin-logout-btn">
                <i class="fas fa-sign-out-alt"></i>
                <span>Đăng xuất</span>
            </a>
        </div>
    </div>
</nav>
<script>
    // Mobile menu toggle
    const adminMenuToggle = document.getElementById('adminMenuToggle');
    const adminNavMenu = document.getElementById('adminNavMenu');
    if (adminMenuToggle) {
        adminMenuToggle.addEventListener('click', function() {
            adminNavMenu.classList.toggle('active');
            const icon = this.querySelector('i');
            icon.classList.toggle('fa-bars');
            icon.classList.toggle('fa-times');
        });
    }
    // Set active nav item based on current page
    const adminCurrentPage = window.location.pathname.split('/').pop();
    const adminNavItems = document.querySelectorAll('.admin-nav-item');
    adminNavItems.forEach(item => {
        const href = item.getAttribute('href');
        if (adminCurrentPage === href ||
            (adminCurrentPage.includes('ThongKe') && item.id === 'nav-dashboard') ||
            (adminCurrentPage.includes('TaiKhoan') && item.id === 'nav-account') ||
            (adminCurrentPage.includes('Menu') && item.id === 'nav-menu') ||
            (adminCurrentPage.includes('KhoNguyenLieu') && item.id === 'nav-inventory')) {
            item.classList.add('active');
        }
    });
    // Close mobile menu when clicking outside
    document.addEventListener('click', function(event) {
        const isClickInside = document.querySelector('.admin-navbar').contains(event.target);
        if (!isClickInside && adminNavMenu.classList.contains('active')) {
            adminNavMenu.classList.remove('active');
            const icon = adminMenuToggle.querySelector('i');
            icon.classList.add('fa-bars');
            icon.classList.remove('fa-times');
        }
    });
</script>
