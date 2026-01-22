<%@ page language="java" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!-- Font Awesome -->
<link rel="stylesheet"
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css"/>

<style>
    /* Reset body margin for navbar */
    body {
        margin: 0;
        padding: 0;
    }
    
    /* NAVBAR */
    .navbar {
        position: fixed;
        top: 0;
        left: 0;
        right: 0;
        z-index: 1000;
        background: rgba(15, 13, 11, 0.95);
        backdrop-filter: blur(6px);
    }

    .nav-container {
        max-width: 1200px;
        margin: auto;
        padding: 15px 25px;
        display: flex;
        align-items: center;
        justify-content: space-between;
    }

    /* LOGO */
    .logo {
        display: flex;
        align-items: center;
        text-decoration: none;
        color: #fff;
    }

    .logo img {
        height: 36px;
        margin-right: 10px;
    }

    .logo span {
        font-size: 22px;
        font-weight: 600;
        letter-spacing: 2px;
    }

    /* MENU */
    .nav-menu {
        display: flex;
        gap: 30px;
    }

    .nav-menu a {
        text-decoration: none;
        color: #ddd;
        font-size: 15px;
        position: relative;
        padding: 5px 0;
    }

    .nav-menu a::after {
        content: "";
        position: absolute;
        left: 0;
        bottom: -5px;
        width: 0;
        height: 2px;
        background: #c7a17a;
        transition: 0.3s;
    }

    .nav-menu a:hover {
        color: #c7a17a;
    }

    .nav-menu a:hover::after {
        width: 100%;
    }

    /* ICONS */
    .nav-icons {
        display: flex;
        align-items: center;
        gap: 20px;
    }
    
    .nav-icons i {
        color: #ddd;
        cursor: pointer;
        font-size: 16px;
    }

    .nav-icons i:hover {
        color: #c7a17a;
    }
    
    .nav-auth {
        display: flex;
        align-items: center;
        gap: 15px;
    }
    
    .nav-auth .btn-auth {
        padding: 8px 20px;
        border-radius: 5px;
        text-decoration: none;
        font-size: 14px;
        font-weight: 500;
        transition: all 0.3s;
    }
    
    .btn-login {
        background: transparent;
        color: #ddd;
        border: 1px solid #ddd;
    }
    
    .btn-login:hover {
        background: #c7a17a;
        color: #fff;
        border-color: #c7a17a;
    }
    
    .btn-register {
        background: #c7a17a;
        color: #fff;
        border: 1px solid #c7a17a;
    }
    
    .btn-register:hover {
        background: #a38661;
        border-color: #a38661;
    }
    
    .user-info {
        display: flex;
        align-items: center;
        gap: 10px;
        color: #ddd;
    }
    
    .user-info i {
        font-size: 18px;
        color: #c7a17a;
    }
    
    .user-name {
        font-size: 14px;
        font-weight: 500;
    }
    
    .btn-logout {
        padding: 8px 20px;
        background: #d9534f;
        color: #fff;
        border: 1px solid #d9534f;
        border-radius: 5px;
        text-decoration: none;
        font-size: 14px;
        font-weight: 500;
        transition: all 0.3s;
    }
    
    .btn-logout:hover {
        background: #c9302c;
        border-color: #c9302c;
    }

    /* MOBILE */
    .menu-toggle {
        display: none;
        flex-direction: column;
        cursor: pointer;
    }

    .menu-toggle span {
        height: 2px;
        width: 25px;
        background: #fff;
        margin: 4px 0;
    }

    @media (max-width: 768px) {
        .nav-menu {
            position: absolute;
            top: 65px;
            right: 0;
            background: #0f0d0b;
            flex-direction: column;
            width: 200px;
            padding: 20px;
            display: none;
        }

        .nav-menu.active {
            display: flex;
        }

        .menu-toggle {
            display: flex;
        }
    }
</style>

<header class="navbar">
    <div class="nav-container">

        <!-- LOGO -->
        <a href="${pageContext.request.contextPath}/HomePageController" class="logo">
		    <img src="${pageContext.request.contextPath}/anhCFnavbar.jpg" alt="Coffee">
		    <span>Anh Coffee</span>
		</a>

        <!-- MENU -->
        <nav class="nav-menu" id="navMenu">
            <a href="${pageContext.request.contextPath}/HomePageController">TRANG CHỦ</a>
            <a href="${pageContext.request.contextPath}/MenuController">MENU</a>
            <a href="${pageContext.request.contextPath}/GioHangController">GIỎ HÀNG</a>
            <a href="${pageContext.request.contextPath}/LichSuMuaHangController">LỊCH SỬ</a>
        </nav>

        <!-- AUTH & ICONS -->
        <div class="nav-icons">
            
            <!-- Kiểm tra đăng nhập -->
            <div class="nav-auth">
                <c:choose>
                    <c:when test="${not empty sessionScope.nguoiDung}">
                        <!-- Đã đăng nhập -->
                        <div class="user-info">
                            <i class="fa-solid fa-user-circle"></i>
                            <span class="user-name">${sessionScope.hoTen}</span>
                        </div>
                        <a href="${pageContext.request.contextPath}/DangXuatController" class="btn-logout">
                            <i class="fa-solid fa-sign-out-alt"></i> Đăng xuất
                        </a>
                    </c:when>
                    <c:otherwise>
                        <!-- Chưa đăng nhập -->
                        <a href="${pageContext.request.contextPath}/DangNhapController" class="btn-auth btn-login">
                            Đăng nhập
                        </a>
                        <a href="${pageContext.request.contextPath}/DangKyController" class="btn-auth btn-register">
                            Đăng ký
                        </a>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>

        <!-- MOBILE BUTTON -->
        <div class="menu-toggle" onclick="toggleMenu()">
            <span></span>
            <span></span>
            <span></span>
        </div>
    </div>
</header>

<script>
    function toggleMenu() {
        document.getElementById("navMenu").classList.toggle("active");
    }
</script>
