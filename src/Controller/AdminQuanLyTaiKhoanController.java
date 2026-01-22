package Controller;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import BO.NguoiDungBO;
import Modal.NguoiDung;

/**
 * Servlet implementation class AdminQuanLyTaiKhoanController
 */
@WebServlet("/AdminQuanLyTaiKhoanController")
public class AdminQuanLyTaiKhoanController extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private NguoiDungBO nguoiDungBO = new NguoiDungBO();
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public AdminQuanLyTaiKhoanController() {
        super();
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		response.setCharacterEncoding("UTF-8");
		
		// Kiểm tra quyền Admin
		HttpSession session = request.getSession();
		NguoiDung nguoiDung = (NguoiDung) session.getAttribute("nguoiDung");
		
		String action = request.getParameter("action");
		
		try {
			if (action == null || action.equals("list")) {
				// Hiển thị danh sách người dùng
				ArrayList<NguoiDung> danhSachNguoiDung = nguoiDungBO.layDanhSachNguoiDung();
				request.setAttribute("danhSachNguoiDung", danhSachNguoiDung);
				request.getRequestDispatcher("AdminQuanLyTaiKhoan.jsp").forward(request, response);
				
			} else if (action.equals("edit")) {
				// Lấy thông tin người dùng để sửa
				int maNguoiDung = Integer.parseInt(request.getParameter("id"));
				NguoiDung nguoiDungCanSua = nguoiDungBO.layNguoiDungTheoID(maNguoiDung);
				
				// Ngăn chặn sửa tài khoản admin
				if (nguoiDungCanSua != null && nguoiDungCanSua.getMaVaiTro() == 1) {
					session.setAttribute("message", "Không thể chỉnh sửa tài khoản Admin!");
					session.setAttribute("messageType", "danger");
					response.sendRedirect("AdminQuanLyTaiKhoanController");
					return;
				}
				
				if (nguoiDungCanSua != null) {
					request.setAttribute("nguoiDungCanSua", nguoiDungCanSua);
					request.setAttribute("action", "edit");
				}
				
				ArrayList<NguoiDung> danhSachNguoiDung = nguoiDungBO.layDanhSachNguoiDung();
				request.setAttribute("danhSachNguoiDung", danhSachNguoiDung);
				request.getRequestDispatcher("AdminQuanLyTaiKhoan.jsp").forward(request, response);
				
			} else if (action.equals("delete")) {
				// Xóa người dùng (xóa mềm)
				int maNguoiDung = Integer.parseInt(request.getParameter("id"));
				
				// Ngăn chặn xóa tài khoản admin
				NguoiDung nguoiDungCanXoa = nguoiDungBO.layNguoiDungTheoID(maNguoiDung);
				if (nguoiDungCanXoa != null && nguoiDungCanXoa.getMaVaiTro() == 1) {
					session.setAttribute("message", "Không thể xóa tài khoản Admin!");
					session.setAttribute("messageType", "danger");
					response.sendRedirect("AdminQuanLyTaiKhoanController");
					return;
				}
				
				boolean ketQua = nguoiDungBO.xoaNguoiDung(maNguoiDung);
				
				if (ketQua) {
					session.setAttribute("message", "Đã xóa người dùng thành công!");
					session.setAttribute("messageType", "success");
				} else {
					session.setAttribute("message", "Xóa người dùng thất bại!");
					session.setAttribute("messageType", "danger");
				}
				
				response.sendRedirect("AdminQuanLyTaiKhoanController");
			}
			
		} catch (Exception e) {
			e.printStackTrace();
			session.setAttribute("message", "Lỗi: " + e.getMessage());
			session.setAttribute("messageType", "danger");
			response.sendRedirect("AdminQuanLyTaiKhoanController");
		}
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		response.setCharacterEncoding("UTF-8");
		
		// Kiểm tra quyền Admin
		HttpSession session = request.getSession();
		NguoiDung nguoiDung = (NguoiDung) session.getAttribute("nguoiDung");

		
		String action = request.getParameter("action");
		
		try {
			if (action.equals("add")) {
				// Thêm người dùng mới
				String tenDangNhap = request.getParameter("tenDangNhap");
				String matKhau = request.getParameter("matKhau");
				String hoTen = request.getParameter("hoTen");
				String email = request.getParameter("email");
				String soDienThoai = request.getParameter("soDienThoai");
				int maVaiTro = Integer.parseInt(request.getParameter("maVaiTro"));
				
				// Validation
				if (tenDangNhap == null || tenDangNhap.trim().isEmpty() ||
					matKhau == null || matKhau.trim().isEmpty() ||
					hoTen == null || hoTen.trim().isEmpty() ||
					email == null || email.trim().isEmpty()) {
					
					session.setAttribute("message", "Vui lòng điền đầy đủ thông tin bắt buộc!");
					session.setAttribute("messageType", "warning");
					response.sendRedirect("AdminQuanLyTaiKhoanController");
					return;
				}
				
				boolean ketQua = nguoiDungBO.themNguoiDung(tenDangNhap, matKhau, hoTen, 
														   email, soDienThoai, maVaiTro);
				
				if (ketQua) {
					session.setAttribute("message", "Thêm người dùng thành công!");
					session.setAttribute("messageType", "success");
				} else {
					session.setAttribute("message", "Thêm người dùng thất bại! Tên đăng nhập hoặc email đã tồn tại.");
					session.setAttribute("messageType", "danger");
				}
				
			} else if (action.equals("update")) {
				// Cập nhật thông tin người dùng
				int maNguoiDung = Integer.parseInt(request.getParameter("maNguoiDung"));
				
				// Ngăn chặn cập nhật tài khoản admin
				NguoiDung nguoiDungKiemTra = nguoiDungBO.layNguoiDungTheoID(maNguoiDung);
				if (nguoiDungKiemTra != null && nguoiDungKiemTra.getMaVaiTro() == 1) {
					session.setAttribute("message", "Không thể cập nhật tài khoản Admin!");
					session.setAttribute("messageType", "danger");
					response.sendRedirect("AdminQuanLyTaiKhoanController");
					return;
				}
				
				String hoTen = request.getParameter("hoTen");
				String email = request.getParameter("email");
				String soDienThoai = request.getParameter("soDienThoai");
				int maVaiTro = Integer.parseInt(request.getParameter("maVaiTro"));
				boolean trangThai = request.getParameter("trangThai") != null;
				
				// Validation
				if (hoTen == null || hoTen.trim().isEmpty() ||
					email == null || email.trim().isEmpty()) {
					
					session.setAttribute("message", "Vui lòng điền đầy đủ thông tin bắt buộc!");
					session.setAttribute("messageType", "warning");
					response.sendRedirect("AdminQuanLyTaiKhoanController?action=edit&id=" + maNguoiDung);
					return;
				}
				
				NguoiDung nguoiDungCanSua = nguoiDungBO.layNguoiDungTheoID(maNguoiDung);
				if (nguoiDungCanSua != null) {
					nguoiDungCanSua.setHoTen(hoTen);
					nguoiDungCanSua.setEmail(email);
					nguoiDungCanSua.setSoDienThoai(soDienThoai);
					nguoiDungCanSua.setMaVaiTro(maVaiTro);
					nguoiDungCanSua.setTrangThai(trangThai);
					
					boolean ketQua = nguoiDungBO.capNhatNguoiDung(nguoiDungCanSua);
					
					if (ketQua) {
						session.setAttribute("message", "Cập nhật thông tin người dùng thành công!");
						session.setAttribute("messageType", "success");
					} else {
						session.setAttribute("message", "Cập nhật thất bại! Email có thể đã tồn tại.");
						session.setAttribute("messageType", "danger");
					}
				}
				
			} else if (action.equals("changePassword")) {
				// Đổi mật khẩu
				int maNguoiDung = Integer.parseInt(request.getParameter("maNguoiDung"));
				
				// Ngăn chặn đổi mật khẩu tài khoản admin
				NguoiDung nguoiDungKiemTra = nguoiDungBO.layNguoiDungTheoID(maNguoiDung);
				if (nguoiDungKiemTra != null && nguoiDungKiemTra.getMaVaiTro() == 1) {
					session.setAttribute("message", "Không thể đổi mật khẩu tài khoản Admin!");
					session.setAttribute("messageType", "danger");
					response.sendRedirect("AdminQuanLyTaiKhoanController");
					return;
				}
				
				String matKhauMoi = request.getParameter("matKhauMoi");
				
				if (matKhauMoi == null || matKhauMoi.trim().isEmpty()) {
					session.setAttribute("message", "Vui lòng nhập mật khẩu mới!");
					session.setAttribute("messageType", "warning");
					response.sendRedirect("AdminQuanLyTaiKhoanController?action=edit&id=" + maNguoiDung);
					return;
				}
				
				boolean ketQua = nguoiDungBO.doiMatKhau(maNguoiDung, matKhauMoi);
				
				if (ketQua) {
					session.setAttribute("message", "Đổi mật khẩu thành công!");
					session.setAttribute("messageType", "success");
				} else {
					session.setAttribute("message", "Đổi mật khẩu thất bại!");
					session.setAttribute("messageType", "danger");
				}
			}
			
			response.sendRedirect("AdminQuanLyTaiKhoanController");
			
		} catch (Exception e) {
			e.printStackTrace();
			session.setAttribute("message", "Lỗi: " + e.getMessage());
			session.setAttribute("messageType", "danger");
			response.sendRedirect("AdminQuanLyTaiKhoanController");
		}
	}

}
