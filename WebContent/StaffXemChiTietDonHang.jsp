<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chi Tiết Đơn Hàng #${donHang.maDonHang}</title>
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
            margin: 0 auto;
            padding: 30px 20px;
        }

        /* Header */
        .page-header {
            background: white;
            padding: 25px 30px;
            border-radius: 15px;
            margin-bottom: 30px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .page-header h1 {
            font-size: 28px;
            color: #0f0d0b;
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .back-btn {
            padding: 10px 20px;
            background: #6c757d;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            display: flex;
            align-items: center;
            gap: 8px;
            font-weight: 600;
            transition: all 0.3s;
        }

        .back-btn:hover {
            background: #5a6268;
            transform: translateY(-2px);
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
            background: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }

        .alert.error {
            background: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }

        .alert.warning {
            background: #fff3cd;
            color: #856404;
            border: 1px solid #ffeaa7;
        }

        /* Main Content */
        .content-wrapper {
            display: grid;
            grid-template-columns: 2fr 1fr;
            gap: 20px;
        }

        .card {
            background: white;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
        }

        .card h2 {
            font-size: 20px;
            color: #0f0d0b;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
            padding-bottom: 15px;
            border-bottom: 2px solid #c7a17a;
        }

        /* Order Info */
        .info-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 20px;
            margin-bottom: 20px;
        }

        .info-item {
            display: flex;
            flex-direction: column;
            gap: 5px;
        }

        .info-label {
            font-size: 12px;
            color: #666;
            font-weight: 600;
            text-transform: uppercase;
        }

        .info-value {
            font-size: 16px;
            color: #333;
            font-weight: 500;
        }

        /* Status Badge */
        .status-badge {
            display: inline-flex;
            align-items: center;
            gap: 5px;
            padding: 8px 15px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: 600;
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

        /* Products Table */
        .products-table {
            width: 100%;
            border-collapse: collapse;
        }

        .products-table thead {
            background: #0f0d0b;
            color: white;
        }

        .products-table th {
            padding: 12px;
            text-align: left;
            font-weight: 600;
        }

        .products-table td {
            padding: 12px;
            border-bottom: 1px solid #eee;
        }

        .products-table tbody tr:hover {
            background: #f9f9f9;
        }

        .products-table tbody tr:last-child td {
            border-bottom: none;
        }

        /* Total */
        .total-section {
            text-align: right;
            padding: 20px 0;
            border-top: 2px solid #0f0d0b;
            margin-top: 10px;
        }

        .total-label {
            font-size: 18px;
            font-weight: 600;
            color: #333;
        }

        .total-value {
            font-size: 28px;
            font-weight: bold;
            color: #c7a17a;
            margin-left: 10px;
        }

        /* Action Buttons */
        .actions-card {
            display: flex;
            flex-direction: column;
            gap: 15px;
        }

        .action-btn {
            width: 100%;
            padding: 15px 20px;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            font-size: 15px;
            font-weight: 600;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            transition: all 0.3s;
        }

        .btn-start {
            background: #28a745;
            color: white;
        }

        .btn-start:hover {
            background: #218838;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(40, 167, 69, 0.3);
        }

        .btn-complete {
            background: #007bff;
            color: white;
        }

        .btn-complete:hover {
            background: #0056b3;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0, 123, 255, 0.3);
        }

        .btn-cancel {
            background: #dc3545;
            color: white;
        }

        .btn-cancel:hover {
            background: #c82333;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(220, 53, 69, 0.3);
        }

        .btn-assign {
            background: #ffc107;
            color: #000;
        }

        .btn-assign:hover {
            background: #e0a800;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(255, 193, 7, 0.3);
        }

        .btn-disabled {
            background: #e9ecef;
            color: #6c757d;
            cursor: not-allowed;
        }

        /* Table Select */
        .select-table {
            padding: 20px;
            background: #f9f9f9;
            border-radius: 10px;
            margin-top: 15px;
        }

        .select-table label {
            display: block;
            font-weight: 600;
            margin-bottom: 10px;
            color: #333;
        }

        .select-table select {
            width: 100%;
            padding: 12px;
            border: 2px solid #ddd;
            border-radius: 8px;
            font-size: 14px;
            background: white;
            cursor: pointer;
        }

        .select-table select:focus {
            outline: none;
            border-color: #c7a17a;
        }

        @media (max-width: 768px) {
            .content-wrapper {
                grid-template-columns: 1fr;
            }

            .info-grid {
                grid-template-columns: 1fr;
            }
        }

        @keyframes slideDown {
            from {
                transform: translateY(-20px);
                opacity: 0;
            }
            to {
                transform: translateY(0);
                opacity: 1;
            }
        }
    </style>
</head>
<body>
    <%@ include file="StaffNavbar.jsp" %>

    <div class="container">
        <!-- Message Alert -->
        <c:if test="${not empty sessionScope.message}">
            <div class="alert ${sessionScope.messageType}">
                <i class="fas fa-${sessionScope.messageType == 'success' ? 'check-circle' : sessionScope.messageType == 'error' ? 'exclamation-circle' : 'exclamation-triangle'}"></i>
                <span>${sessionScope.message}</span>
            </div>
            <c:remove var="message" scope="session"/>
            <c:remove var="messageType" scope="session"/>
        </c:if>

        <!-- Page Header -->
        <div class="page-header">
            <h1>
                <i class="fas fa-receipt"></i>
                Chi Tiết Đơn Hàng #${donHang.maDonHang}
            </h1>
            <a href="StaffQuanLyDonHangController" class="back-btn">
                <i class="fas fa-arrow-left"></i> Quay lại
            </a>
        </div>

        <div class="content-wrapper">
            <!-- Main Content -->
            <div>
                <!-- Order Info Card -->
                <div class="card">
                    <h2><i class="fas fa-info-circle"></i> Thông Tin Đơn Hàng</h2>
                    
                    <div class="info-grid">
                        <div class="info-item">
                            <span class="info-label">Khách hàng</span>
                            <span class="info-value">
                                <i class="fas fa-user"></i> ${donHang.tenNguoiDung}
                            </span>
                        </div>
                        
                        <div class="info-item">
                            <span class="info-label">Bàn</span>
                            <span class="info-value">
                                <c:choose>
                                    <c:when test="${not empty donHang.tenBan}">
                                        <i class="fas fa-chair"></i> ${donHang.tenBan}
                                    </c:when>
                                    <c:otherwise>
                                        <span style="color: #999;">Chưa gán bàn</span>
                                    </c:otherwise>
                                </c:choose>
                            </span>
                        </div>
                        
                        <div class="info-item">
                            <span class="info-label">Trạng thái</span>
                            <span class="info-value">
                                <c:set var="statusLower" value="${fn:toLowerCase(donHang.trangThai)}" />
                                <c:choose>
                                    <c:when test="${fn:contains(statusLower, 'chờ') or fn:contains(statusLower, 'xử lý')}">
                                        <span class="status-badge pending">
                                            <i class="fas fa-clock"></i> ${donHang.trangThai}
                                        </span>
                                    </c:when>
                                    <c:when test="${fn:contains(statusLower, 'đang') or fn:contains(statusLower, 'pha')}">
                                        <span class="status-badge processing">
                                            <i class="fas fa-blender"></i> ${donHang.trangThai}
                                        </span>
                                    </c:when>
                                    <c:when test="${fn:contains(statusLower, 'hoàn') or fn:contains(statusLower, 'thành')}">
                                        <span class="status-badge completed">
                                            <i class="fas fa-check-circle"></i> ${donHang.trangThai}
                                        </span>
                                    </c:when>
                                    <c:when test="${fn:contains(statusLower, 'hủy')}">
                                        <span class="status-badge cancelled">
                                            <i class="fas fa-times-circle"></i> ${donHang.trangThai}
                                        </span>
                                    </c:when>
                                </c:choose>
                            </span>
                        </div>
                        
                        <div class="info-item">
                            <span class="info-label">Ngày tạo</span>
                            <span class="info-value">
                                <i class="fas fa-calendar"></i>
                                <fmt:formatDate value="${donHang.ngayTao}" pattern="dd/MM/yyyy HH:mm" />
                            </span>
                        </div>
                    </div>
                </div>

                <!-- Products Card -->
                <div class="card" style="margin-top: 20px;">
                    <h2><i class="fas fa-coffee"></i> Sản Phẩm</h2>
                    
                    <table class="products-table">
                        <thead>
                            <tr>
                                <th>STT</th>
                                <th>Tên sản phẩm</th>
                                <th style="text-align: center;">Số lượng</th>
                                <th style="text-align: right;">Đơn giá</th>
                                <th style="text-align: right;">Thành tiền</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="ct" items="${dsChiTiet}" varStatus="status">
                                <tr>
                                    <td>${status.index + 1}</td>
                                    <td><strong>${ct.tenSanPham}</strong></td>
                                    <td style="text-align: center;">${ct.soLuong}</td>
                                    <td style="text-align: right;">
                                        <fmt:formatNumber value="${ct.giaTaiThoiDiem}" pattern="#,##0" />đ
                                    </td>
                                    <td style="text-align: right; font-weight: 600; color: #c7a17a;">
                                        <fmt:formatNumber value="${ct.thanhTien}" pattern="#,##0" />đ
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                    
                    <div class="total-section">
                        <span class="total-label">TỔNG CỘNG:</span>
                        <span class="total-value">
                            <fmt:formatNumber value="${donHang.tongTien}" pattern="#,##0" />đ
                        </span>
                    </div>
                </div>
            </div>

            <!-- Actions Sidebar -->
            <div>
                <div class="card actions-card">
                    <h2><i class="fas fa-tasks"></i> Thao Tác</h2>
                    
                    <c:set var="statusLower" value="${fn:toLowerCase(donHang.trangThai)}" />
                    
                    <!-- Nếu trạng thái là CHỜ XỬ LÝ / ĐANG XỬ LÝ -->
                    <c:if test="${fn:contains(statusLower, 'chờ') or fn:contains(statusLower, 'xử lý')}">
                        <form method="post" action="StaffXemChiTietDonHangController">
                            <input type="hidden" name="action" value="updateStatus">
                            <input type="hidden" name="maDonHang" value="${donHang.maDonHang}">
                            <input type="hidden" name="trangThaiMoi" value="ĐANG PHA CHẾ">
                            <button type="submit" class="action-btn btn-start">
                                <i class="fas fa-play"></i> Bắt Đầu Pha Chế
                            </button>
                        </form>
                        
                        <form method="post" action="StaffXemChiTietDonHangController" onsubmit="return confirm('Bạn có chắc muốn hủy đơn hàng này?')">
                            <input type="hidden" name="action" value="updateStatus">
                            <input type="hidden" name="maDonHang" value="${donHang.maDonHang}">
                            <input type="hidden" name="trangThaiMoi" value="HỦY">
                            <button type="submit" class="action-btn btn-cancel">
                                <i class="fas fa-times"></i> Hủy Đơn Hàng
                            </button>
                        </form>
                    </c:if>
                    
                    <!-- Nếu trạng thái là ĐANG PHA CHẾ -->
                    <c:if test="${fn:contains(statusLower, 'đang') and fn:contains(statusLower, 'pha')}">
                        <!-- Gán bàn nếu chưa có -->
                        <c:if test="${empty donHang.tenBan}">
                            <div class="select-table">
                                <form method="post" action="StaffXemChiTietDonHangController">
                                    <input type="hidden" name="action" value="ganBan">
                                    <input type="hidden" name="maDonHang" value="${donHang.maDonHang}">
                                    
                                    <label><i class="fas fa-chair"></i> Chọn bàn:</label>
                                    <select name="maBan" required>
                                        <option value="">-- Chọn bàn --</option>
                                        <c:forEach var="ban" items="${dsBanTrong}">
                                            <option value="${ban.maBan}">${ban.tenBan} - ${ban.trangThai}</option>
                                        </c:forEach>
                                    </select>
                                    
                                    <button type="submit" class="action-btn btn-assign" style="margin-top: 10px;">
                                        <i class="fas fa-check"></i> Gán Bàn
                                    </button>
                                </form>
                            </div>
                        </c:if>
                        
                        <!-- Nút hoàn thành -->
                        <form method="post" action="StaffXemChiTietDonHangController">
                            <input type="hidden" name="action" value="updateStatus">
                            <input type="hidden" name="maDonHang" value="${donHang.maDonHang}">
                            <input type="hidden" name="trangThaiMoi" value="HOÀN THÀNH">
                            <button type="submit" class="action-btn btn-complete">
                                <i class="fas fa-check-circle"></i> Hoàn Thành
                            </button>
                        </form>
                    </c:if>
                    
                    <!-- Nếu trạng thái là HOÀN THÀNH hoặc HỦY -->
                    <c:if test="${fn:contains(statusLower, 'hoàn') or fn:contains(statusLower, 'thành') or fn:contains(statusLower, 'hủy')}">
                        <button class="action-btn btn-disabled" disabled>
                            <i class="fas fa-lock"></i> Đơn Hàng Đã Kết Thúc
                        </button>
                        
                        <c:if test="${fn:contains(statusLower, 'hoàn') or fn:contains(statusLower, 'thành')}">
                            <a href="StaffQuanLyHoaDonController" class="action-btn btn-start" style="text-decoration: none;">
                                <i class="fas fa-file-invoice"></i> Xem Hóa Đơn
                            </a>
                        </c:if>
                    </c:if>
                </div>
            </div>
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
