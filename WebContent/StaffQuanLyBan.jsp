<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản Lý Bàn - Coffee Shop</title>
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
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .page-header h1 {
            color: #333;
            font-size: 28px;
        }

        .add-btn {
            padding: 12px 25px;
            background: #c7a17a;
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 15px;
            font-weight: 600;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .add-btn:hover {
            background: #b8926b;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(199, 161, 122, 0.3);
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

        .stats-card.total {
            background: linear-gradient(135deg, #c7a17a 0%, #b8926b 100%);
            color: white;
        }

        .stats-card.available {
            background: linear-gradient(135deg, #28a745 0%, #218838 100%);
            color: white;
        }

        .stats-card.occupied {
            background: linear-gradient(135deg, #dc3545 0%, #c82333 100%);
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

        /* Tables Grid */
        .tables-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }

        .table-card {
            background: white;
            border-radius: 10px;
            padding: 25px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .table-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 5px;
            background: linear-gradient(90deg, #c7a17a, #b8926b);
        }

        .table-card.available::before {
            background: linear-gradient(90deg, #28a745, #218838);
        }

        .table-card.occupied::before {
            background: linear-gradient(90deg, #dc3545, #c82333);
        }

        .table-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.15);
        }

        .table-icon {
            font-size: 48px;
            text-align: center;
            margin-bottom: 15px;
        }

        .table-icon.available {
            color: #28a745;
        }

        .table-icon.occupied {
            color: #dc3545;
        }

        .table-name {
            font-size: 20px;
            font-weight: 700;
            color: #333;
            text-align: center;
            margin-bottom: 10px;
        }

        .table-status {
            text-align: center;
            padding: 8px;
            border-radius: 20px;
            font-weight: 600;
            font-size: 14px;
            margin-bottom: 15px;
        }

        .table-status.available {
            background: #d1e7dd;
            color: #0f5132;
        }

        .table-status.occupied {
            background: #f8d7da;
            color: #842029;
        }

        .table-actions {
            display: flex;
            gap: 8px;
            justify-content: center;
        }

        .action-btn {
            padding: 8px 15px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 13px;
            font-weight: 600;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 5px;
        }

        .action-btn.edit {
            background: #17a2b8;
            color: white;
        }

        .action-btn.edit:hover {
            background: #138496;
        }

        .action-btn.delete {
            background: #dc3545;
            color: white;
        }

        .action-btn.delete:hover {
            background: #c82333;
        }

        .action-btn.toggle {
            background: #ffc107;
            color: #000;
        }

        .action-btn.toggle:hover {
            background: #e0a800;
        }

        /* Modal */
        .modal {
            display: none;
            position: fixed;
            z-index: 1000;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.5);
            animation: fadeIn 0.3s ease;
        }

        .modal.show {
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .modal-content {
            background: white;
            border-radius: 10px;
            width: 90%;
            max-width: 500px;
            animation: slideUp 0.3s ease;
        }

        .modal-header {
            padding: 20px 25px;
            border-bottom: 2px solid #dee2e6;
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: linear-gradient(135deg, #c7a17a 0%, #b8926b 100%);
            color: white;
            border-radius: 10px 10px 0 0;
        }

        .modal-header h2 {
            margin: 0;
            font-size: 22px;
        }

        .modal-close {
            background: none;
            border: none;
            color: white;
            font-size: 28px;
            cursor: pointer;
            padding: 0;
            width: 35px;
            height: 35px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 50%;
            transition: all 0.3s ease;
        }

        .modal-close:hover {
            background: rgba(255, 255, 255, 0.2);
        }

        .modal-body {
            padding: 25px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #333;
        }

        .form-group input,
        .form-group select {
            width: 100%;
            padding: 12px;
            border: 2px solid #ddd;
            border-radius: 5px;
            font-size: 15px;
        }

        .form-group input:focus,
        .form-group select:focus {
            outline: none;
            border-color: #c7a17a;
        }

        .modal-footer {
            padding: 20px 25px;
            border-top: 1px solid #dee2e6;
            display: flex;
            gap: 10px;
            justify-content: flex-end;
        }

        .btn {
            padding: 10px 25px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 600;
            transition: all 0.3s ease;
        }

        .btn.primary {
            background: #c7a17a;
            color: white;
        }

        .btn.primary:hover {
            background: #b8926b;
        }

        .btn.secondary {
            background: #6c757d;
            color: white;
        }

        .btn.secondary:hover {
            background: #5a6268;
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

        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }

        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(50px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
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
            .page-header {
                flex-direction: column;
                gap: 15px;
                text-align: center;
            }

            .stats-grid {
                grid-template-columns: 1fr;
            }

            .tables-grid {
                grid-template-columns: repeat(auto-fill, minmax(200px, 1fr));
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
            <h1><i class="fas fa-chair"></i> Quản Lý Bàn</h1>
            <button class="add-btn" onclick="openAddModal()">
                <i class="fas fa-plus"></i> Thêm Bàn Mới
            </button>
        </div>

        <!-- Stats Grid -->
        <div class="stats-grid">
            <div class="stats-card total">
                <i class="fas fa-chair"></i>
                <div class="stats-info">
                    <h3>Tổng Số Bàn</h3>
                    <div class="number">${tongSoBan}</div>
                </div>
            </div>

            <div class="stats-card available">
                <i class="fas fa-check-circle"></i>
                <div class="stats-info">
                    <h3>Bàn Trống</h3>
                    <div class="number">${soBanTrong}</div>
                </div>
            </div>

            <div class="stats-card occupied">
                <i class="fas fa-users"></i>
                <div class="stats-info">
                    <h3>Bàn Đang Dùng</h3>
                    <div class="number">${soBanDangDung}</div>
                </div>
            </div>
        </div>

        <!-- Tables Grid -->
        <div class="tables-grid">
            <c:forEach var="ban" items="${dsBan}">
                <div class="table-card ${ban.trangThai == 'Trống' ? 'available' : 'occupied'}">
                    <div class="table-icon ${ban.trangThai == 'Trống' ? 'available' : 'occupied'}">
                        <i class="fas fa-chair"></i>
                    </div>
                    <div class="table-name">${ban.tenBan}</div>
                    <div class="table-status ${ban.trangThai == 'Trống' ? 'available' : 'occupied'}">
                        <i class="fas fa-${ban.trangThai == 'Trống' ? 'check' : 'user'}"></i>
                        ${ban.trangThai}
                    </div>
                    <div class="table-actions">
                        <button class="action-btn edit" onclick="openEditModal(${ban.maBan}, '${ban.tenBan}', '${ban.trangThai}')">
                            <i class="fas fa-edit"></i>
                        </button>
                        <button class="action-btn toggle" onclick="toggleStatus(${ban.maBan}, '${ban.trangThai}')">
                            <i class="fas fa-sync"></i>
                        </button>
                        <button class="action-btn delete" onclick="deleteBan(${ban.maBan}, '${ban.tenBan}')">
                            <i class="fas fa-trash"></i>
                        </button>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>

    <!-- Add/Edit Modal -->
    <div id="banModal" class="modal">
        <div class="modal-content">
            <div class="modal-header">
                <h2 id="modalTitle"><i class="fas fa-plus"></i> Thêm Bàn Mới</h2>
                <button class="modal-close" onclick="closeModal()">&times;</button>
            </div>
            <form id="banForm" action="StaffQuanLyBanController" method="post">
                <div class="modal-body">
                    <input type="hidden" name="action" id="formAction" value="add">
                    <input type="hidden" name="maBan" id="maBan">
                    
                    <div class="form-group">
                        <label for="tenBan">Tên Bàn <span style="color: red;">*</span></label>
                        <input type="text" id="tenBan" name="tenBan" placeholder="VD: Bàn 1, Bàn VIP, ..." required>
                    </div>
                    
                    <div class="form-group">
                        <label for="trangThai">Trạng Thái <span style="color: red;">*</span></label>
                        <select id="trangThai" name="trangThai" required>
                            <option value="Trống">Trống</option>
                            <option value="Đang dùng">Đang dùng</option>
                        </select>
                    </div>
                </div>
                
                <div class="modal-footer">
                    <button type="button" class="btn secondary" onclick="closeModal()">
                        <i class="fas fa-times"></i> Hủy
                    </button>
                    <button type="submit" class="btn primary">
                        <i class="fas fa-save"></i> Lưu
                    </button>
                </div>
            </form>
        </div>
    </div>

    <!-- Delete Form (Hidden) -->
    <form id="deleteForm" action="StaffQuanLyBanController" method="post" style="display: none;">
        <input type="hidden" name="action" value="delete">
        <input type="hidden" name="maBan" id="deleteMaBan">
    </form>

    <!-- Toggle Status Form (Hidden) -->
    <form id="toggleForm" action="StaffQuanLyBanController" method="post" style="display: none;">
        <input type="hidden" name="action" value="updateStatus">
        <input type="hidden" name="maBan" id="toggleMaBan">
        <input type="hidden" name="trangThai" id="toggleTrangThai">
    </form>

    <script>
        function openAddModal() {
            document.getElementById('modalTitle').innerHTML = '<i class="fas fa-plus"></i> Thêm Bàn Mới';
            document.getElementById('formAction').value = 'add';
            document.getElementById('maBan').value = '';
            document.getElementById('tenBan').value = '';
            document.getElementById('trangThai').value = 'Trống';
            document.getElementById('banModal').classList.add('show');
        }

        function openEditModal(maBan, tenBan, trangThai) {
            document.getElementById('modalTitle').innerHTML = '<i class="fas fa-edit"></i> Chỉnh Sửa Bàn';
            document.getElementById('formAction').value = 'edit';
            document.getElementById('maBan').value = maBan;
            document.getElementById('tenBan').value = tenBan;
            document.getElementById('trangThai').value = trangThai;
            document.getElementById('banModal').classList.add('show');
        }

        function closeModal() {
            document.getElementById('banModal').classList.remove('show');
        }

        function deleteBan(maBan, tenBan) {
            if (confirm('Bạn có chắc muốn xóa ' + tenBan + '?\nLưu ý: Không thể xóa bàn đang có đơn hàng!')) {
                document.getElementById('deleteMaBan').value = maBan;
                document.getElementById('deleteForm').submit();
            }
        }

        function toggleStatus(maBan, currentStatus) {
            const newStatus = currentStatus === 'Trống' ? 'Đang dùng' : 'Trống';
            if (confirm('Chuyển trạng thái bàn sang "' + newStatus + '"?')) {
                document.getElementById('toggleMaBan').value = maBan;
                document.getElementById('toggleTrangThai').value = newStatus;
                document.getElementById('toggleForm').submit();
            }
        }

        // Đóng modal khi click bên ngoài
        window.onclick = function(event) {
            const modal = document.getElementById('banModal');
            if (event.target == modal) {
                closeModal();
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