<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%
    // Kiểm tra session
    Integer maDonHang = (Integer) session.getAttribute("maDonHangVuaTao");
    Double tongTien = (Double) session.getAttribute("tongTienDonHang");
    
    if (maDonHang == null || tongTien == null) {
        response.sendRedirect("MenuController");
        return;
    }
    
    // Thông tin tài khoản VietinBank
    String binNganHang = "970415"; // VietinBank
    String soTaiKhoan = "101877010406";
    String tenChuTK = "NGO DINH NGOC ANH";
    String noiDung = "DH" + maDonHang;
    
    // Tạo URL VietQR API
    String qrUrl = String.format(
        "https://img.vietqr.io/image/%s-%s-compact2.png?amount=%.0f&addInfo=%s&accountName=%s",
        binNganHang, 
        soTaiKhoan, 
        tongTien, 
        noiDung, 
        tenChuTK.replace(" ", "%20")
    );
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thanh toán QR Code - CoffeeShop</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            color: #333;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            padding: 10px;
        }
        
        .qr-container {
            background: white;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
            padding: 20px;
            text-align: center;
            max-width: 420px;
            width: 100%;
            animation: slideUp 0.5s ease-out;
        }
        
        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        .header {
            margin-bottom: 20px;
        }
        
        .header h2 {
            color: #6B4423;
            font-size: 22px;
            margin-bottom: 8px;
            font-weight: 700;
        }
        
        .header p {
            color: #666;
            font-size: 13px;
        }
        
        .qr-image-wrapper {
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            padding: 15px;
            border-radius: 15px;
            margin-bottom: 20px;
            box-shadow: inset 0 2px 10px rgba(0,0,0,0.1);
        }
        
        .qr-image {
            background: white;
            padding: 10px;
            border-radius: 10px;
            display: inline-block;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }
        
        .qr-image img {
            width: 240px;
            height: 240px;
            border-radius: 8px;
            display: block;
        }
        
        .payment-info {
            background: #fff8f0;
            padding: 15px;
            border-radius: 12px;
            margin-bottom: 15px;
            text-align: left;
            border: 2px solid #f0e6d6;
        }
        
        .info-row {
            display: flex;
            justify-content: space-between;
            padding: 8px 0;
            border-bottom: 1px dashed #e0e0e0;
        }
        
        .info-row:last-child {
            border-bottom: none;
        }
        
        .info-label {
            color: #666;
            font-weight: 500;
            font-size: 13px;
        }
        
        .info-value {
            color: #333;
            font-weight: 600;
            font-size: 13px;
            text-align: right;
        }
        
        .amount {
            color: #d32f2f;
            font-size: 18px;
            font-weight: 700;
        }
        
        .bank-name {
            color: #6B4423;
            font-weight: 700;
        }
    </style>
</head>
<body>
    <div class="qr-container">
        <div class="header">
            <h2><i class="fas fa-qrcode status-icon"></i>Quét mã QR để thanh toán</h2>
            <p>Mở ứng dụng ngân hàng và quét mã QR bên dưới</p>
        </div>
        
        <div class="qr-image-wrapper">
            <div class="qr-image">
                <img src="<%= qrUrl %>" alt="QR Code" id="qrImage" onerror="this.src='data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 width=%22300%22 height=%22300%22%3E%3Crect fill=%22%23ddd%22 width=%22300%22 height=%22300%22/%3E%3Ctext x=%2250%25%22 y=%2250%25%22 text-anchor=%22middle%22 fill=%22%23999%22%3ELoading QR...%3C/text%3E%3C/svg%3E'">
            </div>
        </div>
        
        <div class="payment-info">
            <div class="info-row">
                <span class="info-label"><i class="fas fa-university"></i> Ngân hàng:</span>
                <span class="info-value bank-name">VietinBank</span>
            </div>
            <div class="info-row">
                <span class="info-label"><i class="fas fa-credit-card"></i> Số tài khoản:</span>
                <span class="info-value"><%= soTaiKhoan %></span>
            </div>
            <div class="info-row">
                <span class="info-label"><i class="fas fa-user"></i> Chủ tài khoản:</span>
                <span class="info-value"><%= tenChuTK %></span>
            </div>
            <div class="info-row">
                <span class="info-label"><i class="fas fa-sticky-note"></i> Nội dung CK:</span>
                <span class="info-value"><%= noiDung %></span>
            </div>
            <div class="info-row">
                <span class="info-label"><i class="fas fa-money-bill-wave"></i> Số tiền:</span>
                <span class="info-value amount">
                    <fmt:formatNumber value="<%= tongTien %>" pattern="#,###"/>đ
                </span>
            </div>
        </div>
    </div>
    
    <script>
        // Tự động xác nhận thanh toán sau 15 giây
        setTimeout(function() {
            fetch('XacNhanThanhToanQRController', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded',
                }
            })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    window.location.href = 'ThanhToanThanhCong.jsp';
                } else {
                    alert('Lỗi: ' + data.message);
                    window.location.href = 'GioHangController';
                }
            })
            .catch(error => {
                console.error('Error:', error);
                alert('Có lỗi xảy ra khi xác nhận thanh toán. Vui lòng thử lại!');
            });
        }, 15000); // 15 giây
    </script>
</body>
</html>
