<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="Modal.NguoiDung" %>
<%@ page import="Modal.NguyenLieu" %>
<%@ page import="java.util.ArrayList" %>
<%
    NguoiDung nguoiDung = (NguoiDung) session.getAttribute("nguoiDung");
    if (nguoiDung == null || nguoiDung.getMaVaiTro() != 1) {
        response.sendRedirect("DangNhapController");
        return;
    }
    
    @SuppressWarnings("unchecked")
    ArrayList<NguyenLieu> danhSachNguyenLieu = (ArrayList<NguyenLieu>) request.getAttribute("danhSachNguyenLieu");
    
    NguyenLieu nguyenLieuCanSua = (NguyenLieu) request.getAttribute("nguyenLieuCanSua");
    String action = (String) request.getAttribute("action");
    
    String message = (String) session.getAttribute("message");
    String messageType = (String) session.getAttribute("messageType");
    
    // Clear message after display
    session.removeAttribute("message");
    session.removeAttribute("messageType");
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản Lý Kho - Coffee Shop</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body {
            background: white;
            min-height: 100vh;
            padding-top: 0;
            margin: 0;
        }
        .main-container {
            background: white;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
            margin-top: 0;
            padding: 30px;
            margin-bottom: 30px;
        }
        .page-header {
            border-bottom: 3px solid #667eea;
            padding-bottom: 15px;
            margin-bottom: 30px;
        }
        .page-header h2 {
            color: #643403;
            font-weight: 700;
        }
        .btn-add {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            color: white;
            padding: 10px 25px;
            font-weight: 600;
            transition: all 0.3s;
        }
        .btn-add:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
            color: white;
        }
        .table-responsive {
            border-radius: 10px;
            overflow: hidden;
        }
        .table thead {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        .table tbody tr {
            transition: all 0.3s;
        }
        .table tbody tr:hover {
            background-color: #f8f9fa;
            transform: scale(1.01);
        }
        .low-stock {
            color: #dc3545;
            font-weight: bold;
        }
        .normal-stock {
            color: #28a745;
            font-weight: bold;
        }
        .modal-content {
            border-radius: 15px;
            border: none;
        }
        .modal-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 15px 15px 0 0;
        }
        .form-label {
            font-weight: 600;
            color: #495057;
        }
        .form-control:focus {
            border-color: #667eea;
            box-shadow: 0 0 0 0.2rem rgba(102, 126, 234, 0.25);
        }
        .btn-action {
            margin: 0 3px;
            padding: 8px 15px;
            font-size: 0.85rem;
            border-radius: 5px;
            transition: all 0.3s;
        }
        .btn-action:hover {
            transform: translateY(-2px);
        }
        .alert-warning-custom {
            background-color: #fff3cd;
            border-left: 4px solid #ffc107;
            padding: 12px;
            margin-bottom: 20px;
            border-radius: 5px;
        }
    </style>
