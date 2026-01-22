<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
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

        /* Header */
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

        /* Filter Tabs */
        .filter-tabs {
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            margin-bottom: 30px;
            display: flex;
            gap: 15px;
            flex-wrap: wrap;
        }

        .filter-tab {
            padding: 12px 25px;
            border: 2px solid #ddd;
            border-radius: 25px;
            background: white;
            color: #666;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 8px;
            cursor: pointer;
        }

        .filter-tab:hover {
            border-color: #c7a17a;
            color: #c7a17a;
            transform: translateY(-2px);
        }

        .filter-tab.active {
            background: #c7a17a;
            border-color: #c7a17a;
            color: white;
        }

        .filter-tab .badge {
            background: rgba(0, 0, 0, 0.1);
            padding: 2px 8px;
            border-radius: 10px;
            font-size: 12px;
            font-weight: 700;
        }

        .filter-tab.active .badge {
            background: rgba(255, 255, 255, 0.3);
        }

        /* Section Title */
        .section-title {
            font-size: 20px;
            font-weight: 600;
            color: #333;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 3px solid #c7a17a;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        /* Orders Table */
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

        .status-badge.cho-xu-ly {
            background: #fff3cd;
            color: #856404;
        }

        .status-badge.dang-pha-che {
            background: #cfe2ff;
            color: #084298;
        }

        .status-badge.hoan-thanh {
            background: #d1e7dd;
            color: #0f5132;
        }

        .status-badge.huy {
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

        .action-btn.primary {
            background: #c7a17a;
            color: white;
        }

        .action-btn.primary:hover {
            background: #b8926b;
            transform: translateY(-2px);
        }

        .action-btn.success {
            background: #28a745;
            color: white;
        }

        .action-btn.success:hover {
            background: #218838;
        }

        .action-btn.danger {
            background: #dc3545;
            color: white;
        }

        .action-btn.danger:hover {
            background: #c82333;
        }

        .action-btn.secondary {
            background: #6c757d;
            color: white;
        }

        .action-btn.secondary:hover {
            background: #5a6268;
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

        /* Message Alert */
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

        /* Responsive */
        @media (max-width: 768px) {
            .orders-table {
                font-size: 14px;
            }

            .orders-table th,
            .orders-table td {
                padding: 10px;
            }

            .filter-tabs {
                ử lý đơn hàng chờ xử lý và đang pha chế</p>
        </div>

        <!-- Filter Tabs -->
        <div class="filter-tabs">
            <div class="filter-tab active" onclick="showTab('cho-xu-ly')">
                <i class="fas fa-clock"></i>
                <span>Chờ xử lý</span>
                <span class="badge">${countChoXuLy}</span>
            </div>
            <div class="filter-tab" onclick="showTab('dang-pha-che')">
                <i class="fas fa-blender"></i>
                <span>Đang pha chế</span>
                <span class="badge">${countDangPhaChe}</span>
            </div>
        </div>

        <!-- Đơn hàng chờ xử lý -->
        <div class="orders-container" id="cho-xu-ly-section">
            <h2 class="section-title">
                <i class="fas fa-clock"></i>
                Đơn Hàng Chờ Xử Lý (${countChoXuLy})
            </h2>
            <c:choose>
                <c:when test="${empty dsChoXuLy}">
                    <div class="empty-state">
                        <i class="fas fa-inbox"></i>
                        <h3>Không có đơn hàng chờ xử lý</h3>
                    </div>
                </c:when>
                <c:otherwise>
                    <table class="orders-table">
                        <thead>
                            <tr>
                                <th>Mã ĐH</th>
                                <th>Khách hàng</th>
                                <th>Tổng tiền</th>
                                <th>Ngày tạo</th>
                                <th>Trạng thái</th>
                                <th>Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="dh" items="${dsChoXuLy}">
                                <tr>
                                    <td><strong>#${dh.maDonHang}</strong></td>
                                    <td>
                                        <i class="fas fa-user"></i> ${dh.tenNguoiDung}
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
                                        <span class="status-badge cho-xu-ly">Chờ xử lý</span>
                                    </td>
                                    <td>
                                        <button class="action-btn success" onclick="updateStatus(${dh.maDonHang}, 'Đang pha chế')">
                                            <i class="fas fa-play"></i> Pha chế
                                        </button>
                                        <button class="action-btn danger" onclick="updateStatus(${dh.maDonHang}, 'Hủy')">
                                            <i class="fas fa-times"></i> Hủy
                                        </button>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:otherwise>
            </c:choose>
        </div>

        <!-- Đơn hàng đang pha chế -->
        <div class="orders-container" id="dang-pha-che-section" style="display: none; margin-top: 30px;">
            <h2 class="section-title">
                <i class="fas fa-blender"></i>
                Đơn Hàng Đang Pha Chế (${countDangPhaChe})
            </h2>
            <c:choose>
                <c:when test="${empty dsDangPhaChe}">
                    <div class="empty-state">
                        <i class="fas fa-inbox"></i>
                        <h3>Không có đơn hàng đang pha chế</h3>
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
                                                <i class="fas fa-chair"></i> ${dh.tenBan}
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
                                        <span class="status-badge dang-pha-che">Đang pha chế</span>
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
    <form id="updateStatusForm" action="QuanLyDonHangController" method="post" style="display: none;">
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
            <form action="QuanLyDonHangController" method="post">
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
        // Show/hide tabs
        function showTab(tab) {
            const tabs = document.querySelectorAll('.filter-tab');
            tabs.forEach(t => t.classList.remove('active'));
            
            if (tab === 'cho-xu-ly') {
                document.getElementById('cho-xu-ly-section').style.display = 'block';
                document.getElementById('dang-pha-che-section').style.display = 'none';
                tabs[0].classList.add('active');
            } else {
                document.getElementById('cho-xu-ly-section').style.display = 'none';
                document.getElementById('dang-pha-che-section').style.display = 'block';
                tabs[1].classList.add('active');
            }
        }

        // Update status
        function updateStatus(maDonHang, trangThai) {
            if (confirm('Bạn có chắc muốn cập nhật trạng thái đơn hàng này?')) {
                document.getElementById('updateMaDonHang').value = maDonHang;
                document.getElementById('updateTrangThai').value = trangThai;
                document.getElementById('updateStatusForm').submit();
            }
        }

        // Assign table modal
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
                closeAssignTablv>
                
                <div class="modal-footer">
                    <button type="button" class="action-btn secondary" onclick="closeModal()">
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
        function openUpdateModal(maDonHang, trangThaiHienTai) {
            document.getElementById('modalMaDonHang').value = maDonHang;
            document.getElementById('modalTrangThai').value = trangThaiHienTai;
            document.getElementById('updateModal').classList.add('active');
        }

        function closeModal() {
            document.getElementById('updateModal').classList.remove('active');
        }

        // Close modal when clicking outside
        document.getElementById('updateModal').addEventListener('click', function(e) {
            if (e.target === this) {
                closeModal();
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
