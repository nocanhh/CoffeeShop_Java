<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="Modal.NguoiDung" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%
    NguoiDung nguoiDung = (NguoiDung) session.getAttribute("nguoiDung");
    if (nguoiDung == null || nguoiDung.getMaVaiTro() != 1) {
        response.sendRedirect("DangNhapController");
        return;
    }
    
    @SuppressWarnings("unchecked")
    ArrayList<NguoiDung> danhSachNguoiDung = (ArrayList<NguoiDung>) request.getAttribute("danhSachNguoiDung");
    
    NguoiDung nguoiDungCanSua = (NguoiDung) request.getAttribute("nguoiDungCanSua");
    String action = (String) request.getAttribute("action");
    
    String message = (String) session.getAttribute("message");
    String messageType = (String) session.getAttribute("messageType");
    
    // Clear message after display
    session.removeAttribute("message");
    session.removeAttribute("messageType");
    
    SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy HH:mm");
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản Lý Tài Khoản - Coffee Shop</title>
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
            padding: 30px;
            margin-top: 0;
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
        .badge-role {
            padding: 8px 15px;
            font-size: 0.85rem;
            font-weight: 600;
        }
        .badge-admin {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
        }
        .badge-staff {
            background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
        }
        .badge-customer {
            background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%);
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
    </style>
