<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!-- Font Awesome -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css"/>

<style>
    /* STAFF NAVBAR */
    .staff-navbar {
        position: sticky;
        top: 0;
        z-index: 1000;
        background: rgba(15, 13, 11, 0.95);
        backdrop-filter: blur(6px);
        box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
    }

    .staff-nav-container {
        max-width: 1400px;
        margin: auto;
        padding: 15px 30px;
        display: flex;
        align-items: center;
        justify-content: space-between;
    }

    /* LOGO */
    .staff-logo {
        display: flex;
        align-items: center;
        text-decoration: none;
        color: #fff;
        font-size: 24px;
        font-weight: 700;
        gap: 12px;
    }

    .staff-logo i {
        font-size: 28px;
    }

    .staff-logo span {
        letter-spacing: 1px;
    }

    /* MENU */
    .staff-nav-menu {
        display: flex;
        gap: 5px;
        align-items: center;
    }

    .staff-nav-item {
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

    .staff-nav-item i {
        font-size: 18px;
    }

    .staff-nav-item:hover {
        color: #c7a17a;
        background: rgba(199, 161, 122, 0.1);
        transform: translateY(-2px);
    }

    .staff-nav-item.active {
        color: #c7a17a;
        background: rgba(199, 161, 122, 0.15);
        box-shadow: 0 2px 10px rgba(199, 161, 122, 0.2);
    }

    /* USER SECTION */
    .staff-user-section {
        display: flex;
        align-items: center;
        gap: 20px;
    }

    .staff-user-info {
        display: flex;
        flex-direction: column;
        align-items: flex-end;
        color: white;
    }

    .staff-user-name {
        font-size: 15px;
        font-weight: 600;
        display: flex;
        align-items: center;
        gap: 8px;
    }

    .staff-user-role {
        font-size: 12px;
        opacity: 0.9;
        background: rgba(199, 161, 122, 0.2);
        color: #c7a17a;
        padding: 2px 10px;
        border-radius: 10px;
        margin-top: 3px;
    }

    .staff-logout-btn {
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

    .staff-logout-btn:hover {
        background: #c7a17a;
        color: #0f0d0b;
        transform: translateY(-2px);
        box-shadow: 0 5px 15px rgba(199, 161, 122, 0.4);
    }

    /* Mobile Menu Toggle */
    .staff-menu-toggle {
        display: none;
        background: none;
        border: none;
        color: white;
        font-size: 24px;
        cursor: pointer;
        padding: 5px;
    }

    /* Notification Badge */
    .notification-badge {
        position: absolute;
        top: 5px;
        right: 5px;
        background: #c7a17a;
        color: #0f0d0b;
        font-size: 10px;
        padding: 2px 6px;
        border-radius: 10px;
        font-weight: 700;
    }

    /* Responsive Design */
    @media (max-width: 968px) {
        .staff-nav-container {
            flex-wrap: wrap;
            padding: 15px 20px;
        }

        .staff-menu-toggle {
            display: block;
            order: 3;
        }

        .staff-nav-menu {
            display: none;
            width: 100%;
            flex-direction: column;
            gap: 10px;
            margin-top: 15px;
            order: 4;
        }

        .staff-nav-menu.active {
            display: flex;
        }

        .staff-nav-item {
            width: 100%;
            justify-content: center;
        }

        .staff-user-section {
            order: 2;
            gap: 10px;
        }

        .staff-user-info {
            display: none;
        }

        .staff-logo {
            order: 1;
        }
    }

    @media (max-width: 576px) {
        .staff-logo span {
            display: none;
        }

        .staff-nav-container {
            padding: 12px 15px;
        }

        .staff-logout-btn {
            padding: 8px 15px;
            font-size: 13px;
        }
    }
</style>

<nav class="staff-navbar">
    <div class="staff-nav-container">
        <!-- Logo -->
        <a class="staff-logo">
            <i class="fas fa-coffee"></i>
            <span>Anh Cofee - Nhân Viên</span>
        </a>

        <!-- Mobile Menu Toggle -->
        <button class="staff-menu-toggle" id="staffMenuToggle">
            <i class="fas fa-bars"></i>
        </button>

        <!-- Navigation Menu -->
        <div class="staff-nav-menu" id="staffNavMenu">           
            
            <a href="StaffQuanLyDonHangController" class="staff-nav-item" id="nav-orders">
                <i class="fas fa-clock"></i>
                <span>Đơn Hàng</span>
                <span class="notification-badge" style="display: ${not empty countChoXuLy && countChoXuLy > 0 ? 'inline' : 'none'}">
                    ${countChoXuLy}
                </span>
            </a>
            
            <a href="StaffQuanLyHoaDonController" class="staff-nav-item" id="nav-invoices">
                <i class="fas fa-file-invoice-dollar"></i>
                <span>Hóa Đơn</span>
            </a>
            
            <a href="StaffQuanLyBanController" class="staff-nav-item" id="nav-tables">
                <i class="fas fa-chair"></i>
                <span>Quản Lý Bàn</span>
            </a>
        </div>

        <!-- User Section -->
        <div class="staff-user-section">
            <div class="staff-user-info">
                <div class="staff-user-name">
                    <i class="fas fa-user-circle"></i>
                    ${sessionScope.nguoiDung != null ? sessionScope.nguoiDung.tenDangNhap : 'Nhân Viên'}
                </div>
                <div class="staff-user-role">
                    <i class="fas fa-id-badge"></i> Nhân viên
                </div>
            </div>
            <a href="DangXuatController" class="staff-logout-btn">
                <i class="fas fa-sign-out-alt"></i>
                <span>Đăng xuất</span>
            </a>
        </div>
    </div>
</nav>

<script>
    // Mobile menu toggle
    const menuToggle = document.getElementById('staffMenuToggle');
    const navMenu = document.getElementById('staffNavMenu');
    
    if (menuToggle) {
        menuToggle.addEventListener('click', function() {
            navMenu.classList.toggle('active');
            const icon = this.querySelector('i');
            icon.classList.toggle('fa-bars');
            icon.classList.toggle('fa-times');
        });
    }

    // Set active nav item based on current page
    const currentPage = window.location.pathname.split('/').pop();
    const navItems = document.querySelectorAll('.staff-nav-item');
    
    navItems.forEach(item => {
        const href = item.getAttribute('href');
        if (currentPage === href || 
            (currentPage.includes('StaffQuanLyDonHang') && item.id === 'nav-orders') ||
            (currentPage.includes('StaffQuanLyHoaDon') && item.id === 'nav-invoices') ||
            (currentPage.includes('Ban') && item.id === 'nav-tables')) {
            item.classList.add('active');
        }
    });

    // Close mobile menu when clicking outside
    document.addEventListener('click', function(event) {
        const isClickInside = document.querySelector('.staff-navbar').contains(event.target);
        if (!isClickInside && navMenu.classList.contains('active')) {
            navMenu.classList.remove('active');
            const icon = menuToggle.querySelector('i');
            icon.classList.add('fa-bars');
            icon.classList.remove('fa-times');
        }
    });
</script>
