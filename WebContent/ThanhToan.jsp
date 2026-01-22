<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thanh Toán - CoffeeShop</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: Arial, sans-serif;
            background: #f8f5f0;
            color: #333;
        }
        
        .container {
            max-width: 1200px;
            margin: 30px auto;
            padding: 70px 20px 20px 20px;
        }
        
        .page-header {
			background: linear-gradient(135deg, #6B4423 0%, #3E2723 100%);
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            margin-bottom: 30px;
            text-align: center;
        }
        
        .page-header h2 {
            color: white;
            font-size: 32px;
            margin-bottom: 10px;
        }
        
        .page-header p {
            color: white;
        }
        
        .checkout-container {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }
        
        .alert {
            padding: 15px 20px;
            margin-bottom: 20px;
            border-radius: 8px;
            background: #f8d7da;
            border-left: 4px solid #dc3545;
            color: #721c24;
        }
        
        .section-title {
            color: #5c3d2e;
            font-size: 20px;
            font-weight: 600;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 2px solid #f0f0f0;
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 30px;
        }
        
        table thead {
            background: #5c3d2e;
            color: white;
        }
        
        table th {
            padding: 15px;
            text-align: left;
            font-weight: 600;
        }
        
        table td {
            padding: 15px;
            border-bottom: 1px solid #f0f0f0;
        }
        
        table tbody tr:hover {
            background: #fafafa;
        }
        
        .product-img {
            width: 80px;
            height: 80px;
            object-fit: cover;
            border-radius: 8px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        
        .product-name {
            font-weight: 600;
            color: #5c3d2e;
        }
        
        .price {
            color: #d35400;
            font-weight: 700;
        }
        
        .payment-section {
            margin-top: 30px;
            padding-top: 30px;
            border-top: 2px solid #f0f0f0;
        }
        
        .payment-method {
            border: 2px solid #e0e0e0;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 15px;
            cursor: pointer;
            transition: all 0.3s;
        }
        
        .payment-method:hover {
            border-color: #d35400;
            background: #fafafa;
        }
        
        .payment-method input[type="radio"] {
            margin-right: 15px;
            width: 20px;
            height: 20px;
            cursor: pointer;
        }
        
        .payment-method.selected {
            border-color: #d35400;
            background: #fff5ed;
        }
        
        .payment-icon {
            font-size: 1.5rem;
            color: #d35400;
            margin-right: 10px;
        }
        
        .payment-label {
            cursor: pointer;
            margin: 0;
            font-weight: 500;
            display: flex;
            align-items: center;
        }
        
        .payment-label h5 {
            margin: 0 0 5px 0;
            color: #5c3d2e;
        }
        
        .payment-label small {
            color: #666;
        }
        
        .bank-info {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 8px;
            margin-top: 15px;
            border-left: 4px solid #d35400;
            display: none;
        }
        
        .bank-info.show {
            display: block;
        }
        
        .bank-info h6 {
            color: #5c3d2e;
            font-weight: 600;
            margin-bottom: 15px;
        }
        
        .bank-info div {
            margin-bottom: 10px;
            color: #333;
        }
        
        .note-section {
            margin-top: 20px;
        }
        
        .note-section label {
            font-weight: 600;
            color: #5c3d2e;
            margin-bottom: 10px;
            display: block;
        }
        
        .note-section textarea {
            width: 100%;
            padding: 15px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 14px;
            resize: vertical;
            min-height: 100px;
        }
        
        .note-section textarea:focus {
            outline: none;
            border-color: #d35400;
        }
        
        .checkout-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-top: 20px;
            border-top: 2px solid #f0f0f0;
            margin-top: 30px;
        }
        
        .checkout-summary {
            text-align: right;
        }
        
        .checkout-summary h3 {
            color: #5c3d2e;
            font-size: 18px;
            margin-bottom: 10px;
        }
        
        .total-amount {
            color: #d35400;
            font-size: 32px;
            font-weight: 700;
            margin-bottom: 20px;
        }
        
        .btn {
            padding: 12px 24px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
            font-size: 14px;
            transition: all 0.3s;
            font-weight: 600;
        }
        
        .btn-back {
            background: #6c757d;
            color: white;
        }
        
        .btn-back:hover {
            background: #5a6268;
            color: white;
        }
        
        .btn-checkout {
            background: linear-gradient(135deg, #d35400 0%, #ff6b35 100%);
            color: white;
            padding: 15px 40px;
            font-size: 16px;
        }
        
        .btn-checkout:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(211, 84, 0, 0.3);
            color: white;
        }
    </style>
</head>
<body>
    <%@ include file="navbar.jsp" %>
    
    <div class="container">
        <div class="page-header">
            <h2>💳 Thanh Toán</h2>
            <p>Xác nhận đơn hàng và hoàn tất thanh toán</p>
        </div>
        
        <!-- Message -->
        <c:if test="${not empty error}">
            <div class="alert">
                <i class="fas fa-exclamation-circle"></i> ${error}
            </div>
        </c:if>
        
        <form method="post" action="ThanhToanController" id="checkoutForm">
            <div class="checkout-container">
                <!-- Chi tiết đơn hàng -->
                <h3 class="section-title">📋 Chi Tiết Đơn Hàng</h3>
                
                <table>
                    <thead>
                        <tr>
                            <th>Hình ảnh</th>
                            <th>Tên sản phẩm</th>
                            <th>Đơn giá</th>
                            <th>Số lượng</th>
                            <th>Thành tiền</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="item" items="${dsGioHang}">
                            <tr>
                                <td>
                                    <img src="imageThucDon/${item.anh}" 
                                         alt="${item.tenSanPham}" 
                                         class="product-img">
                                </td>
                                <td>
                                    <div class="product-name">${item.tenSanPham}</div>
                                </td>
                                <td>
                                    <span class="price">
                                        <fmt:formatNumber value="${item.gia}" pattern="#,##0"/> đ
                                    </span>
                                </td>
                                <td>
                                    <strong>x ${item.soLuong}</strong>
                                </td>
                                <td>
                                    <span class="price">
                                        <fmt:formatNumber value="${item.gia * item.soLuong}" pattern="#,##0"/> đ
                                    </span>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
                
                <!-- Phương thức thanh toán -->
                <div class="payment-section">
                    <h3 class="section-title">💳 Phương Thức Thanh Toán</h3>
                    
                    <div class="payment-method" onclick="selectPayment('TienMat')">
                        <label class="payment-label">
                            <input type="radio" name="phuongThucThanhToan" id="cash" value="TienMat" checked>
                            <div>
                                <h5>💵 Tiền Mặt</h5>
                                <small>Thanh toán trực tiếp bằng tiền mặt</small>
                            </div>
                        </label>
                    </div>
                    
                    <div class="payment-method" onclick="selectPayment('QRCode')">
                        <label class="payment-label">
                            <input type="radio" name="phuongThucThanhToan" id="qrcode" value="QRCode">
                            <div>
                                <h5>📱 Quét mã QR</h5>
                                <small>Chuyển khoản qua VietQR - VietinBank</small>
                            </div>
                        </label>
                    </div>
                    
                    <!-- Ghi chú -->
                    <div class="note-section">
                        <label for="ghiChu">
                            <i class="fas fa-comment-dots"></i> Ghi Chú Đơn Hàng (Tùy chọn)
                        </label>
                        <textarea name="ghiChu" id="ghiChu" placeholder="Ví dụ: Ít đường, nhiều đá..."></textarea>
                    </div>
                </div>
                
                <!-- Footer -->
                <div class="checkout-footer">
                    <div>
                        <a href="GioHangController?action=view" class="btn btn-back">
                            ← Quay lại giỏ hàng
                        </a>
                    </div>
                    
                    <div class="checkout-summary">
                        <h3>Tổng cộng</h3>
                        <div class="total-amount">
                            <fmt:formatNumber value="${tongTien}" pattern="#,##0"/> đ
                        </div>
                        <button type="submit" class="btn btn-checkout">
                            ✓ Xác nhận đặt hàng
                        </button>
                    </div>
                </div>
            </div>
        </form>
    </div>
    
    <script>
        function selectPayment(type) {
            // Xóa class selected
            document.querySelectorAll('.payment-method').forEach(el => {
                el.classList.remove('selected');
            });
            
            // Thêm class selected
            if (type === 'TienMat') {
                document.getElementById('cash').checked = true;
                document.getElementById('cash').closest('.payment-method').classList.add('selected');
                document.getElementById('bankInfo').classList.remove('show');
            } else if (type === 'QRCode') {
                document.getElementById('qrcode').checked = true;
                document.getElementById('qrcode').closest('.payment-method').classList.add('selected');
                document.getElementById('bankInfo').classList.add('show');
            }
        }
        
        // Chọn mặc định tiền mặt khi load trang
        window.addEventListener('DOMContentLoaded', function() {
            selectPayment('TienMat');
        });
        
        // Kiểm tra khi submit
        document.getElementById('checkoutForm').addEventListener('submit', function(e) {
            var paymentSelected = document.querySelector('input[name="phuongThucThanhToan"]:checked');
            
            if (!paymentSelected) {
                e.preventDefault();
                alert('Vui lòng chọn phương thức thanh toán!');
                return false;
            }
        });
    </script>
</body>
</html>
