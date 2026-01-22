<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản Lý Đơn Hàng - Coffee Shop</title>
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
            max-width: 1400px;
            margin: 30px auto;
            padding: 0 20px;
        }

        /* Page Header */
        .page-header {
            background: white;
            padding: 25px 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            margin-bottom: 30px;
        }

        .page-header h1 {
            color: #333;
            font-size: 28px;
            margin-bottom: 10px;
        }

        .page-header p {
            color: #666;
            font-size: 14px;
        }

        /* Stats Grid */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }

        .stats-card {
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .stats-card.pending {
            background: linear-gradient(135deg, #ffc107 0%, #e0a800 100%);
            color: white;
        }

        .stats-card.processing {
            background: linear-gradient(135deg, #17a2b8 0%, #138496 100%);
            color: white;
        }

        .stats-card.completed {
            background: linear-gradient(135deg, #28a745 0%, #218838 100%);
            color: white;
        }

        .stats-card.cancelled {
            background: linear-gradient(135deg, #dc3545 0%, #c82333 100%);
            color: white;
        }

        .stats-card i {
            font-size: 40px;
            opacity: 0.9;
        }

        .stats-card .stats-info h3 {
            font-size: 14px;
            margin-bottom: 8px;
            opacity: 0.9;
        }

        .stats-card .stats-info .number {
            font-size: 28px;
            font-weight: 700;
        }

        /* Orders Container */
        .orders-container {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }

        .orders-table {
            width: 100%;
            border-collapse: collapse;
        }

        .orders-table thead {
            background: #f8f9fa;
        }

        .orders-table th {
            padding: 15px;
            text-align: left;
            font-weight: 600;
            color: #333;
            border-bottom: 2px solid #dee2e6;
        }

        .orders-table td {
            padding: 15px;
            border-bottom: 1px solid #dee2e6;
            color: #666;
        }

        .orders-table tbody tr:hover {
            background: #f8f9fa;
        }

        /* Status Badge */
        .status-badge {
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            display: inline-block;
        }

        .status-badge.pending {
            background: #fff3cd;
            color: #856404;
        }

        .status-badge.processing {
            background: #d1ecf1;
            color: #0c5460;
        }

        .status-badge.completed {
            background: #d1e7dd;
            color: #0f5132;
        }

        .status-badge.cancelled {
            background: #f8d7da;
            color: #842029;
        }

        /* Action Buttons */
        .action-btn {
            padding: 8px 15px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 13px;
            font-weight: 600;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 5px;
            margin: 2px;
        }

        .action-btn.success {
            background: #28a745;
            color: white;
        }

        .action-btn.success:hover {
            background: #218838;
            transform: translateY(-2px);
        }

        .action-btn.danger {
            background: #dc3545;
            color: white;
        }

        .action-btn.danger:hover {
            background: #c82333;
        }

        /* Empty State */
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: #999;
        }

        .empty-state i {
            font-size: 64px;
            margin-bottom: 20px;
            opacity: 0.3;
        }

        .empty-state h3 {
            font-size: 20px;
            margin-bottom: 10px;
        }

        /* Hover effect for rows */
        .orders-table tbody tr:hover {
            background: rgba(199, 161, 122, 0.1);
        }

        /* Alert */
        .alert {
            padding: 15px 20px;
            border-radius: 8px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
            animation: slideDown 0.3s ease;
        }

        .alert.success {
            background: #d1e7dd;
            color: #0f5132;
            border: 1px solid #badbcc;
        }

        .alert.error {
            background: #f8d7da;
            color: #842029;
            border: 1px solid #f5c2c7;
        }

        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Responsive */
        @media (max-width: 768px) {
            .orders-table {
                font-size: 14px;
            }

            .orders-table th,
            .orders-table td {
                padding: 10px;
            }
        }
    </style>
</head>
<body>
    <!-- Include Staff Navbar -->
    <%@ include file="StaffNavbar.jsp" %>

    <div class="container">
        <!-- Message Alert -->
        <c:if test="${not empty sessionScope.message}">
            <div class="alert ${sessionScope.messageType}">
                <i class="fas fa-${sessionScope.messageType == 'success' ? 'check-circle' : 'exclamation-circle'}"></i>
                <span>${sessionScope.message}</span>
            </div>
            <c:remove var="message" scope="session"/>
            <c:remove var="messageType" scope="session"/>
        </c:if>

        <!-- Page Header -->
        <div class="page-header">
            <h1><i class="fas fa-shopping-cart"></i> Quản Lý Đơn Hàng</h1>
            <p>Quản lý và xử lý tất cả đơn hàng</p>
        </div>

        <!-- Orders Table -->
        <div class="orders-container">
            <c:choose>
                <c:when test="${empty dsDonHang}">
                    <div class="empty-state">
                        <i class="fas fa-inbox"></i>
                        <h3>Không có đơn hàng</h3>
                        <p>Chưa có đơn hàng nào trong hệ thống</p>
                    </div>
                </c:when>
                <c:otherwise>
                    <table class="orders-table">
                        <thead>
                            <tr>
                                <th>Mã ĐH</th>
                                <th>Khách hàng</th>
                                <th>Bàn</th>
                                <th>Tổng tiền</th>
                                <th>Ngày tạo</th>
                                <th>Trạng thái</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="dh" items="${dsDonHang}">
                                <tr style="cursor: pointer;" onclick="window.location.href='StaffXemChiTietDonHangController?maDonHang=${dh.maDonHang}'" title="Click để xem chi tiết">
                                    <td><strong>#${dh.maDonHang}</strong></td>
                                    <td>
                                        <i class="fas fa-user"></i> ${dh.tenNguoiDung}
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${not empty dh.tenBan}">
                                                <i class="fas fa-chair"></i> ${dh.tenBan}
                                            </c:when>
                                            <c:otherwise>
                                                <span style="color: #999;">-</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <strong style="color: #c7a17a;">
                                            <fmt:formatNumber value="${dh.tongTien}" pattern="#,##0" />đ
                                        </strong>
                                    </td>
                                    <td>
                                        <fmt:formatDate value="${dh.ngayTao}" pattern="dd/MM/yyyy HH:mm" />
                                    </td>
                                    <td>
                                        <c:set var="statusLower" value="${fn:toLowerCase(dh.trangThai)}" />
                                        <c:choose>
                                            <c:when test="${fn:contains(statusLower, 'chờ') or fn:contains(statusLower, 'xử lý')}">
                                                <span class="status-badge pending">
                                                    <i class="fas fa-clock"></i> ${dh.trangThai}
                                                </span>
                                            </c:when>
                                            <c:when test="${fn:contains(statusLower, 'đang') or fn:contains(statusLower, 'pha')}">
                                                <span class="status-badge processing">
                                                    <i class="fas fa-blender"></i> ${dh.trangThai}
                                                </span>
                                            </c:when>
                                            <c:when test="${fn:contains(statusLower, 'hoàn') or fn:contains(statusLower, 'thành')}">
                                                <span class="status-badge completed">
                                                    <i class="fas fa-check-circle"></i> ${dh.trangThai}
                                                </span>
                                            </c:when>
                                            <c:when test="${fn:contains(statusLower, 'hủy')}">
                                                <span class="status-badge cancelled">
                                                    <i class="fas fa-times-circle"></i> ${dh.trangThai}
                                                </span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="status-badge" style="background: #e0e0e0; color: #666;">
                                                    <i class="fas fa-question-circle"></i> ${dh.trangThai}
                                                </span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

    <script>
        // Auto hide alert after 5 seconds
        setTimeout(function() {
            const alert = document.querySelector('.alert');
            if (alert) {
                alert.style.opacity = '0';
                setTimeout(function() {
                    alert.remove();
                }, 300);
            }
        }, 5000);
    </script>
</body>
</html>