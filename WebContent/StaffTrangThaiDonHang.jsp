<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đơn Hàng Đang Pha Chế - Coffee Shop</title>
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

        /* Stats Card */
        .stats-card {
            background: linear-gradient(135deg, #17a2b8 0%, #138496 100%);
            padding: 25px;
            border-radius: 10px;
            color: white;
            margin-bottom: 30px;
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .stats-card i {
            font-size: 48px;
            opacity: 0.9;
        }

        .stats-card .stats-info h2 {
            font-size: 36px;
            margin-bottom: 5px;
        }

        .stats-card .stats-info p {
            font-size: 16px;
            opacity: 0.9;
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
            background: #cfe2ff;
            color: #084298;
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

        .action-btn.primary {
            background: #c7a17a;
            color: white;
        }

        .action-btn.primary:hover {
            background: #b8926b;
            transform: translateY(-2px);
        }

        .action-btn.info {
            background: #17a2b8;
            color: white;
        }

        .action-btn.info:hover {
            background: #138496;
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

        /* Modal */
        .modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.5);
            z-index: 9999;
            align-items: center;
            justify-content: center;
        }

        .modal.active {
            display: flex;
        }

        .modal-content {
            background: white;
            padding: 30px;
            border-radius: 10px;
            max-width: 500px;
            width: 90%;
            animation: modalFadeIn 0.3s ease;
        }

        @keyframes modalFadeIn {
            from {
                opacity: 0;
                transform: scale(0.9);
            }
            to {
                opacity: 1;
                transform: scale(1);
            }
        }

        .modal-header {
            margin-bottom: 20px;
        }

        .modal-header h2 {
            color: #333;
            font-size: 22px;
        }

        .modal-body {
            margin-bottom: 25px;
        }

        .form-group {
            margin-bottom: 15px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #333;
        }

        .form-group select {
            width: 100%;
            padding: 10px;
            border: 2px solid #ddd;
            border-radius: 5px;
            font-size: 14px;
        }

        .modal-footer {
            display: flex;
            gap: 10px;
            justify-content: flex-end;
        }

        .action-btn.secondary {
            background: #6c757d;
            color: white;
        }

        .action-btn.secondary:hover {
            background: #5a6268;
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
            <h1><i class="fas fa-blender"></i> Đơn Hàng Đang Pha Chế</h1>
            <p>Theo dõi và hoàn thành các đơn hàng đang được xử lý</p>
        </div>

        <!-- Stats Card -->
        <div class="stats-card">
            <i class="fas fa-spinner fa-spin"></i>
            <div class="stats-info">
                <h2>${countDangPhaChe}</h2>
                <p>Đơn hàng đang pha chế</p>
            </div>
        </div>

        <!-- Orders Table -->
        <div class="orders-container">
            <c:choose>
                <c:when test="${empty dsDangPhaChe}">
                    <div class="empty-state">
                        <i class="fas fa-mug-hot"></i>
                        <h3>Không có đơn hàng đang pha chế</h3>
                        <p>Hãy bắt đầu xử lý đơn hàng mới</p>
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
                                <th>Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="dh" items="${dsDangPhaChe}">
                                <tr>
                                    <td><strong>#${dh.maDonHang}</strong></td>
                                    <td>
                                        <i class="fas fa-user"></i> ${dh.tenNguoiDung}
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${not empty dh.tenBan}">
                                                <i class="fas fa-chair"></i> <strong>${dh.tenBan}</strong>
                                            </c:when>
                                            <c:otherwise>
                                                <button class="action-btn info" onclick="openAssignTableModal(${dh.maDonHang})">
                                                    <i class="fas fa-plus"></i> Gán bàn
                                                </button>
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
                                        <span class="status-badge">Đang pha chế</span>
                                    </td>
                                    <td>
                                        <button class="action-btn primary" onclick="updateStatus(${dh.maDonHang}, 'Hoàn thành')">
                                            <i class="fas fa-check"></i> Hoàn thành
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

    <!-- Update Status Form (Hidden) -->
    <form id="updateStatusForm" action="StaffTrangThaiDonHangController" method="post" style="display: none;">
        <input type="hidden" name="action" value="updateStatus">
        <input type="hidden" name="maDonHang" id="updateMaDonHang">
        <input type="hidden" name="trangThaiMoi" id="updateTrangThai">
    </form>

    <!-- Assign Table Modal -->
    <div class="modal" id="assignTableModal">
        <div class="modal-content">
            <div class="modal-header">
                <h2><i class="fas fa-chair"></i> Gán Bàn Cho Đơn Hàng</h2>
            </div>
            <form action="StaffTrangThaiDonHangController" method="post">
                <input type="hidden" name="action" value="assignTable">
                <input type="hidden" name="maDonHang" id="assignMaDonHang">
                
                <div class="modal-body">
                    <div class="form-group">
                        <label>Chọn bàn:</label>
                        <select name="maBan" id="assignMaBan" required>
                            <option value="">-- Chọn bàn --</option>
                            <c:forEach var="ban" items="${dsBan}">
                                <option value="${ban[0]}">
                                    ${ban[1]} - ${ban[2]}
                                </option>
                            </c:forEach>
                        </select>
                    </div>
                </div>
                
                <div class="modal-footer">
                    <button type="button" class="action-btn secondary" onclick="closeAssignTableModal()">
                        <i class="fas fa-times"></i> Hủy
                    </button>
                    <button type="submit" class="action-btn primary">
                        <i class="fas fa-check"></i> Xác nhận
                    </button>
                </div>
            </form>
        </div>
    </div>

    <script>
        function updateStatus(maDonHang, trangThai) {
            if (confirm('Bạn có chắc muốn hoàn thành đơn hàng này?')) {
                document.getElementById('updateMaDonHang').value = maDonHang;
                document.getElementById('updateTrangThai').value = trangThai;
                document.getElementById('updateStatusForm').submit();
            }
        }

        function openAssignTableModal(maDonHang) {
            document.getElementById('assignMaDonHang').value = maDonHang;
            document.getElementById('assignTableModal').classList.add('active');
        }

        function closeAssignTableModal() {
            document.getElementById('assignTableModal').classList.remove('active');
        }

        // Close modal when clicking outside
        document.getElementById('assignTableModal').addEventListener('click', function(e) {
            if (e.target === this) {
                closeAssignTableModal();
            }
        });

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
