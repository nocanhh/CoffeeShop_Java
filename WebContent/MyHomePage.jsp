<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CoffeeShop - Start Your Day With Coffee</title>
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
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
        }

        /* Hero Section */
        .hero-section {
            position: relative;
            height: 60vh;
            min-height: 400px;
            background: linear-gradient(135deg, #6B4423 0%, #3E2723 100%);
            background-image: url('images/anhHomepage.jpg');
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
        }

        .hero-overlay {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.5);
        }

        .hero-content {
            position: relative;
            z-index: 2;
            color: white;
            padding: 20px;
            animation: fadeInUp 1s ease;
        }

        .hero-title {
            font-size: 3.5rem;
            font-weight: 700;
            margin-bottom: 20px;
            text-shadow: 2px 2px 10px rgba(0, 0, 0, 0.5);
            letter-spacing: 2px;
        }

        .hero-subtitle {
            font-size: 1.3rem;
            margin-bottom: 30px;
            font-weight: 300;
            text-shadow: 1px 1px 5px rgba(0, 0, 0, 0.5);
        }

        .btn-order {
            display: inline-block;
            padding: 15px 40px;
            background: #D4A574;
            color: white;
            text-decoration: none;
            font-size: 1.2rem;
            font-weight: 600;
            border-radius: 50px;
            transition: all 0.3s ease;
            box-shadow: 0 5px 15px rgba(212, 165, 116, 0.4);
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .btn-order:hover {
            background: #C8985C;
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(212, 165, 116, 0.6);
        }

        /* Animations */
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Brand Section */
        .brand-section {
            padding: 80px 20px;
            background: white;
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

        .brand-content {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 50px;
            align-items: center;
        }

        .brand-text h3 {
            font-size: 1.8rem;
            color: #6B4423;
            margin-bottom: 20px;
        }

        .brand-text p {
            font-size: 1.1rem;
            color: #555;
            margin-bottom: 15px;
            line-height: 1.8;
        }

        .brand-image img {
            width: 100%;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
        }

        /* Advantages Section */
        .advantages-section {
            padding: 80px 20px;
            background: #f8f5f0;
        }

        .advantages-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 30px;
            margin-top: 30px;
        }

        .advantage-card {
            background: white;
            padding: 40px 30px;
            border-radius: 15px;
            text-align: center;
            transition: all 0.3s ease;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
        }

        .advantage-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
        }

        .advantage-icon {
            width: 80px;
            height: 80px;
            margin: 0 auto 20px;
            background: linear-gradient(135deg, #D4A574, #C8985C);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .advantage-icon i {
            font-size: 2rem;
            color: white;
        }

        .advantage-card h3 {
            font-size: 1.4rem;
            color: #3E2723;
            margin-bottom: 15px;
            font-weight: 600;
        }

        .advantage-card p {
            color: #666;
            font-size: 1rem;
            line-height: 1.6;
        }

        /* Footer */
        .footer {
            background: #1a1a1a;
            color: #fff;
            padding: 60px 20px 20px;
        }

        .footer-content {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 40px;
            margin-bottom: 40px;
        }

        .footer-section h3 {
            font-size: 1.3rem;
            margin-bottom: 20px;
            color: #D4A574;
            font-weight: 600;
        }

        .footer-section p {
            margin-bottom: 10px;
            color: #ccc;
            font-size: 0.95rem;
        }

        .footer-section i {
            margin-right: 8px;
            color: #D4A574;
        }

        .highlight {
            color: #D4A574 !important;
            font-weight: 500;
        }

        /* Social Links */
        .social-links {
            display: flex;
            gap: 15px;
            margin: 20px 0;
        }

        .social-link {
            width: 45px;
            height: 45px;
            background: #333;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 1.2rem;
            transition: all 0.3s ease;
            text-decoration: none;
        }

        .social-link:hover {
            background: #D4A574;
            transform: translateY(-3px);
        }

        .subscribe-text {
            margin-top: 15px;
            font-size: 0.9rem;
            font-style: italic;
        }

        /* Footer Bottom */
        .footer-bottom {
            text-align: center;
            padding-top: 30px;
            border-top: 1px solid #333;
            color: #999;
        }

        .footer-bottom i {
            color: #D4A574;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .hero-title {
                font-size: 2.5rem;
            }
            
            .hero-subtitle {
                font-size: 1.1rem;
            }
            
            .brand-content {
                grid-template-columns: 1fr;
            }
            
            .advantages-grid {
                grid-template-columns: 1fr;
            }
            
            .footer-content {
                grid-template-columns: 1fr;
                text-align: center;
            }
            
            .social-links {
                justify-content: center;
            }
        }

        @media (max-width: 480px) {
            .hero-title {
                font-size: 2rem;
            }
            
            .section-title {
                font-size: 2rem;
            }
            
            .btn-order {
                padding: 12px 30px;
                font-size: 1rem;
            }
        }
    </style>
