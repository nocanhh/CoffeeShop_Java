<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chi Tiết Hóa Đơn - Coffee Shop</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css"/>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f5f5f5;
            min-height: 100vh;
        }

        .container {
            max-width: 1200px;
            margin: 30px auto;
            padding: 0 20px;
        }

        /* Back Button */
        .back-btn {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 10px 20px;
            background: white;
            border: 2px solid #c7a17a;
            color: #c7a17a;
            text-decoration: none;
            border-radius: 8px;
            font-weight: 600;
            transition: all 0.3s ease;
            margin-bottom: 20px;
        }

        .back-btn:hover {
            background: #c7a17a;
            color: white;
            transform: translateX(-5px);
        }

        /* Invoice Card */
        .invoice-card {
            background: white;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            overflow: hidden;
        }

        .invoice-header {
            background: linear-gradient(135deg, #c7a17a 0%, #b8926b 100%);
            color: white;
            padding: 30px;
            text-align: center;
        }

        .invoice-header h1 {
            font-size: 32px;
            margin-bottom: 10px;
        }

        .invoice-header p {
            font-size: 16px;
            opacity: 0.9;
        }

        .invoice-body {
            padding: 40px;
        }

        /* Invoice Info Grid */
        .invoice-info {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 25px;
            margin-bottom: 40px;
            padding: 30px;
            background: #f8f9fa;
            border-radius: 8px;
        }

        .info-item {
            display: flex;
            flex-direction: column;
            gap: 8px;
        }

        .info-label {
            font-size: 13px;
            color: #666;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .info-value {
            font-size: 18px;
            color: #333;
            font-weight: 600;
        }

        .info-value.highlight {
            color: #c7a17a;
            font-size: 20px;
        }

        /* Detail Section */
        .detail-section {
            margin-bottom: 30px;
        }

        .section-title {
            font-size: 20px;
            font-weight: 700;
            color: #333;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 3px solid #c7a17a;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        /* Detail Table */
        .detail-table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 30px;
        }

        .detail-table thead {
            background: #f8f9fa;
        }

        .detail-table th {
            padding: 15px;
            text-align: left;
            font-weight: 600;
            color: #333;
            border-bottom: 2px solid #dee2e6;
            font-size: 14px;
        }

        .detail-table td {
            padding: 15px;
            border-bottom: 1px solid #dee2e6;
            color: #666;
            font-size: 15px;
        }

        .detail-table tbody tr:hover {
            background: #f8f9fa;
        }

        .detail-table th:last-child,
        .detail-table td:last-child {
            text-align: right;
        }

        .detail-table td:nth-child(2) {
            text-align: center;
        }

        .detail-table th:nth-child(3),
        .detail-table td:nth-child(3) {
            text-align: right;
        }

        /* Total Section */
        .total-section {
            background: linear-gradient(135deg, #c7a17a 0%, #b8926b 100%);
            padding: 25px 30px;
            border-radius: 8px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            color: white;
            margin-bottom: 30px;
        }

        .total-label {
            font-size: 20px;
            font-weight: 600;
        }

        .total-value {
            font-size: 32px;
            font-weight: 700;
        }

        /* Action Buttons */
        .action-buttons {
            display: flex;
            gap: 15px;
            justify-content: center;
        }

        .btn {
            padding: 12px 30px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 15px;
            font-weight: 600;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 10px;
            text-decoration: none;
        }

        .btn.print {
            background: #28a745;
            color: white;
        }

        .btn.print:hover {
            background: #218838;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(40, 167, 69, 0.3);
        }

        .btn.secondary {
            background: #6c757d;
            color: white;
        }

        .btn.secondary:hover {
            background: #5a6268;
            transform: translateY(-2px);
        }

        /* Status Badge */
        .status-badge {
            display: inline-block;
            padding: 6px 15px;
            border-radius: 20px;
            font-size: 14px;
            font-weight: 600;
        }

        .status-badge.completed {
            background: #d1e7dd;
            color: #0f5132;
        }

        .status-badge.processing {
            background: #fff3cd;
            color: #856404;
        }

        .status-badge.pending {
            background: #cfe2ff;
            color: #084298;
        }

        /* Print Styles */
        @media print {
            body {
                background: white;
            }

            .back-btn,
            .action-buttons {
                display: none !important;
            }

            .container {
                max-width: 100%;
                margin: 0;
                padding: 0;
            }

            .invoice-card {
                box-shadow: none;
            }
        }

        /* Responsive */
        @media (max-width: 768px) {
            .invoice-info {
                grid-template-columns: 1fr;
                padding: 20px;
            }

            .invoice-header h1 {
                font-size: 24px;
            }

            .invoice-body {
                padding: 20px;
            }

            .detail-table {
                font-size: 13px;
            }

            .detail-table th,
            .detail-table td {
                padding: 10px 8px;
            }

            .total-section {
                flex-direction: column;
                gap: 10px;
                text-align: center;
            }

            .action-buttons {
                flex-direction: column;
            }

            .btn {
                width: 100%;
                justify-content: center;
            }
        }
    </style>
</head>
<body>
    <!-- Include Staff Navbar -->
    <%@ include file="StaffNavbar.jsp" %>

    <div class="container">
        <div class="invoice-card">
            <div class="invoice-header">
                <h1><i class="fas fa-file-invoice-dollar"></i> HÓA ĐƠN #${hoaDon.maHoaDon}</h1>
            </div>

            <div class="invoice-body">
                <!-- Invoice Info -->
                <div class="invoice-info">
                    <div class="info-item">
                        <span class="info-label">Khách Hàng</span>
                        <span class="info-value">
                            <i class="fas fa-user"></i> 
                            <c:choose>
                                <c:when test="${not empty hoaDon.tenKhachHang}">
                                    ${hoaDon.tenKhachHang}
                                </c:when>
                                <c:otherwise>
                                    Khách vãng lai
                                </c:otherwise>
                            </c:choose>
                        </span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Bàn</span>
                        <span class="info-value">
                            <c:choose>
                                <c:when test="${not empty hoaDon.tenBan}">
                                    <i class="fas fa-chair"></i> ${hoaDon.tenBan}
                                </c:when>
                                <c:otherwise>
                                    <i class="fas fa-shopping-bag"></i> Mang về
                                </c:otherwise>
                            </c:choose>
                        </span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Ngày Tạo</span>
                        <span class="info-value">
                            <i class="fas fa-calendar"></i> 
                            <fmt:formatDate value="${hoaDon.ngayTao}" pattern="dd/MM/yyyy HH:mm" />
                        </span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Trạng Thái Đơn Hàng</span>
                        <span class="info-value">
                            <c:choose>
                                <c:when test="${hoaDon.trangThaiDonHang == 'Hoàn thành'}">
                                    <span class="status-badge completed">
                                        <i class="fas fa-check-circle"></i> ${hoaDon.trangThaiDonHang}
                                    </span>
                                </c:when>
                                <c:when test="${hoaDon.trangThaiDonHang == 'Đang pha chế'}">
                                    <span class="status-badge processing">
                                        <i class="fas fa-spinner"></i> ${hoaDon.trangThaiDonHang}
                                    </span>
                                </c:when>
                                <c:otherwise>
                                    <span class="status-badge pending">
                                        <i class="fas fa-clock"></i> ${hoaDon.trangThaiDonHang}
                                    </span>
                                </c:otherwise>
                            </c:choose>
                        </span>
                    </div>
                </div>

                <!-- Detail Section -->
                <div class="detail-section">
                    <h3 class="section-title">
                        <i class="fas fa-list"></i>
                        Chi Tiết Sản Phẩm
                    </h3>

                    <table class="detail-table">
                        <thead>
                            <tr>
                                <th>Sản Phẩm</th>
                                <th>Số Lượng</th>
                                <th>Đơn Giá</th>
                                <th>Thành Tiền</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="ct" items="${dsChiTiet}">
                                <tr>
                                    <td>
                                        <strong>${ct.tenSanPham}</strong>
                                    </td>
                                    <td style="text-align: center;">
                                        <strong>x${ct.soLuong}</strong>
                                    </td>
                                    <td style="text-align: right;">
                                        <fmt:formatNumber value="${ct.giaTaiThoiDiem}" pattern="#,##0" />đ
                                    </td>
                                    <td style="text-align: right;">
                                        <strong style="color: #28a745;">
                                            <fmt:formatNumber value="${ct.thanhTien}" pattern="#,##0" />đ
                                        </strong>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>

                <!-- Total Section -->
                <div class="total-section">
                    <span class="total-label">
                        <i class="fas fa-calculator"></i> TỔNG CỘNG
                    </span>
                    <span class="total-value">
                        <fmt:formatNumber value="${hoaDon.tongTien}" pattern="#,##0" />đ
                    </span>
                </div>

                <!-- Action Buttons -->
                <div class="action-buttons">
                    <button class="btn print" onclick="window.print()">
                        <i class="fas fa-print"></i> In Hóa Đơn
                    </button>
                    <a href="StaffQuanLyHoaDonController" class="btn secondary">
                        <i class="fas fa-times"></i> Đóng
                    </a>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
