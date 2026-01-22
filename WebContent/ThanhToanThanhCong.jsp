<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đặt Hàng Thành Công - CoffeeShop</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Poppins', Arial, sans-serif;
            background: #f8f5f0;
            color: #333;
            min-height: 100vh;
            padding-top: 0;
        }
        
        .success-container {
            max-width: 600px;
            margin: 0 auto;
            padding: 90px 20px 40px 20px;
        }
        
        .success-card {
            background: white;
            border-radius: 15px;
            box-shadow: 0 8px 30px rgba(0,0,0,0.1);
            padding: 35px 40px;
            text-align: center;
            animation: slideUp 0.6s ease-out;
        }
        
        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(40px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        .success-icon {
            width: 80px;
            height: 80px;
            background: linear-gradient(135deg, #28a745, #20c997);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
            animation: scaleIn 0.6s ease-out 0.3s both;
            box-shadow: 0 8px 20px rgba(40, 167, 69, 0.3);
        }
        
        @keyframes scaleIn {
            from {
                transform: scale(0) rotate(-180deg);
            }
            to {
                transform: scale(1) rotate(0deg);
            }
        }
        
        .success-icon i {
            font-size: 40px;
            color: white;
        }
        
        .success-title {
            font-size: 1.8rem;
            font-weight: 700;
            color: #3E2723;
            margin-bottom: 10px;
            letter-spacing: -0.5px;
        }
        
        .success-message {
            color: #666;
            font-size: 0.95rem;
            margin-bottom: 25px;
            line-height: 1.5;
        }
        
        .order-info {
            background: linear-gradient(135deg, #faf8f5, #f0ede8);
            border-radius: 12px;
            padding: 20px;
            margin: 20px 0;
            text-align: left;
            border: 2px solid #D4A574;
        }
        
        .order-info-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 10px 0;
            border-bottom: 1px solid #e0ddd8;
        }
        
        .order-info-row:last-child {
            border-bottom: none;
        }
        
        .order-info-label {
            color: #666;
            font-weight: 500;
            font-size: 0.9rem;
        }
        
        .order-info-label i {
            color: #D4A574;
            margin-right: 8px;
            font-size: 1rem;
        }
        
        .order-info-value {
            color: #3E2723;
            font-weight: 600;
            font-size: 0.95rem;
        }
        
        .order-number {
            color: #6B4423;
            font-size: 1.4rem;
            font-weight: 700;
        }
        
        .btn-action-group {
            display: flex;
            gap: 12px;
            margin-top: 25px;
            flex-wrap: wrap;
            justify-content: center;
        }
        
        .btn-custom {
            flex: 1;
            min-width: 180px;
            padding: 12px 25px;
            font-size: 0.95rem;
            font-weight: 600;
            border-radius: 10px;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            transition: all 0.3s ease;
            border: none;
            cursor: pointer;
        }
        
        .btn-primary-custom {
            background: linear-gradient(135deg, #6B4423 0%, #3E2723 100%);
            color: white;
            box-shadow: 0 5px 15px rgba(107, 68, 35, 0.3);
        }
        
        .btn-primary-custom:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(107, 68, 35, 0.4);
            color: white;
        }
        
        .btn-secondary-custom {
            background: white;
            border: 2px solid #D4A574;
            color: #6B4423;
        }
        
        .btn-secondary-custom:hover {
            background: #D4A574;
            color: white;
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(212, 165, 116, 0.3);
        }
        
        .payment-note {
            background: linear-gradient(135deg, #fff9e6, #fff3cd);
            border-left: 4px solid #ffc107;
            padding: 15px 18px;
            border-radius: 8px;
            margin-top: 20px;
            text-align: left;
            box-shadow: 0 3px 10px rgba(255, 193, 7, 0.2);
        }
        
        .payment-note strong {
            color: #856404;
            font-size: 0.95rem;
            display: block;
            margin-bottom: 8px;
        }
        
        .payment-note p {
            color: #856404;
            margin: 4px 0;
            line-height: 1.5;
            font-size: 0.85rem;
        }
        
        .status-badge {
            display: inline-flex;
            align6px;
            padding: 6px 16px;
            background: linear-gradient(135deg, #ffc107, #ff9800);
            color: #000;
            border-radius: 20px;
            font-weight: 600;
            font-size: 0.800;
            font-size: 0.95rem;
        }
        
        @media (max-width: 768px) {
            .success-card {
                padding: 40px 25px;
            }
            
            .success-title {
                font-size: 2rem;
            }
            
            .btn-action-group {
                flex-direction: column;
            }
            
            .btn-custom {
                width: 100%;
            }
            
            .order-info-row {
                flex-direction: column;
                align-items: flex-start;
                gap: 8px;
            }
        }
    </style>
</head>
<body>
    <!-- Include Navbar -->
    <jsp:include page="navbar.jsp"/>

    <div class="success-container">
        <div class="success-card">
            <div class="success-icon">
                <i class="fas fa-check"></i>
            </div>
            
            <h1 class="success-title">Đặt Hàng Thành Công!</h1>
            <p class="success-message">
                Cảm ơn bạn đã đặt hàng. Đơn hàng của bạn đang được xử lý.
            </p>
            
            <div class="order-info">
                <div class="order-info-row">
                    <span class="order-info-label">
                        <i class="fas fa-receipt"></i> Mã Đơn Hàng:
                    </span>
                    <span class="order-number">#${maDonHangVuaTao}</span>
                </div>
                
                <div class="order-info-row">
                    <span class="order-info-label">
                        <i class="fas fa-credit-card"></i> Phương Thức:
                    </span>
                    <span class="order-info-value">${phuongThucThanhToan}</span>
                </div>
                
                <div class="order-info-row">
                    <span class="order-info-label">
                        <i class="fas fa-money-bill-wave"></i> Tổng Tiền:
                    </span>
                    <span class="order-info-value">
                        <fmt:formatNumber value="${tongTienDonHang}" pattern="#,###"/> đ
                    </span>
                </div>
                
                <div class="order-info-row">
                    <span class="order-info-label">
                        <i class="fas fa-clock"></i> Trạng Thái:
                    </span>
                    <span class="status-badge">
                        <i class="fas fa-spinner"></i> Chờ xử lý
                    </span>
                </div>
            </div>
            
            <c:if test="${phuongThucThanhToan == 'Chuyển khoản'}">
                <div class="payment-note">
                    <strong><i class="fas fa-info-circle"></i> Lưu ý quan trọng:</strong>
                    <p>• Vui lòng chuyển khoản theo thông tin đã cung cấp.</p>
                    <p>• Đơn hàng sẽ được xử lý sau khi chúng tôi nhận được thanh toán.</p>
                    <p>• Thời gian xác nhận: 5-10 phút sau khi chuyển khoản.</p>
                </div>
            </c:if>
            
            <div class="btn-action-group">
                <a href="LichSuMuaHangController" class="btn-custom btn-primary-custom">
                    <i class="fas fa-history"></i> Xem Lịch Sử Đơn Hàng
                </a>
                <a href="MenuController" class="btn-custom btn-secondary-custom">
                    <i class="fas fa-coffee"></i> Tiếp Tục Mua Hàng
                </a>
            </div>
        </div>
    </div>
</body>
</html>