</head>
<body>
    <!-- Include Navbar -->
    <jsp:include page="navbar.jsp"/>
    
    <!-- Hero Section -->
    <section class="hero-section">
        <div class="hero-overlay"></div>
        <div class="hero-content">
            <h1 class="hero-title">Start Your Day With Coffee</h1>
            <p class="hero-subtitle">Thức dậy mỗi ngày với hương vị cà phê tuyệt vời</p>
            <a href="MenuController" class="btn-order">Đặt Hàng Ngay</a>
        </div>
    </section>
    
    <!-- Brand Introduction -->
    <section class="brand-section">
        <div class="container">
            <h2 class="section-title">Về Chúng Tôi</h2>
            <div class="brand-content">
                <div class="brand-text">
                    <h3>Anh coffee - Nơi Khởi Đầu Hoàn Hảo</h3>
                    <p>
                        Chào mừng đến với Anh coffee, nơi mang đến cho bạn những ly cà phê tuyệt vời nhất 
                        được pha chế từ hạt cà phê chất lượng cao được chọn lọc kỹ càng từ các vùng trồng 
                        cà phê nổi tiếng trên thế giới.
                    </p>
                    <p>
                        Với đội ngũ barista chuyên nghiệp và tâm huyết, chúng tôi cam kết mang đến cho 
                        khách hàng những trải nghiệm cà phê độc đáo và đáng nhớ trong không gian ấm cúng, 
                        thân thiện.
                    </p>
                </div>
                <div class="brand-image">
                    <img src="anhHomepage.jpg" alt="Coffee Shop" onerror="this.style.display='none'">
                </div>
            </div>
        </div>
    </section>
    
    <!-- Advantages Section -->
    <section class="advantages-section">
        <div class="container">
            <h2 class="section-title">Tại Sao Chọn Chúng Tôi</h2>
            <div class="advantages-grid">
                <div class="advantage-card">
                    <div class="advantage-icon">
                        <i class="fas fa-coffee"></i>
                    </div>
                    <h3>Cà Phê Chất Lượng</h3>
                    <p>100% hạt cà phê Arabica và Robusta cao cấp, rang xay mỗi ngày</p>
                </div>
                
                <div class="advantage-card">
                    <div class="advantage-icon">
                        <i class="fas fa-user-tie"></i>
                    </div>
                    <h3>Barista Chuyên Nghiệp</h3>
                    <p>Đội ngũ pha chế được đào tạo bài bản, giàu kinh nghiệm</p>
                </div>
                
                <div class="advantage-card">
                    <div class="advantage-icon">
                        <i class="fas fa-couch"></i>
                    </div>
                    <h3>Không Gian Ấm Cúng</h3>
                    <p>Thiết kế hiện đại, thoải mái cho làm việc và gặp gỡ bạn bè</p>
                </div>
                
                <div class="advantage-card">
                    <div class="advantage-icon">
                        <i class="fas fa-clock"></i>
                    </div>
                    <h3>Phục Vụ Nhanh Chóng</h3>
                    <p>Đảm bảo thời gian chờ tối thiểu, món đồ uống luôn nóng hổi</p>
                </div>
                
                <div class="advantage-card">
                    <div class="advantage-icon">
                        <i class="fas fa-leaf"></i>
                    </div>
                    <h3>Nguyên Liệu Tươi Ngon</h3>
                    <p>Sữa, đường và topping đều là những nguyên liệu tươi ngon nhất</p>
                </div>
                
                <div class="advantage-card">
                    <div class="advantage-icon">
                        <i class="fas fa-tag"></i>
                    </div>
                    <h3>Giá Cả Hợp Lý</h3>
                    <p>Chất lượng cao với mức giá phải chăng, nhiều ưu đãi hấp dẫn</p>
                </div>
            </div>
        </div>
    </section>
    
    <!-- Footer -->
    <footer class="footer">
        <div class="container">
            <div class="footer-content">
                <!-- Address Info -->
                <div class="footer-section">
                    <h3><i class="fas fa-map-marker-alt"></i> Địa Chỉ</h3>
                    <p>7 Nguyễn Công Trứ</p>
                    <p>Phú Hội, Thành phố Huế</p>
                    <p><i class="fas fa-phone"></i> 0932 484 332</p>
                    <p><i class="fas fa-envelope"></i> contact@coffeeshop.vn</p>
                </div>
                
                <!-- Opening Hours -->
                <div class="footer-section">
                    <h3><i class="fas fa-clock"></i> Giờ Mở Cửa</h3>
                    <p>Thứ 2 - Thứ 6: 7:00 - 22:00</p>
                    <p>Thứ 7 - Chủ Nhật: 8:00 - 23:00</p>
                    <p class="highlight">Phục vụ cả ngày lễ</p>
                </div>
                
                <!-- Social Links -->
                <div class="footer-section">
                    <h3><i class="fas fa-share-alt"></i> Kết Nối Với Chúng Tôi</h3>
                    <div class="social-links">
                        <a href="https://facebook.com" target="_blank" class="social-link">
                            <i class="fab fa-facebook-f"></i>
                        </a>
                        <a href="https://instagram.com" target="_blank" class="social-link">
                            <i class="fab fa-instagram"></i>
                        </a>
                        <a href="https://twitter.com" target="_blank" class="social-link">
                            <i class="fab fa-twitter"></i>
                        </a>
                        <a href="https://youtube.com" target="_blank" class="social-link">
                            <i class="fab fa-youtube"></i>
                        </a>
                    </div>
                    <p class="subscribe-text">Theo dõi để nhận ưu đãi mới nhất!</p>
                </div>
            </div>
            
            <div class="footer-bottom">
                <p>&copy; Anh coffee. All rights reserved. Made with <i class="fas fa-heart"></i> by Anh coffee Team</p>
            </div>
        </div>
    </footer>
</body>
</html>