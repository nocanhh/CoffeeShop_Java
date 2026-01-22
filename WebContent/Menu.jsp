<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList, Modal.SanPham, Modal.Loai" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Menu - CoffeeShop</title>
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css"/>
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    
    <style>
        /* Global Styles */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Poppins', Arial, sans-serif;
            background: #f8f5f0;
            color: #333;
            line-height: 1.6;
            padding-top: 0;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0;
        }

        /* Menu Header */
        .menu-header {
            background: linear-gradient(135deg, #6B4423 0%, #3E2723 100%);
            padding: 35px 20px;
            text-align: center;
            color: white;
            border-radius: 12px;
            margin-bottom: 0;
            box-shadow: 0 8px 20px rgba(0,0,0,0.1);
            margin-top: 90px;
            max-width: 1200px;
            margin-left: auto;
            margin-right: auto;
        }

        .menu-header h1 {
            font-size: 2rem;
            margin-bottom: 8px;
            text-shadow: 2px 2px 10px rgba(0, 0, 0, 0.3);
        }

        .menu-header p {
            font-size: 0.95rem;
            opacity: 0.9;
        }

        /* Menu Section */
        .menu-section {
            padding: 40px 0;
        }

        .section-title {
            text-align: center;
            font-size: 2.5rem;
            font-weight: 700;
            color: #3E2723;
            margin-bottom: 50px;
            position: relative;
            padding-bottom: 20px;
        }

        .section-title:after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 80px;
            height: 4px;
            background: #D4A574;
            border-radius: 2px;
        }

        /* Filter Buttons */
        .filter-container {
            display: flex;
            justify-content: center;
            gap: 15px;
            flex-wrap: wrap;
            margin-bottom: 40px;
        }

        .filter-btn {
            padding: 12px 30px;
            border: 2px solid #D4A574;
            background: white;
            color: #6B4423;
            border-radius: 25px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-block;
        }

        .filter-btn:hover {
            background: #D4A574;
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(212, 165, 116, 0.3);
        }

        .filter-btn.active {
            background: #6B4423;
            color: white;
            border-color: #6B4423;
        }

        /* Product Grid */
        .products-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 30px;
            margin-top: 30px;
        }

        .product-card {
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
            transition: all 0.3s ease;
            cursor: pointer;
        }

        .product-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
        }

        .product-image {
            width: 100%;
            height: 250px;
            background: linear-gradient(135deg, #D4A574, #C8985C);
            display: flex;
            align-items: center;
            justify-content: center;
            position: relative;
            overflow: hidden;
        }

        .product-image i {
            font-size: 5rem;
            color: white;
            opacity: 0.8;
        }

        .product-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .product-info {
            padding: 25px;
        }

        .product-name {
            font-size: 1.4rem;
            font-weight: 600;
            color: #3E2723;
            margin-bottom: 10px;
        }

        .product-price {
            font-size: 1.5rem;
            color: #D4A574;
            font-weight: 700;
            margin-bottom: 15px;
        }

        .product-actions {
            display: flex;
            gap: 10px;
        }

        .btn {
            flex: 1;
            padding: 12px;
            border: none;
            border-radius: 8px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            text-align: center;
        }

        .btn-add {
            background: #D4A574;
            color: white;
        }

        .btn-add:hover {
            background: #C8985C;
            transform: translateY(-2px);
        }

        .btn-detail {
            background: #f0f0f0;
            color: #333;
        }

        .btn-detail:hover {
            background: #e0e0e0;
        }

        /* Empty State */
        .empty-state {
            text-align: center;
            padding: 60px 20px;
        }

        .empty-state i {
            font-size: 5rem;
            color: #ccc;
            margin-bottom: 20px;
        }

        .empty-state h3 {
            font-size: 1.8rem;
            color: #666;
            margin-bottom: 10px;
        }

        .empty-state p {
            color: #999;
            font-size: 1.1rem;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .menu-header h1 {
                font-size: 2rem;
            }

            .section-title {
                font-size: 2rem;
            }

            .products-grid {
                grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
                gap: 20px;
            }
        }

        @media (max-width: 480px) {
            .products-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <!-- Include Navbar -->
    <jsp:include page="navbar.jsp"/>
    
    <!-- Success Message Toast -->
    <% 
        String message = (String) session.getAttribute("message");
        if (message != null) {
            session.removeAttribute("message");
    %>
    <div id="success-toast" style="position: fixed; top: 100px; right: 20px; background: #4CAF50; color: white; padding: 15px 25px; border-radius: 8px; box-shadow: 0 4px 12px rgba(0,0,0,0.2); z-index: 10000; font-size: 16px; animation: slideIn 0.3s ease;">
        <i class="fas fa-check-circle"></i> <%= message %>
    </div>
    <script>
        setTimeout(function() {
            var toast = document.getElementById('success-toast');
            if (toast) {
                toast.style.animation = 'slideOut 0.3s ease';
                setTimeout(function() { toast.remove(); }, 300);
            }
        }, 2500);
    </script>
    <% } %>
    
    <!-- Menu Header -->
    <section class="menu-header">
        <h1><i class="fas fa-coffee"></i> Thực Đơn</h1>
        <p>Khám phá những món đồ uống tuyệt vời của chúng tôi</p>
    </section>
    
    <!-- Menu Section -->
    <section class="menu-section">
        <div class="container">
            
            <!-- Filter Buttons -->
            <div class="filter-container">
                <% 
                    Integer selectedLoai = (Integer) request.getAttribute("selectedLoai");
                    int currentLoai = (selectedLoai != null) ? selectedLoai : 0;
                    
                    @SuppressWarnings("unchecked")
                    ArrayList<Loai> dsLoai = (ArrayList<Loai>) request.getAttribute("dsLoai");
                    
                    // Map icon cho từng loại (có thể tùy chỉnh)
                    String[] icons = {"fas fa-th", "fas fa-coffee", "fas fa-mug-hot", "fas fa-leaf", "fas fa-ice-cream", "fas fa-glass-whiskey", "fas fa-cookie-bite"};
                %>
                <!-- Nút Tất cả -->
                <a href="MenuController" class="filter-btn <%= (currentLoai == 0) ? "active" : "" %>">
                    <i class="fas fa-th"></i> Tất cả
                </a>
                
                <!-- Danh sách loại động từ database -->
                <% 
                if (dsLoai != null) {
                    for (int i = 0; i < dsLoai.size(); i++) {
                        Loai loai = dsLoai.get(i);
                        String icon = (i < icons.length) ? icons[i] : "fas fa-circle";
                %>
                    <a href="MenuController?loai=<%= loai.getMaLoai() %>" 
                       class="filter-btn <%= (currentLoai == loai.getMaLoai()) ? "active" : "" %>">
                        <i class="<%= icon %>"></i> <%= loai.getTenLoai() %>
                    </a>
                <% 
                    }
                }
                %>
            </div>
            
            <%
                ArrayList<SanPham> dsSanPham = (ArrayList<SanPham>) request.getAttribute("dsSanPham");
                
                if (dsSanPham != null && !dsSanPham.isEmpty()) {
            %>
            
            <div class="products-grid">
                <%
                    for (SanPham sp : dsSanPham) {
                %>
                <div class="product-card">
                    <div class="product-image">
                        <% if (sp.getHinhAnh() != null && !sp.getHinhAnh().isEmpty()) { %>
                            <img src="imageThucDon/<%= sp.getHinhAnh() %>" alt="<%= sp.getTenSanPham() %>">
                        <% } else { %>
                            <i class="fas fa-mug-hot"></i>
                        <% } %>
                    </div>
                    <div class="product-info">
                        <h3 class="product-name"><%= sp.getTenSanPham() %></h3>
                        <p class="product-price"><%= String.format("%,.0f", sp.getGia()) %> VNĐ</p>
                        <!-- Debug: Mã SP = <%= sp.getMaSanPham() %> -->
                        <div class="product-actions">
                            <form action="GioHangController" method="post" style="display: inline;">
                                <input type="hidden" name="action" value="add">
                                <input type="hidden" name="maSanPham" value="<%= sp.getMaSanPham() %>">
                                <input type="hidden" name="tenSanPham" value="<%= sp.getTenSanPham() %>">
                                <input type="hidden" name="anh" value="<%= sp.getHinhAnh() %>">
                                <input type="hidden" name="gia" value="<%= sp.getGia() %>">
                                <input type="hidden" name="soLuong" value="1">
                                <button type="submit" class="btn btn-add">
                                    <i class="fas fa-cart-plus"></i> Thêm
                                </button>
                            </form>
                        </div>
                    </div>
                </div>
                <%
                    }
                %>
            </div>
            
            <%
                } else {
            %>
            
            <div class="empty-state">
                <i class="fas fa-coffee"></i>
                <h3>Chưa có sản phẩm</h3>
                <p>Hiện tại chúng tôi đang cập nhật thực đơn. Vui lòng quay lại sau!</p>
            </div>
            
            <%
                }
            %>
        </div>
    </section>
    
    <style>
        @keyframes slideIn {
            from {
                transform: translateX(400px);
                opacity: 0;
            }
            to {
                transform: translateX(0);
                opacity: 1;
            }
        }
        
        @keyframes slideOut {
            from {
                transform: translateX(0);
                opacity: 1;
            }
            to {
                transform: translateX(400px);
                opacity: 0;
            }
        }
    </style>
</body>
</html>