</head>
<body>
    <!-- Include Admin Navbar -->
    <jsp:include page="AdminNavbar.jsp" />
    
    <div class="container mt-4">
        <div class="main-container">
            <div class="page-header d-flex justify-content-between align-items-center">
                <div>
                    <h2><i class="fas fa-users-cog me-2"></i>Quản Lý Tài Khoản</h2>
                    <p class="text-muted mb-0">Quản lý người dùng trong hệ thống</p>
                </div>
                <button class="btn btn-add" data-bs-toggle="modal" data-bs-target="#modalThemNguoiDung">
                    <i class="fas fa-user-plus me-2"></i>Thêm Người Dùng
                </button>
            </div>
            
            <!-- Alert Messages -->
            <% if (message != null && !message.isEmpty()) { %>
                <div class="alert alert-<%= messageType %> alert-dismissible fade show" role="alert">
                    <i class="fas fa-info-circle me-2"></i><%= message %>
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            <% } %>
            
            <!-- Table -->
            <div class="table-responsive">
                <table class="table table-hover align-middle">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Tên Đăng Nhập</th>
                            <th>Họ Tên</th>
                            <th>Email</th>
                            <th>Số Điện Thoại</th>
                            <th>Vai Trò</th>
                            <th>Trạng Thái</th>
                            <th>Ngày Tạo</th>
                            <th>Thao Tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% 
                        if (danhSachNguoiDung != null && !danhSachNguoiDung.isEmpty()) {
                            for (NguoiDung nd : danhSachNguoiDung) {
                                String badgeClass = "";
                                String roleName = nd.getTenvaiTro() != null ? nd.getTenvaiTro() : "N/A";
                                
                                if (nd.getMaVaiTro() == 1) {
                                    badgeClass = "badge-admin";
                                } else if (nd.getMaVaiTro() == 2) {
                                    badgeClass = "badge-staff";
                                } else {
                                    badgeClass = "badge-customer";
                                }
                        %>
                        <tr>
                            <td><strong>#<%= nd.getMaNguoiDung() %></strong></td>
                            <td><%= nd.getTenDangNhap() %></td>
                            <td><%= nd.getHoTen() %></td>
                            <td><%= nd.getEmail() %></td>
                            <td><%= nd.getSoDienThoai() != null ? nd.getSoDienThoai() : "-" %></td>
                            <td><span class="badge <%= badgeClass %> badge-role"><%= roleName %></span></td>
                            <td>
                                <% if (nd.isTrangThai()) { %>
                                    <span class="badge bg-success">Hoạt động</span>
                                <% } else { %>
                                    <span class="badge bg-danger">Tạm khóa</span>
                                <% } %>
                            </td>
                            <td><%= nd.getNgayTao() != null ? sdf.format(nd.getNgayTao()) : "-" %></td>
                            <td>
                                <a href="AdminQuanLyTaiKhoanController?action=edit&id=<%= nd.getMaNguoiDung() %>" 
                                   class="btn btn-sm btn-warning btn-action">
                                    <i class="fas fa-edit"></i> Sửa
                                </a>
                                <button class="btn btn-sm btn-danger btn-action" 
                                        onclick="confirmDelete(<%= nd.getMaNguoiDung() %>, '<%= nd.getTenDangNhap() %>')">
                                    <i class="fas fa-trash"></i> Xóa
                                </button>
                            </td>
                        </tr>
                        <% 
                            }
                        } else { 
                        %>
                        <tr>
                            <td colspan="9" class="text-center text-muted py-4">
                                <i class="fas fa-inbox fa-3x mb-3 d-block"></i>
                                Không có dữ liệu
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <!-- Modal Thêm Người Dùng -->
    <div class="modal fade" id="modalThemNguoiDung" tabindex="-1">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title"><i class="fas fa-user-plus me-2"></i>Thêm Người Dùng Mới</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <form action="AdminQuanLyTaiKhoanController" method="post">
                    <input type="hidden" name="action" value="add">
                    <div class="modal-body">
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Tên Đăng Nhập <span class="text-danger">*</span></label>
                                <input type="text" class="form-control" name="tenDangNhap" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Mật Khẩu <span class="text-danger">*</span></label>
                                <input type="password" class="form-control" name="matKhau" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Họ Tên <span class="text-danger">*</span></label>
                                <input type="text" class="form-control" name="hoTen" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Email <span class="text-danger">*</span></label>
                                <input type="email" class="form-control" name="email" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Số Điện Thoại</label>
                                <input type="text" class="form-control" name="soDienThoai">
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Vai Trò <span class="text-danger">*</span></label>
                                <select class="form-select" name="maVaiTro" required>
                                    <option value="1">Admin</option>
                                    <option value="2">Staff</option>
                                    <option value="3" selected>Khách Hàng</option>
                                </select>
                            </div>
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

    <% if (nguoiDungCanSua != null) { %>
    <!-- Modal Sửa Người Dùng -->
    <div class="modal fade show" id="modalSuaNguoiDung" tabindex="-1" style="display: block; background: rgba(0,0,0,0.5);">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title"><i class="fas fa-user-edit me-2"></i>Sửa Thông Tin Người Dùng</h5>
                    <a href="AdminQuanLyTaiKhoanController" class="btn-close btn-close-white"></a>
                </div>
                <form action="AdminQuanLyTaiKhoanController" method="post">
                    <input type="hidden" name="action" value="update">
                    <input type="hidden" name="maNguoiDung" value="<%= nguoiDungCanSua.getMaNguoiDung() %>">
                    <div class="modal-body">
                        <div class="alert alert-info">
                            <i class="fas fa-info-circle me-2"></i>
                            <strong>Tên đăng nhập:</strong> <%= nguoiDungCanSua.getTenDangNhap() %> (không thể thay đổi)
                        </div>
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Họ Tên <span class="text-danger">*</span></label>
                                <input type="text" class="form-control" name="hoTen" 
                                       value="<%= nguoiDungCanSua.getHoTen() %>" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Email <span class="text-danger">*</span></label>
                                <input type="email" class="form-control" name="email" 
                                       value="<%= nguoiDungCanSua.getEmail() %>" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Số Điện Thoại</label>
                                <input type="text" class="form-control" name="soDienThoai" 
                                       value="<%= nguoiDungCanSua.getSoDienThoai() != null ? nguoiDungCanSua.getSoDienThoai() : "" %>">
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Vai Trò <span class="text-danger">*</span></label>
                                <select class="form-select" name="maVaiTro" required>
                                    <option value="1" <%= nguoiDungCanSua.getMaVaiTro() == 1 ? "selected" : "" %>>Admin</option>
                                    <option value="2" <%= nguoiDungCanSua.getMaVaiTro() == 2 ? "selected" : "" %>>Staff</option>
                                    <option value="3" <%= nguoiDungCanSua.getMaVaiTro() == 3 ? "selected" : "" %>>Khách Hàng</option>
                                </select>
                            </div>
                            <div class="col-12 mb-3">
                                <div class="form-check">
                                    <input class="form-check-input" type="checkbox" name="trangThai" 
                                           id="trangThai" <%= nguoiDungCanSua.isTrangThai() ? "checked" : "" %>>
                                    <label class="form-check-label" for="trangThai">
                                        Kích hoạt tài khoản
                                    </label>
                                </div>
                            </div>
                        </div>
                        
                        <hr>
                        
                        <div class="mb-3">
                            <button type="button" class="btn btn-outline-primary" 
                                    onclick="document.getElementById('changePasswordSection').style.display='block'; this.style.display='none';">
                                <i class="fas fa-key me-2"></i>Đổi Mật Khẩu
                            </button>
                        </div>
                        
                        <div id="changePasswordSection" style="display: none;">
                            <div class="alert alert-warning">
                                <i class="fas fa-exclamation-triangle me-2"></i>
                                Bạn đang đổi mật khẩu cho người dùng này
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Mật Khẩu Mới</label>
                                <input type="password" class="form-control" id="matKhauMoi" name="matKhauMoi">
                            </div>
                            <button type="button" class="btn btn-sm btn-primary" onclick="changePassword(<%= nguoiDungCanSua.getMaNguoiDung() %>)">
                                <i class="fas fa-save me-2"></i>Cập Nhật Mật Khẩu
                            </button>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <a href="AdminQuanLyTaiKhoanController" class="btn btn-secondary">Hủy</a>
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
        function confirmDelete(id, tenDangNhap) {
            if (confirm('Bạn có chắc chắn muốn xóa người dùng "' + tenDangNhap + '"?\nTài khoản sẽ bị vô hiệu hóa.')) {
                window.location.href = 'AdminQuanLyTaiKhoanController?action=delete&id=' + id;
            }
        }
        
        function changePassword(maNguoiDung) {
            const matKhauMoi = document.getElementById('matKhauMoi').value;
            
            if (!matKhauMoi || matKhauMoi.trim() === '') {
                alert('Vui lòng nhập mật khẩu mới!');
                return;
            }
            
            if (confirm('Bạn có chắc chắn muốn đổi mật khẩu?')) {
                const form = document.createElement('form');
                form.method = 'POST';
                form.action = 'AdminQuanLyTaiKhoanController';
                
                const actionInput = document.createElement('input');
                actionInput.type = 'hidden';
                actionInput.name = 'action';
                actionInput.value = 'changePassword';
                
                const idInput = document.createElement('input');
                idInput.type = 'hidden';
                idInput.name = 'maNguoiDung';
                idInput.value = maNguoiDung;
                
                const passwordInput = document.createElement('input');
                passwordInput.type = 'hidden';
                passwordInput.name = 'matKhauMoi';
                passwordInput.value = matKhauMoi;
                
                form.appendChild(actionInput);
                form.appendChild(idInput);
                form.appendChild(passwordInput);
                
                document.body.appendChild(form);
                form.submit();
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
