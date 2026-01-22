<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tạo Tài Khoản - Coffee App</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #f5f5f5 0%, #e9e4f0 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }
        
        .register-container {
            background: white;
            border-radius: 20px;
            padding: 25px 30px;
            width: 100%;
            max-width: 380px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
            text-align: center;
        }
        
        .logo {
            width: 60px;
            height: 60px;
            background: #f0e6e6;
            border-radius: 50%;
            margin: 0 auto 15px;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .logo i {
            font-size: 30px;
            color: #8B6F47;
        }
        
        .page-title {
            font-size: 1.4rem;
            font-weight: 600;
            color: #333;
            margin-bottom: 20px;
        }
        
        .input-group {
            position: relative;
            margin-bottom: 12px;
        }
        
        .input-group i {
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: #666;
            font-size: 0.95rem;
        }
        
        .input-field {
            width: 100%;
            padding: 12px 15px 12px 45px;
            border: 1.5px solid #e0e0e0;
            border-radius: 10px;
            font-size: 0.9rem;
            color: #333;
            background: white;
            transition: all 0.3s;
        }
        
        .input-field::placeholder {
            color: #999;
        }
        
        .input-field:focus {
            outline: none;
            border-color: #8B6F47;
            background: #fafafa;
        }
        
        .btn-register {
            width: 100%;
            padding: 12px;
            background: #8B6F47;
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            margin-top: 15px;
            transition: all 0.3s;
        }
        
        .btn-register:hover {
            background: #6d5535;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(139, 111, 71, 0.3);
        }
        
        .btn-register:active {
            transform: translateY(0);
        }
        
        .login-link {
            margin-top: 15px;
            color: #8B6F47;
            font-size: 0.85rem;
            font-weight: 600;
            text-decoration: none;
            display: inline-block;
        }
        
        .login-link:hover {
            text-decoration: underline;
        }
        
        .alert {
            padding: 10px 15px;
            border-radius: 8px;
            margin-bottom: 15px;
            font-size: 0.85rem;
            text-align: left;
        }
        
        .alert-danger {
            background: #fee;
            color: #c33;
            border: 1px solid #fcc;
        }
        
        .alert-success {
            background: #efe;
            color: #3c3;
            border: 1px solid #cfc;
        }
    </style>
</head>
<body>
    <div class="register-container">
        <div class="logo">
            <i class="fas fa-user-plus"></i>
        </div>
        
        <h1 class="page-title">Tạo tài khoản</h1>
        
        <!-- Hiển thị thông báo lỗi -->
        <c:if test="${not empty error}">
            <div class="alert alert-danger">
                <i class="fas fa-exclamation-circle"></i> ${error}
            </div>
        </c:if>
        
        <!-- Hiển thị thông báo thành công -->
        <c:if test="${not empty message}">
            <div class="alert alert-success">
                <i class="fas fa-check-circle"></i> ${message}
            </div>
        </c:if>
        
        <form method="post" action="DangKyController" id="registerForm">
            <div class="input-group">
                <i class="fas fa-id-card"></i>
                <input type="text" 
                       name="hoTen" 
                       class="input-field" 
                       placeholder="Họ và tên"
                       required
                       autofocus>
            </div>
            
            <div class="input-group">
                <i class="fas fa-user"></i>
                <input type="text" 
                       name="tenDangNhap" 
                       class="input-field" 
                       placeholder="Username"
                       required>
            </div>
            
            <div class="input-group">
                <i class="fas fa-envelope"></i>
                <input type="email" 
                       name="email" 
                       class="input-field" 
                       placeholder="Email"
                       required>
            </div>
            
            <div class="input-group">
                <i class="fas fa-phone"></i>
                <input type="tel" 
                       name="soDienThoai" 
                       class="input-field" 
                       placeholder="Số điện thoại"
                       required>
            </div>
            
            <div class="input-group">
                <i class="fas fa-lock"></i>
                <input type="password" 
                       name="matKhau" 
                       id="password"
                       class="input-field" 
                       placeholder="Password"
                       required>
            </div>
            
            <div class="input-group">
                <i class="fas fa-lock"></i>
                <input type="password" 
                       name="xacNhanMatKhau" 
                       id="confirmPassword"
                       class="input-field" 
                       placeholder="Xác nhận mật khẩu"
                       required>
            </div>
            
            <button type="submit" class="btn-register">
                Đăng ký
            </button>
        </form>
        
        <a href="DangNhap.jsp" class="login-link">
            Quay lại đăng nhập
        </a>
    </div>
    
    <script>
        document.getElementById('registerForm').addEventListener('submit', function(e) {
            const password = document.getElementById('password').value;
            const confirmPassword = document.getElementById('confirmPassword').value;
            
            if (password !== confirmPassword) {
                e.preventDefault();
                alert('Mật khẩu xác nhận không khớp!');
                return false;
            }
            
            if (password.length < 6) {
                e.preventDefault();
                alert('Mật khẩu phải có ít nhất 6 ký tự!');
                return false;
            }
        });
    </script>
</body>
</html>
