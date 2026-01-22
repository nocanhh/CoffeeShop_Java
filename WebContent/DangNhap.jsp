<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%
    // Clear message and error after displaying
    String message = (String) session.getAttribute("message");
    String error = (String) request.getAttribute("error");
    
    if (message != null) {
        session.removeAttribute("message");
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng Nhập - Coffee App</title>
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
        
        .login-container {
            background: white;
            border-radius: 30px;
            padding: 50px 40px;
            width: 100%;
            max-width: 400px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.1);
            text-align: center;
        }
        
        .logo {
            width: 100px;
            height: 100px;
            background: #f0e6e6;
            border-radius: 50%;
            margin: 0 auto 25px;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .logo i {
            font-size: 50px;
            color: #8B6F47;
        }
        
        .app-title {
            font-size: 1.8rem;
            font-weight: 600;
            color: #333;
            margin-bottom: 40px;
        }
        
        .input-group {
            position: relative;
            margin-bottom: 20px;
        }
        
        .input-group i {
            position: absolute;
            left: 20px;
            top: 50%;
            transform: translateY(-50%);
            color: #666;
            font-size: 1.1rem;
        }
        
        .input-field {
            width: 100%;
            padding: 18px 20px 18px 55px;
            border: 2px solid #e0e0e0;
            border-radius: 15px;
            font-size: 1rem;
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
        
        .btn-login {
            width: 100%;
            padding: 18px;
            background: #8B6F47;
            color: white;
            border: none;
            border-radius: 15px;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            margin-top: 30px;
            transition: all 0.3s;
        }
        
        .btn-login:hover {
            background: #6d5535;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(139, 111, 71, 0.3);
        }
        
        .btn-login:active {
            transform: translateY(0);
        }
        
        .register-link {
            margin-top: 25px;
            color: #666;
            font-size: 0.95rem;
        }
        
        .register-link a {
            color: #8B6F47;
            font-weight: 600;
            text-decoration: none;
            margin-left: 5px;
        }
        
        .register-link a:hover {
            text-decoration: underline;
        }
        
        .alert {
            padding: 12px 20px;
            border-radius: 10px;
            margin-bottom: 20px;
            font-size: 0.9rem;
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
        
        .captcha-container {
            margin: 20px 0;
            padding: 15px;
            background: #f8f9fa;
            border-radius: 10px;
            border: 2px solid #e0e0e0;
        }
        
        .captcha-container label {
            display: block;
            margin-bottom: 10px;
            color: #666;
            font-weight: 600;
            text-align: left;
        }
        
        .captcha-image {
            margin: 10px 0;
            border-radius: 8px;
            border: 2px solid #ddd;
            cursor: pointer;
        }
        
        .captcha-refresh {
            color: #8B6F47;
            font-size: 0.9rem;
            text-decoration: none;
            display: inline-block;
            margin-top: 5px;
        }
        
        .captcha-refresh:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="login-container">
        <div class="logo">
            <i class="fas fa-coffee"></i>
        </div>
        
        <h1 class="app-title">Coffee App</h1>
        
        <!-- Hiển thị thông báo lỗi -->
        <c:if test="${not empty error}">
            <div class="alert alert-danger">
                <i class="fas fa-exclamation-circle"></i> ${error}
            </div>
        </c:if>
        
        <!-- Hiển thị thông báo thành công -->
        <c:if test="${not empty message}">
            <div class="alert alert-success">
                <i class="fas fa-check-circle"></i> <%= message %>
            </div>
        </c:if>
        
        <form method="post" action="DangNhapController">
            <div class="input-group">
                <i class="fas fa-user"></i>
                <input type="text" 
                       name="tenDangNhap" 
                       class="input-field" 
                       placeholder="Username"
                       required
                       autofocus
                       value="${tenDangNhap}">
            </div>
            
            <div class="input-group">
                <i class="fas fa-lock"></i>
                <input type="password" 
                       name="matKhau" 
                       class="input-field" 
                       placeholder="Password"
                       required>
            </div>
            
            <!-- Hiển thị Captcha nếu đăng nhập sai >= 3 lần -->
            <% Boolean showCaptcha = (Boolean)request.getAttribute("showCaptcha");
               if (showCaptcha != null && showCaptcha) { %>
                <div class="captcha-container">
                    <label>
                        <i class="fas fa-shield-alt"></i> Nhập mã captcha bên dưới:
                    </label>
                    <img src="simpleCaptcha.jpg" 
                         class="captcha-image" 
                         id="captchaImage"
                         alt="Captcha"
                         onclick="refreshCaptcha()">
                    <br>
                    <a href="javascript:void(0)" onclick="refreshCaptcha()" class="captcha-refresh">
                        <i class="fas fa-sync-alt"></i> Tải lại captcha
                    </a>
                    <div class="input-group" style="margin-top: 10px;">
                        <i class="fas fa-keyboard"></i>
                        <input type="text" 
                               name="captchaAnswer" 
                               class="input-field" 
                               placeholder="Nhập mã captcha"
                               required
                               autocomplete="off">
                    </div>
                </div>
            <% } %>
            
            <button type="submit" class="btn-login">
                Đăng nhập
            </button>
        </form>
        
        <div class="register-link">
            Chưa có tài khoản? <a href="DangKy.jsp">Đăng ký</a>
        </div>
    </div>
    
    <script>
        function refreshCaptcha() {
            document.getElementById('captchaImage').src = 'simpleCaptcha.jpg?' + Date.now();
        }
        
        // Auto hide success message after 2 seconds
        window.addEventListener('DOMContentLoaded', function() {
            const successAlert = document.querySelector('.alert-success');
            if (successAlert) {
                setTimeout(function() {
                    successAlert.style.transition = 'opacity 0.5s ease';
                    successAlert.style.opacity = '0';
                    setTimeout(function() {
                        successAlert.style.display = 'none';
                    }, 500);
                }, 1000);
            }
        });
    </script>
</body>
</html>
