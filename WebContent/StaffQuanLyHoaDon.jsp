<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản Lý Hóa Đơn - Coffee Shop</title>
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
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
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

        .stats-card.count {
            background: linear-gradient(135deg, #c7a17a 0%, #b8926b 100%);
            color: white;
        }

        .stats-card.current {
            background: linear-gradient(135deg, #17a2b8 0%, #138496 100%);
            color: white;
        }

        .stats-card i {
            font-size: 40px;
            opacity: 0.9;
        }

        .stats-info h3 {
            font-size: 14px;
            margin-bottom: 8px;
            opacity: 0.9;
        }

        .stats-info .number {
            font-size: 28px;
            font-weight: 700;
        }

        /* Filter Section */
        .filter-section {
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            margin-bottom: 30px;
        }

        .filter-title {
            font-size: 18px;
            font-weight: 600;
            color: #333;
            margin-bottom: 15px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .filter-form {
            display: flex;
            gap: 15px;
            flex-wrap: wrap;
            align-items: flex-end;
        }

        .form-group {
            flex: 1;
            min-width: 200px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #333;
            font-size: 14px;
        }

        .form-group input {
            width: 100%;
            padding: 10px;
            border: 2px solid #ddd;
            border-radius: 5px;
            font-size: 14px;
        }

        .btn {
            padding: 10px 25px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 600;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .btn.primary {
            background: #c7a17a;
            color: white;
        }

        .btn.primary:hover {
            background: #b8926b;
            transform: translateY(-2px);
        }

        .btn.secondary {
            background: #6c757d;
            color: white;
        }

        .btn.secondary:hover {
            background: #5a6268;
        }

        /* Invoices Container */
        .invoices-container {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }

        .invoices-table {
            width: 100%;
            border-collapse: collapse;
        }

        .invoices-table thead {
            background: #f8f9fa;
        }

        .invoices-table th {
            padding: 15px;
            text-align: left;
            font-weight: 600;
            color: #333;
            border-bottom: 2px solid #dee2e6;
        }

        .invoices-table td {
            padding: 15px;
            border-bottom: 1px solid #dee2e6;
            color: #666;
        }

        .invoices-table tbody tr:hover {
            background: #f8f9fa;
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

        .action-btn.view {
            background: #17a2b8;
            color: white;
        }

        .action-btn.view:hover {
            background: #138496;
        }

        .action-btn.print {
            background: #28a745;
            color: white;
        }

        .action-btn.print:hover {
            background: #218838;
        }

        .action-btn.delete {
            background: #dc3545;
            color: white;
        }

        .action-btn.delete:hover {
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
            .stats-grid {
                grid-template-columns: 1fr;
            }

            .filter-form {
                flex-direction: column;
            }

            .form-group {
                width: 100%;
            }

            .invoices-table {
                font-size: 14px;
            }

            .invoices-table th,
            .invoices-table td {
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
            <h1><i class="fas fa-file-invoice-dollar"></i> Quản Lý Hóa Đơn</h1>
            <p>Xem và quản lý tất cả hóa đơn trong hệ thống</p>
        </div>

        <!-- Stats Grid -->
        <div class="stats-grid">
            <div class="stats-card count">
                <i class="fas fa-receipt"></i>
                <div class="stats-info">
                    <h3>Số Lượng Hóa Đơn</h3>
                    <div class="number">${soLuongHoaDon}</div>
                </div>
            </div>

            <div class="stats-card current">
                <i class="fas fa-chart-line"></i>
                <div class="stats-info">
                    <h3>Doanh Thu Hiện Tại</h3>
                    <div class="number">
                        <fmt:formatNumber value="${tongDoanhThuHienTai}" pattern="#,##0" />đ
                    </div>
                </div>
            </div>
        </div>

        <!-- Filter Section -->
        <div class="filter-section">
            <div class="filter-title">
                <i class="fas fa-filter"></i>
                Lọc Hóa Đơn Theo Ngày
            </div>
            <form action="StaffQuanLyHoaDonController" method="get" class="filter-form">
                <div class="form-group">
                    <label>Từ ngày:</label>
                    <input type="date" name="tuNgay" value="${tuNgay}" required>
                </div>
                <div class="form-group">
                    <label>Đến ngày:</label>
                    <input type="date" name="denNgay" value="${denNgay}" required>
                </div>
                <button type="submit" class="btn primary">
                    <i class="fas fa-search"></i> Lọc
                </button>
                <a href="StaffQuanLyHoaDonController" class="btn secondary">
                    <i class="fas fa-redo"></i> Đặt lại
                </a>
            </form>
        </div>

        <!-- Invoices Table -->
        <div class="invoices-container">
            <c:choose>
                <c:when test="${empty dsHoaDon}">
                    <div class="empty-state">
                        <i class="fas fa-file-invoice"></i>
                        <h3>Không có hóa đơn nào</h3>
                        <p>Chưa có hóa đơn trong hệ thống</p>
                    </div>
                </c:when>
                <c:otherwise>
                    <table class="invoices-table">
                        <thead>
                            <tr>
                                <th>Mã HĐ</th>
                                <th>Mã ĐH</th>
                                <th>Khách hàng</th>
                                <th>Bàn</th>
                                <th>Tổng tiền</th>
                                <th>Ngày tạo</th>
                                <th>Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="hd" items="${dsHoaDon}">
                                <tr>
                                    <td><strong>#${hd.maHoaDon}</strong></td>
                                    <td>#${hd.maDonHang}</td>
                                    <td>
                                        <i class="fas fa-user"></i> ${hd.tenKhachHang}
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${not empty hd.tenBan}">
                                                <i class="fas fa-chair"></i> ${hd.tenBan}
                                            </c:when>
                                            <c:otherwise>
                                                <span style="color: #999;">Mang về</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <strong style="color: #28a745;">
                                            <fmt:formatNumber value="${hd.tongTien}" pattern="#,##0" />đ
                                        </strong>
                                    </td>
                                    <td>
                                        <fmt:formatDate value="${hd.ngayTao}" pattern="dd/MM/yyyy HH:mm" />
                                    </td>
                                    <td>
                                        <a href="StaffChiTietHoaDonController?maHoaDon=${hd.maHoaDon}" class="action-btn view">
                                            <i class="fas fa-eye"></i> Xem
                                        </a>
                                        <button class="action-btn print" onclick="printInvoice(${hd.maHoaDon})">
                                            <i class="fas fa-print"></i> In
                                        </button>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

    <!-- Delete Form (Hidden) -->
    <form id="deleteForm" action="StaffQuanLyHoaDonController" method="post" style="display: none;">
        <input type="hidden" name="action" value="delete">
        <input type="hidden" name="maHoaDon" id="deleteMaHoaDon">
    </form>

    <script>
        function viewInvoice(maHoaDon) {
            // TODO: Implement view invoice detail
            alert('Xem chi tiết hóa đơn #' + maHoaDon);
        }

        function printInvoice(maHoaDon) {
            // TODO: Implement print invoice
            alert('In hóa đơn #' + maHoaDon);
        }

        function deleteInvoice(maHoaDon) {
            if (confirm('Bạn có chắc muốn xóa hóa đơn này?\nLưu ý: Chỉ xóa hóa đơn khi cần thiết!')) {
                document.getElementById('deleteMaHoaDon').value = maHoaDon;
                document.getElementById('deleteForm').submit();
            }
        }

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