</head>
<body>
    <!-- Include Admin Navbar -->
    <jsp:include page="AdminNavbar.jsp" />
    
    <div class="container mt-4">
        <div class="main-container">
            <div class="page-header d-flex justify-content-between align-items-center">
                <div>
                    <h2><i class="fas fa-warehouse me-2"></i>Quản Lý Kho Nguyên Liệu</h2>
                    <p class="text-muted mb-0">Quản lý nguyên liệu cho quán</p>
                </div>
                <button class="btn btn-add" data-bs-toggle="modal" data-bs-target="#modalThemNguyenLieu">
                    <i class="fas fa-plus-circle me-2"></i>Thêm Nguyên Liệu
                </button>
            </div>
            
            <!-- Alert Messages -->
            <% if (message != null && !message.isEmpty()) { %>
                <div class="alert alert-<%= messageType %> alert-dismissible fade show" role="alert">
                    <i class="fas fa-info-circle me-2"></i><%= message %>
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            <% } %>
            
            <!-- Low Stock Warning -->
            <% 
            if (danhSachNguyenLieu != null) {
                boolean hasLowStock = false;
                for (NguyenLieu nl : danhSachNguyenLieu) {
                    if (nl.getSoLuong() < 5) {
                        hasLowStock = true;
                        break;
                    }
                }
                if (hasLowStock) {
            %>
                <div class="alert-warning-custom">
                    <i class="fas fa-exclamation-triangle me-2"></i>
                    <strong>Cảnh báo:</strong> Có nguyên liệu sắp hết! Vui lòng nhập thêm hàng.
                </div>
            <% 
                }
            }
            %>
            
            <!-- Table -->
            <div class="table-responsive">
                <table class="table table-hover align-middle">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Tên Nguyên Liệu</th>
                            <th>Số Lượng</th>
                            <th>Đơn Vị</th>
                            <th>Thao Tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% 
                        if (danhSachNguyenLieu != null && !danhSachNguyenLieu.isEmpty()) {
                            for (NguyenLieu nl : danhSachNguyenLieu) {
                                boolean isLowStock = nl.getSoLuong() < 5;
                        %>
                        <tr>
                            <td><strong>#<%= nl.getMaNguyenLieu() %></strong></td>
                            <td><strong><%= nl.getTenNguyenLieu() %></strong></td>
                            <td>
                                <span class="<%= isLowStock ? "low-stock" : "normal-stock" %>">
                                    <%= nl.getSoLuong() %>
                                    <% if (isLowStock) { %>
                                        <i class="fas fa-exclamation-circle ms-1"></i>
                                    <% } %>
                                </span>
                            </td>
                            <td><%= nl.getDonVi() %></td>
                            <td>
                                <a href="AdminQuanLyKhoController?action=edit&id=<%= nl.getMaNguyenLieu() %>" 
                                   class="btn btn-sm btn-warning btn-action">
                                    <i class="fas fa-edit"></i> Sửa
                                </a>
                                <button onclick="confirmDelete(<%= nl.getMaNguyenLieu() %>, '<%= nl.getTenNguyenLieu() %>')" 
                                        class="btn btn-sm btn-danger btn-action">
                                    <i class="fas fa-trash"></i> Xóa
                                </button>
                            </td>
                        </tr>
                        <% 
                            }
                        } else { 
                        %>
                        <tr>
                            <td colspan="5" class="text-center text-muted py-4">
                                <i class="fas fa-inbox fa-3x mb-3 d-block"></i>
                                Chưa có nguyên liệu nào
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <!-- Modal Thêm Nguyên Liệu -->
    <div class="modal fade" id="modalThemNguyenLieu" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title"><i class="fas fa-plus-circle me-2"></i>Thêm Nguyên Liệu Mới</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <form action="AdminQuanLyKhoController" method="post">
                    <input type="hidden" name="action" value="add">
                    <div class="modal-body">
                        <div class="mb-3">
                            <label class="form-label">Tên Nguyên Liệu <span class="text-danger">*</span></label>
                            <input type="text" class="form-control" name="tenNguyenLieu" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Số Lượng <span class="text-danger">*</span></label>
                            <input type="number" class="form-control" name="soLuong" min="0" step="0.01" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Đơn Vị <span class="text-danger">*</span></label>
                            <input type="text" class="form-control" name="donVi" placeholder="vd: kg, lít, g" required>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
                        <button type="submit" class="btn btn-add">
                            <i class="fas fa-save me-2"></i>Lưu
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <% if (nguyenLieuCanSua != null) { %>
    <!-- Modal Sửa Nguyên Liệu -->
    <div class="modal fade show" id="modalSuaNguyenLieu" tabindex="-1" style="display: block; background: rgba(0,0,0,0.5);">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title"><i class="fas fa-edit me-2"></i>Chỉnh Sửa Nguyên Liệu</h5>
                    <a href="AdminQuanLyKhoController" class="btn-close btn-close-white"></a>
                </div>
                <form action="AdminQuanLyKhoController" method="post">
                    <input type="hidden" name="action" value="update">
                    <input type="hidden" name="maNguyenLieu" value="<%= nguyenLieuCanSua.getMaNguyenLieu() %>">
                    <div class="modal-body">
                        <div class="mb-3">
                            <label class="form-label">Tên Nguyên Liệu <span class="text-danger">*</span></label>
                            <input type="text" class="form-control" name="tenNguyenLieu" 
                                   value="<%= nguyenLieuCanSua.getTenNguyenLieu() %>" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Số Lượng <span class="text-danger">*</span></label>
                            <input type="number" class="form-control" name="soLuong" min="0" step="0.01"
                                   value="<%= nguyenLieuCanSua.getSoLuong() %>" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Đơn Vị <span class="text-danger">*</span></label>
                            <input type="text" class="form-control" name="donVi" 
                                   value="<%= nguyenLieuCanSua.getDonVi() %>" required>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <a href="AdminQuanLyKhoController" class="btn btn-secondary">Hủy</a>
                        <button type="submit" class="btn btn-add">
                            <i class="fas fa-save me-2"></i>Cập Nhật
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
    <% } %>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function confirmDelete(id, name) {
            if (confirm('Bạn có chắc muốn xóa nguyên liệu "' + name + '"?\nLưu ý: Hành động này không thể hoàn tác!')) {
                window.location.href = 'AdminQuanLyKhoController?action=delete&id=' + id;
            }
        }
        
        // Auto dismiss alerts after 5 seconds
        setTimeout(function() {
            const alerts = document.querySelectorAll('.alert');
            alerts.forEach(alert => {
                const bsAlert = new bootstrap.Alert(alert);
                bsAlert.close();
            });
        }, 5000);
    </script>
</body>
</html>