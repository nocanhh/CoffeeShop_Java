<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="Modal.NguoiDung" %>
<%@ page import="Modal.SanPham" %>
<%@ page import="Modal.Loai" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.text.NumberFormat" %>
<%@ page import="java.util.Locale" %>
<%
    NguoiDung nguoiDung = (NguoiDung) session.getAttribute("nguoiDung");
    if (nguoiDung == null || nguoiDung.getMaVaiTro() != 1) {
        response.sendRedirect("DangNhapController");
        return;
    }
    
    @SuppressWarnings("unchecked")
    ArrayList<SanPham> danhSachSanPham = (ArrayList<SanPham>) request.getAttribute("danhSachSanPham");
    
    @SuppressWarnings("unchecked")
    ArrayList<Loai> danhSachLoai = (ArrayList<Loai>) request.getAttribute("danhSachLoai");
    
    SanPham sanPhamCanSua = (SanPham) request.getAttribute("sanPhamCanSua");
    String action = (String) request.getAttribute("action");
    
    String message = (String) session.getAttribute("message");
    String messageType = (String) session.getAttribute("messageType");
    
    // Clear message after display
    session.removeAttribute("message");
    session.removeAttribute("messageType");
    
    NumberFormat formatter = NumberFormat.getCurrencyInstance(new Locale("vi", "VN"));
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản Lý Menu - Coffee Shop</title>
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
        .product-image {
            width: 60px;
            height: 60px;
            object-fit: cover;
            border-radius: 8px;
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
        .toggle-switch {
            position: relative;
            display: inline-block;
            width: 50px;
            height: 24px;
        }
        .toggle-switch input {
            opacity: 0;
            width: 0;
            height: 0;
        }
        .slider {
            position: absolute;
            cursor: pointer;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background-color: #ccc;
            transition: .4s;
            border-radius: 24px;
        }
        .slider:before {
            position: absolute;
            content: "";
            height: 16px;
            width: 16px;
            left: 4px;
            bottom: 4px;
            background-color: white;
            transition: .4s;
            border-radius: 50%;
        }
        input:checked + .slider {
            background-color: #28a745;
        }
        input:checked + .slider:before {
            transform: translateX(26px);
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
                    <h2><i class="fas fa-utensils me-2"></i>Quản Lý Menu</h2>
                    <p class="text-muted mb-0">Quản lý các món ăn/thức uống trong menu</p>
                </div>
                <button class="btn btn-add" data-bs-toggle="modal" data-bs-target="#modalThemSanPham">
                    <i class="fas fa-plus-circle me-2"></i>Thêm Món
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
                            <th>Hình Ảnh</th>
                            <th>Tên Món</th>
                            <th>Loại</th>
                            <th>Giá</th>
                            <th>Mô Tả</th>
                            <th>Trạng Thái</th>
                            <th>Thao Tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% 
                        if (danhSachSanPham != null && !danhSachSanPham.isEmpty()) {
                            for (SanPham sp : danhSachSanPham) {
                        %>
                        <tr>
                            <td><strong>#<%= sp.getMaSanPham() %></strong></td>
                            <td>
                                <% if (sp.getHinhAnh() != null && !sp.getHinhAnh().isEmpty()) { %>
                                    <img src="imageThucDon/<%= sp.getHinhAnh() %>" alt="<%= sp.getTenSanPham() %>" class="product-image">
                                <% } else { %>
                                    <div class="product-image bg-secondary d-flex align-items-center justify-content-center">
                                        <i class="fas fa-image text-white"></i>
                                    </div>
                                <% } %>
                            </td>
                            <td><strong><%= sp.getTenSanPham() %></strong></td>
                            <td><span class="badge bg-info"><%= sp.getTenLoai() != null ? sp.getTenLoai() : "N/A" %></span></td>
                            <td><strong class="text-success"><%= formatter.format(sp.getGia()) %></strong></td>
                            <td><small><%= sp.getMoTa() != null ? sp.getMoTa() : "-" %></small></td>
                            <td>
                                <label class="toggle-switch">
                                    <input type="checkbox" 
                                           <%= sp.isTrangThai() ? "checked" : "" %>
                                           onchange="toggleStatus(<%= sp.getMaSanPham() %>, this.checked)">
                                    <span class="slider"></span>
                                </label>
                            </td>
                            <td>
                                <a href="AdminQuanLyMenuController?action=edit&id=<%= sp.getMaSanPham() %>" 
                                   class="btn btn-sm btn-warning btn-action">
                                    <i class="fas fa-edit"></i> Sửa
                                </a>
                            </td>
                        </tr>
                        <% 
                            }
                        } else { 
                        %>
                        <tr>
                            <td colspan="8" class="text-center text-muted py-4">
                                <i class="fas fa-inbox fa-3x mb-3 d-block"></i>
                                Chưa có sản phẩm nào
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <!-- Modal Thêm Sản Phẩm -->
    <div class="modal fade" id="modalThemSanPham" tabindex="-1">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title"><i class="fas fa-plus-circle me-2"></i>Thêm Món Mới</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <!-- NOTE: Thêm enctype="multipart/form-data" để hỗ trợ upload file -->
                <form action="AdminQuanLyMenuController" method="post" enctype="multipart/form-data">
                    <input type="hidden" name="action" value="add">
                    <div class="modal-body">
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Tên Món <span class="text-danger">*</span></label>
                                <input type="text" class="form-control" name="tenSanPham" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Giá <span class="text-danger">*</span></label>
                                <input type="number" class="form-control" name="gia" min="0" step="1000" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Loại <span class="text-danger">*</span></label>
                                <select class="form-select" name="maLoai" required>
                                    <option value="">-- Chọn loại --</option>
                                    <% if (danhSachLoai != null) {
                                        for (Loai loai : danhSachLoai) { %>
                                            <option value="<%= loai.getMaLoai() %>"><%= loai.getTenLoai() %></option>
                                    <%  }
                                    } %>
                                </select>
                            </div>
                            <!-- NOTE: Input file để chọn ảnh từ máy tính -->
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Hình Ảnh <span class="text-danger">*</span></label>
                                <input type="file" class="form-control" name="hinhAnh" 
                                       accept="image/*" required onchange="previewImage(event, 'previewAdd')">
                                <small class="text-muted">Chọn ảnh từ máy tính (JPG, PNG, GIF - Max 5MB)</small>
                                <!-- NOTE: Preview ảnh trước khi upload -->
                                <div class="mt-2 text-center">
                                    <img id="previewAdd" src="" alt="Preview" 
                                         style="max-width: 200px; max-height: 200px; display: none; border-radius: 8px; box-shadow: 0 2px 8px rgba(0,0,0,0.1);">
                                </div>
                            </div>
                            <div class="col-12 mb-3">
                                <label class="form-label">Mô Tả</label>
                                <textarea class="form-control" name="moTa" rows="3"></textarea>
                            </div>
                            <div class="col-12 mb-3">
                                <div class="form-check">
                                    <input class="form-check-input" type="checkbox" name="trangThai" 
                                           id="trangThaiAdd" checked>
                                    <label class="form-check-label" for="trangThaiAdd">
                                        Kích hoạt (hiển thị trong menu)
                                    </label>
                                </div>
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

    <% if (sanPhamCanSua != null) { %>
    <!-- Modal Sửa Sản Phẩm -->
    <div class="modal fade show" id="modalSuaSanPham" tabindex="-1" style="display: block; background: rgba(0,0,0,0.5);">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title"><i class="fas fa-edit me-2"></i>Chỉnh Sửa Món</h5>
                    <a href="AdminQuanLyMenuController" class="btn-close btn-close-white"></a>
                </div>
                <form action="AdminQuanLyMenuController" method="post">
                    <input type="hidden" name="action" value="update">
                    <input type="hidden" name="maSanPham" value="<%= sanPhamCanSua.getMaSanPham() %>">
                    <div class="modal-body">
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Tên Món <span class="text-danger">*</span></label>
                                <input type="text" class="form-control" name="tenSanPham" 
                                       value="<%= sanPhamCanSua.getTenSanPham() %>" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Giá <span class="text-danger">*</span></label>
                                <input type="number" class="form-control" name="gia" min="0" step="1000"
                                       value="<%= sanPhamCanSua.getGia() %>" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Loại <span class="text-danger">*</span></label>
                                <select class="form-select" name="maLoai" required>
                                    <% if (danhSachLoai != null) {
                                        for (Loai loai : danhSachLoai) { %>
                                            <option value="<%= loai.getMaLoai() %>" 
                                                    <%= sanPhamCanSua.getMaLoai() == loai.getMaLoai() ? "selected" : "" %>>
                                                <%= loai.getTenLoai() %>
                                            </option>
                                    <%  }
                                    } %>
                                </select>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Hình Ảnh</label>
                                <input type="text" class="form-control" name="hinhAnh" 
                                       value="<%= sanPhamCanSua.getHinhAnh() != null ? sanPhamCanSua.getHinhAnh() : "" %>">
                                <small class="text-muted">Tên file hình trong thư mục imageThucDon</small>
                            </div>
                            <div class="col-12 mb-3">
                                <label class="form-label">Mô Tả</label>
                                <textarea class="form-control" name="moTa" rows="3"><%= sanPhamCanSua.getMoTa() != null ? sanPhamCanSua.getMoTa() : "" %></textarea>
                            </div>
                            <div class="col-12 mb-3">
                                <div class="form-check">
                                    <input class="form-check-input" type="checkbox" name="trangThai" 
                                           id="trangThaiEdit" <%= sanPhamCanSua.isTrangThai() ? "checked" : "" %>>
                                    <label class="form-check-label" for="trangThaiEdit">
                                        Kích hoạt (hiển thị trong menu)
                                    </label>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <a href="AdminQuanLyMenuController" class="btn btn-secondary">Hủy</a>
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
        // NOTE: Function preview ảnh trước khi upload
        function previewImage(event, previewId) {
            const file = event.target.files[0];
            const preview = document.getElementById(previewId);
            
            if (file) {
                // Validate file size (max 5MB)
                if (file.size > 5 * 1024 * 1024) {
                    alert('Kích thước ảnh không được vượt quá 5MB!');
                    event.target.value = '';
                    preview.style.display = 'none';
                    return;
                }
                
                // Validate file type
                const validTypes = ['image/jpeg', 'image/png', 'image/gif', 'image/jpg'];
                if (!validTypes.includes(file.type)) {
                    alert('Chỉ chấp nhận file ảnh (JPG, PNG, GIF)!');
                    event.target.value = '';
                    preview.style.display = 'none';
                    return;
                }
                
                // Show preview
                const reader = new FileReader();
                reader.onload = function(e) {
                    preview.src = e.target.result;
                    preview.style.display = 'block';
                };
                reader.readAsDataURL(file);
            } else {
                preview.style.display = 'none';
            }
        }
        
        function toggleStatus(maSanPham, checked) {
            const status = checked ? 'true' : 'false';
            window.location.href = 'AdminQuanLyMenuController?action=toggleStatus&id=' + maSanPham + '&status=' + status;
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
