<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Lịch Sử Mua Hàng - CoffeeShop</title>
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
            line-height: 1.6;
            padding-top: 0;
        }
        
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 100px 20px 20px 20px;
        }
        
        .page-header {
            background: linear-gradient(135deg, #6B4423 0%, #3E2723 100%);
            color: white;
            padding: 35px 20px;
            text-align: center;
            border-radius: 12px;
            margin-bottom: 25px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.1);
        }
        
        .page-header h1 {
            font-size: 2rem;
            margin-bottom: 8px;
            text-shadow: 2px 2px 10px rgba(0, 0, 0, 0.3);
        }
        
        .page-header p {
            font-size: 0.95rem;
            opacity: 0.9;
        }
        
        .stats-row {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 15px;
            margin-bottom: 25px;
        }
        
        .stats-card {
            background: white;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
            transition: all 0.3s ease;
            border-left: 4px solid #D4A574;
            display: flex;
            align-items: center;
            gap: 15px;
        }
        
        .stats-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.12);
        }
        
        .stats-card .icon {
            font-size: 2.5rem;
            color: #D4A574;
            margin-bottom: 0;
            flex-shrink: 0;
        }
        
        .stats-card .stats-content {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }
        
        .stats-card p {
            color: #666;
            font-size: 0.9rem;
            margin-bottom: 0;
            font-weight: 500;
        }
        
        .stats-card h3 {
            font-size: 1.8rem;
            color: #3E2723;
            margin: 0;
            font-weight: 700;
        }
        
        .table-wrapper {
            background: white;
            border-radius: 12px;
            padding: 25px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
        }
        
        .table-wrapper h4 {
            color: #3E2723;
            margin-bottom: 20px;
            padding-bottom: 12px;
            border-bottom: 3px solid #D4A574;
            font-weight: 700;
            font-size: 1.3rem;
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
        }
        
        table thead {
            background: linear-gradient(135deg, #6B4423 0%, #3E2723 100%);
            color: white;
        }
        
        table th {
            padding: 14px 12px;
            text-align: left;
            font-weight: 600;
            font-size: 0.9rem;
            letter-spacing: 0.3px;
        }
        
        table td {
            padding: 14px 12px;
            border-bottom: 1px solid #f0f0f0;
            vertical-align: middle;
            font-size: 0.9rem;
        }
        
        table tbody tr {
            transition: all 0.3s ease;
        }
        
        table tbody tr:hover {
            background: #faf8f5;
            transform: scale(1.01);
        }
        6px 14px;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
            display: inline-block;
            letter-spacing: 0.3
            display: inline-block;
            letter-spacing: 0.5px;
        }
        
        .badge-cho {
            background: linear-gradient(135deg, #ffc107, #ff9800);
            color: #000;
        }
        
        .badge-dang {
            background: linear-gradient(135deg, #17a2b8, #138496);
            color: #fff;
        }
        
        .badge-huy {
            background: linear-gradient(135deg, #dc3545, #c82333);
            color: #fff;
        }
        
        .badge-hoan-thanh {
            background: linear-gradient(135deg, #28a745, #218838);
            color: #fff;
        }
        
        .alert {
            border-radius: 10px;
            padding: 14px 20px;
            border-left: 4px solid;
            margin-bottom: 20px;
            font-size: 0.9rem;
        }
        
        .alert-danger {
            background: #fff5f5;
            border-left-color: #dc3545;
            color: #721c24;
        }
        
        .alert-info {
            background: #e7f3ff;
            border-left-color: #17a2b8;
            color: #0c5460;
        }
        
        .table-responsive {
            overflow-x: auto;
        }
        
        @media (max-width: 768px) {
            .container {
                padding-top: 100px;
            }
            
            .page-header h1 {
                font-size: 1.6rem;
            }
            
            table {
                font-size: 0.8rem;
            }
            
            table th, table td {
                padding: 10px 8px;
            }
        }
    </style>
</head>
<body>
    <!-- Navbar -->
    <jsp:include page="navbar.jsp" />

    <div class="container">
        <!-- Page Header -->
        <div class="page-header">
            <h1><i class="fas fa-history"></i> Lịch Sử Mua Hàng</h1>
            <p>Theo dõi tất cả đơn hàng của bạn</p>
        </div>

        <!-- Hiển thị thông báo lỗi nếu có -->
        <c:if test="${not empty error}">
            <div class="alert alert-danger">
                <i class="fas fa-exclamation-circle"></i> ${error}
            </div>
        </c:if>

        <!-- Thống kê tổng quan -->
        <div class="stats-row">
            <div class="stats-card">
                <div class="icon">
                    <i class="fas fa-shopping-cart"></i>
                </div>
                <div class="stats-content">
                    <p>Tổng Số Đơn Hàng</p>
                    <h3>${soDonHang}</h3>
                </div>
            </div>
            <div class="stats-card">
                <div class="icon">
                    <i class="fas fa-money-bill-wave"></i>
                </div>
                <div class="stats-content">
                    <p>Tổng Tiền Đã Mua</p>
                    <h3><fmt:formatNumber value="${tongTien}" pattern="#,###" /> đ</h3>
                </div>
            </div>
        </div>

        <!-- Bảng lịch sử -->
        <div class="table-wrapper">
            <h4 class="mb-4"><i class="fas fa-list"></i> Chi Tiết Lịch Sử</h4>
            
            <c:if test="${empty dsLichSu}">
                <div class="alert alert-info text-center">
                    <i class="fas fa-info-circle"></i> Bạn chưa có đơn hàng nào!
                </div>
            </c:if>
            
            <c:if test="${not empty dsLichSu}">
                <div class="table-responsive">
                    <table>
                        <thead>
                            <tr>
                                <th>Mã Đơn</th>
                                <th>Tên Sản Phẩm</th>
                                <th>Giá</th>
                                <th>Số Lượng</th>
                                <th>Thành Tiền</th>
                                <th>Trạng Thái</th>
                                <th>Ngày Mua</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="ls" items="${dsLichSu}">
                                <tr>
                                    <td><strong>#${ls.maDonHang}</strong></td>
                                    <td>${ls.tenSanPham}</td>
                                    <td><fmt:formatNumber value="${ls.gia}" pattern="#,###" /> đ</td>
                                    <td><strong>${ls.soLuong}</strong></td>
                                    <td><strong style="color: #D4A574;"><fmt:formatNumber value="${ls.thanhTien}" pattern="#,###" /> đ</strong></td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${ls.trangThai == 'Chờ xử lý'}">
                                                <span class="badge-status badge-cho">
                                                    <i class="fas fa-clock"></i> CHỜ XỬ LÝ
                                                </span>
                                            </c:when>
                                            <c:when test="${ls.trangThai == 'Đang pha chế'}">
                                                <span class="badge-status badge-dang">
                                                    <i class="fas fa-coffee"></i> ĐANG PHA CHẾ
                                                </span>
                                            </c:when>
                                            <c:when test="${ls.trangThai == 'Hoàn thành' || ls.trangThai == 'Đã hoàn thành'}">
                                                <span class="badge-status badge-hoan-thanh">
                                                    <i class="fas fa-check-circle"></i> HOÀN THÀNH
                                                </span>
                                            </c:when>
                                            <c:when test="${ls.trangThai == 'Huỷ' || ls.trangThai == 'Đã hủy'}">
                                                <span class="badge-status badge-huy">
                                                    <i class="fas fa-times-circle"></i> HỦY
                                                </span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge-status badge-dang">${ls.trangThai}</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <fmt:formatDate value="${ls.ngayMua}" pattern="dd/MM/yyyy HH:mm" />
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:if>
        </div>
    </div>
</body>
</html>