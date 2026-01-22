<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Giỏ hàng - CoffeeShop</title>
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
            padding: 100px 20px 20px 20px;
        }
        
        .page-header {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            margin-bottom: 30px;
            text-align: center;
        }
        
        .page-header h2 {
            color: #5c3d2e;
            font-size: 32px;
            margin-bottom: 10px;
        }
        
        .page-header p {
            color: #666;
        }
        
        .cart-container {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }
        
        .alert {
            padding: 15px 20px;
            margin-bottom: 20px;
            border-radius: 8px;
            background: #d1ecf1;
            border-left: 4px solid #17a2b8;
            color: #0c5460;
        }
        
        .message {
            padding: 15px 20px;
            margin-bottom: 20px;
            border-radius: 8px;
            background: #d4edda;
            border-left: 4px solid #28a745;
            color: #155724;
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
        
        .btn {
            padding: 8px 16px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
            font-size: 14px;
            transition: all 0.3s;
        }
        
        .btn-delete {
            background: #dc3545;
            color: white;
        }
        
        .btn-delete:hover {
            background: #c82333;
        }
        
        .btn-continue {
            background: #6c757d;
            color: white;
            padding: 12px 24px;
        }
        
        .btn-continue:hover {
            background: #5a6268;
        }
        
        .btn-clear {
            background: #dc3545;
            color: white;
            padding: 12px 24px;
            margin-left: 10px;
        }
        
        .btn-clear:hover {
            background: #c82333;
        }
        
        .btn-checkout {
            background: linear-gradient(135deg, #d35400 0%, #ff6b35 100%);
            color: white;
            padding: 15px 40px;
            font-size: 16px;
            font-weight: 600;
        }
        
        .btn-checkout:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(211, 84, 0, 0.3);
        }
        
        .cart-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-top: 20px;
            border-top: 2px solid #f0f0f0;
            margin-top: 20px;
        }
        
        .cart-summary {
            text-align: right;
        }
        
        .cart-summary h3 {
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
        
        .empty-cart {
            text-align: center;
            padding: 60px 20px;
        }
        
        .empty-cart i {
            font-size: 80px;
            color: #ddd;
            margin-bottom: 20px;
        }
        
        .empty-cart h3 {
            color: #666;
            margin-bottom: 10px;
        }
        
        .empty-cart p {
            color: #999;
            margin-bottom: 30px;
        }
    </style>
</head>
<body>
    <%@ include file="navbar.jsp" %>
    
    <div class="container">
        <div class="page-header">
            <h2>🛒 Giỏ hàng của bạn</h2>
            <c:if test="${not empty soMon}">
                <p>${soMon} sản phẩm</p>
            </c:if>
        </div>
        
        <!-- Message -->
        <c:if test="${not empty sessionScope.message}">
            <div class="message">
                ${sessionScope.message}
            </div>
            <c:remove var="message" scope="session"/>
        </c:if>
        
        <div class="cart-container">
            <c:choose>
                <c:when test="${empty dsGioHang}">
                    <div class="empty-cart">
                        <div style="font-size: 80px; color: #ddd;">🛒</div>
                        <h3>Giỏ hàng trống</h3>
                        <p>Bạn chưa có sản phẩm nào trong giỏ hàng</p>
                        <a href="MenuController" class="btn btn-checkout">
                            ☕ Xem thực đơn
                        </a>
                    </div>
                </c:when>
                
                <c:otherwise>
                    <table>
                        <thead>
                            <tr>
                                <th>Hình ảnh</th>
                                <th>Tên sản phẩm</th>
                                <th>Đơn giá</th>
                                <th>Số lượng</th>
                                <th>Thành tiền</th>
                                <th>Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${dsGioHang}" var="h">
                                <tr>
                                    <td>
                                        <img src="imageThucDon/${h.anh}" 
                                             alt="${h.tenSanPham}" 
                                             class="product-img">
                                    </td>
                                    <td>
                                        <div class="product-name">${h.tenSanPham}</div>
                                    </td>
                                    <td>
                                        <span class="price">
                                            <fmt:formatNumber value="${h.gia}" pattern="#,##0"/> đ
                                        </span>
                                    </td>
                                    <td>
                                        <strong>x ${h.soLuong}</strong>
                                    </td>
                                    <td>
                                        <span class="price">
                                            <fmt:formatNumber value="${h.thanhTien}" pattern="#,##0"/> đ
                                        </span>
                                    </td>
                                    <td>
                                        <a href="GioHangController?action=delete&maSanPham=${h.maSanPham}" 
                                           class="btn btn-delete"
                                           onclick="return confirm('Bạn có chắc muốn xóa sản phẩm này?')">
                                            🗑️ Xóa
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                    
                    <div class="cart-footer">
                        <div>
                            <a href="MenuController" class="btn btn-continue">
                                ← Tiếp tục mua
                            </a>
                            <a href="GioHangController?action=clear" 
                               class="btn btn-clear"
                               onclick="return confirm('Bạn có chắc muốn xóa toàn bộ giỏ hàng?')">
                                🗑️ Xóa tất cả
                            </a>
                        </div>
                        
                        <div class="cart-summary">
                            <h3>Tổng cộng</h3>
                            <div class="total-amount">
                                <fmt:formatNumber value="${tongTien}" pattern="#,##0"/> đ
                            </div>
                            <a href="ThanhToanController" class="btn btn-checkout">
                                💳 Thanh toán
                            </a>
                        </div>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

</body>
</html>
