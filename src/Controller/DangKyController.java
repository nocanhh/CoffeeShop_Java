package Controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import BO.NguoiDungBO;

/**
 * Servlet implementation class DangKyController
 */
@WebServlet("/DangKyController")
public class DangKyController extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public DangKyController() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// chuyển đến trang dangKy
		request.getRequestDispatcher("DangKy.jsp").forward(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		response.setCharacterEncoding("UTF-8");
		
		// Lấy thông tin từ form
		String hoTen = request.getParameter("hoTen");
		String tenDangNhap = request.getParameter("tenDangNhap");
		String email = request.getParameter("email");
		String soDienThoai = request.getParameter("soDienThoai");
		String matKhau = request.getParameter("matKhau");
		String xacNhanMatKhau = request.getParameter("xacNhanMatKhau");
		
		// LƯU Ý: maVaiTro KHÔNG được lấy từ request để bảo mật
		// Tất cả tài khoản đăng ký đều là KHÁCH HÀNG (maVaiTro = 3)
		
		// Validation cơ bản
		if (hoTen == null || hoTen.trim().isEmpty() ||
			tenDangNhap == null || tenDangNhap.trim().isEmpty() ||
			email == null || email.trim().isEmpty() ||
			soDienThoai == null || soDienThoai.trim().isEmpty() ||
			matKhau == null || matKhau.isEmpty() ||
			xacNhanMatKhau == null || xacNhanMatKhau.isEmpty()) {
			
			request.setAttribute("error", "Vui lòng điền đầy đủ thông tin!");
			request.getRequestDispatcher("DangKy.jsp").forward(request, response);
			return;
		}
		
		// Kiểm tra mật khẩu xác nhận
		if (!matKhau.equals(xacNhanMatKhau)) {
			request.setAttribute("error", "Mật khẩu xác nhận không khớp!");
			request.setAttribute("hoTen", hoTen);
			request.setAttribute("tenDangNhap", tenDangNhap);
			request.setAttribute("email", email);
			request.setAttribute("soDienThoai", soDienThoai);
			request.getRequestDispatcher("DangKy.jsp").forward(request, response);
			return;
		}
		
		// Kiểm tra độ dài mật khẩu
		if (matKhau.length() < 6) {
			request.setAttribute("error", "Mật khẩu phải có ít nhất 6 ký tự!");
			request.setAttribute("hoTen", hoTen);
			request.setAttribute("tenDangNhap", tenDangNhap);
			request.setAttribute("email", email);
			request.setAttribute("soDienThoai", soDienThoai);
			request.getRequestDispatcher("DangKy.jsp").forward(request, response);
			return;
		}
		
		NguoiDungBO nguoiDungBO = new NguoiDungBO();
		
		try {
			// Kiểm tra tên đăng nhập đã tồn tại
			if (nguoiDungBO.kiemTraTenDangNhapTonTai(tenDangNhap)) {
				request.setAttribute("error", "Tên đăng nhập đã tồn tại!");
				request.setAttribute("hoTen", hoTen);
				request.setAttribute("email", email);
				request.setAttribute("soDienThoai", soDienThoai);
				request.getRequestDispatcher("DangKy.jsp").forward(request, response);
				return;
			}
			
			// Kiểm tra email đã tồn tại
			if (nguoiDungBO.kiemTraEmailTonTai(email)) {
				request.setAttribute("error", "Email đã được sử dụng!");
				request.setAttribute("hoTen", hoTen);
				request.setAttribute("tenDangNhap", tenDangNhap);
				request.setAttribute("soDienThoai", soDienThoai);
				request.getRequestDispatcher("DangKy.jsp").forward(request, response);
				return;
			}
			
			// Đăng ký tài khoản (mật khẩu sẽ được mã hóa trong BO)
			boolean success = nguoiDungBO.dangKy(tenDangNhap, matKhau, hoTen, email, soDienThoai);
			
			if (success) {
				// Đăng ký thành công (tuân thủ MVC)
				HttpSession session = request.getSession();
				session.setAttribute("message", "Đăng ký thành công! Vui lòng đăng nhập.");
				response.sendRedirect("DangNhapController");
			} else {
				request.setAttribute("error", "Đăng ký thất bại! Vui lòng thử lại.");
				request.setAttribute("hoTen", hoTen);
				request.setAttribute("tenDangNhap", tenDangNhap);
				request.setAttribute("email", email);
				request.setAttribute("soDienThoai", soDienThoai);
				request.getRequestDispatcher("DangKy.jsp").forward(request, response);
			}
			
		} catch (Exception e) {
			e.printStackTrace();
			request.setAttribute("error", "Lỗi hệ thống: " + e.getMessage());
			request.setAttribute("hoTen", hoTen);
			request.setAttribute("tenDangNhap", tenDangNhap);
			request.setAttribute("email", email);
			request.setAttribute("soDienThoai", soDienThoai);
			request.getRequestDispatcher("DangKy.jsp").forward(request, response);
		}
	}

}
