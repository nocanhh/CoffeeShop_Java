package Controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import nl.captcha.Captcha;

import BO.NguoiDungBO;
import Modal.NguoiDung;

/**
 * Servlet implementation class DangNhapController (LoginController)
 */
@WebServlet("/DangNhapController")
public class DangNhapController extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    public DangNhapController() {
        super();
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		// Chuyển đến trang đăng nhập
		request.getRequestDispatcher("DangNhap.jsp").forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		response.setCharacterEncoding("UTF-8");
		
		HttpSession session = request.getSession();
		
		// Lấy số lần đăng nhập sai từ session
		Integer loginAttempts = (Integer) session.getAttribute("loginAttempts");
		if (loginAttempts == null) {
			loginAttempts = 0;
		}
		
		// Lấy thông tin từ form
		String tenDangNhap = request.getParameter("tenDangNhap");
		String matKhau = request.getParameter("matKhau");
		String captchaAnswer = request.getParameter("captchaAnswer");
		
		// Validation
		if (tenDangNhap == null || tenDangNhap.trim().isEmpty() ||
			matKhau == null || matKhau.isEmpty()) {
			request.setAttribute("error", "Vui lòng nhập đầy đủ thông tin!");
			request.setAttribute("tenDangNhap", tenDangNhap);
			request.setAttribute("showCaptcha", loginAttempts >= 3);
			request.getRequestDispatcher("DangNhap.jsp").forward(request, response);
			return;
		}
		
		// Kiểm tra captcha nếu đăng nhập sai >= 3 lần
		if (loginAttempts >= 3) {
			Captcha captcha = (Captcha) session.getAttribute(Captcha.NAME);
			if (captcha == null || captchaAnswer == null || !captcha.isCorrect(captchaAnswer)) {
				loginAttempts++;
				session.setAttribute("loginAttempts", loginAttempts);
				request.setAttribute("error", "Mã captcha không đúng!");
				request.setAttribute("tenDangNhap", tenDangNhap);
				request.setAttribute("showCaptcha", true);
				request.getRequestDispatcher("DangNhap.jsp").forward(request, response);
				return;
			}
		}
		
		NguoiDungBO nguoiDungBO = new NguoiDungBO();
		
		try {
			// Đăng nhập (mật khẩu sẽ được mã hóa trong BO)
			NguoiDung nguoiDung = nguoiDungBO.dangNhap(tenDangNhap, matKhau);
			
			if (nguoiDung != null) {
				// Đăng nhập thành công - Reset số lần đăng nhập sai
				session.setAttribute("loginAttempts", 0);
				
				// Lưu thông tin vào session
				session.setAttribute("nguoiDung", nguoiDung);
				session.setAttribute("maNguoiDung", nguoiDung.getMaNguoiDung());
				session.setAttribute("tenDangNhap", nguoiDung.getTenDangNhap());
				session.setAttribute("hoTen", nguoiDung.getHoTen());
				session.setAttribute("maVaiTro", nguoiDung.getMaVaiTro());
				
				// Phân quyền theo vai trò
				int maVaiTro = nguoiDung.getMaVaiTro();
				
				if (maVaiTro == 1) {
					// ADMIN → AdminHomePage.jsp
					response.sendRedirect("ThongKeController");
				} else if (maVaiTro == 2) {
					// NHÂN VIÊN (Staff) → StaffHomePage.jsp
					response.sendRedirect("StaffQuanLyDonHangController");
				} else if (maVaiTro == 4) {
					// KHÁCH HÀNG (Customer) → MyHomePage.jsp
					response.sendRedirect("HomePageController");
				} else {
					// Vai trò không xác định
					request.setAttribute("error", "Vai trò không hợp lệ!");
					request.setAttribute("showCaptcha", loginAttempts >= 3);
					request.getRequestDispatcher("DangNhap.jsp").forward(request, response);
				}
				
			} else {
				// Đăng nhập thất bại - Tăng số lần đăng nhập sai
				loginAttempts++;
				session.setAttribute("loginAttempts", loginAttempts);
				
				String errorMsg = "Tên đăng nhập hoặc mật khẩu không đúng!";
				if (loginAttempts >= 3) {
					errorMsg += " (Lần thứ " + loginAttempts + " - Vui lòng nhập captcha)";
				} else {
					errorMsg += " (Còn " + (3 - loginAttempts) + " lần thử)";
				}
				
				request.setAttribute("error", errorMsg);
				request.setAttribute("tenDangNhap", tenDangNhap);
				request.setAttribute("showCaptcha", loginAttempts >= 3);
				request.getRequestDispatcher("DangNhap.jsp").forward(request, response);
			}
			
		} catch (Exception e) {
			e.printStackTrace();
			request.setAttribute("error", "Lỗi hệ thống: " + e.getMessage());
			request.setAttribute("showCaptcha", loginAttempts >= 3);
			request.getRequestDispatcher("DangNhap.jsp").forward(request, response);
		}
	}
}
