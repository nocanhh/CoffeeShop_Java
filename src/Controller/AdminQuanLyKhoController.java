package Controller;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import BO.NguyenLieuBO;
import Modal.NguyenLieu;
import Modal.NguoiDung;

@WebServlet("/AdminQuanLyKhoController")
public class AdminQuanLyKhoController extends HttpServlet {
	private static final long serialVersionUID = 1L;
	NguyenLieuBO nguyenLieuBO = new NguyenLieuBO();

	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		response.setCharacterEncoding("UTF-8");
		
		// Kiểm tra đăng nhập và quyền admin
		HttpSession session = request.getSession();
		NguoiDung nguoiDung = (NguoiDung) session.getAttribute("nguoiDung");
		if (nguoiDung == null || nguoiDung.getMaVaiTro() != 1) {
			response.sendRedirect("DangNhapController");
			return;
		}
		
		String action = request.getParameter("action");
		
		try {
			if (action == null || action.equals("list")) {
				// Hiển thị danh sách nguyên liệu
				ArrayList<NguyenLieu> danhSachNguyenLieu = nguyenLieuBO.layDanhSachNguyenLieu();
				request.setAttribute("danhSachNguyenLieu", danhSachNguyenLieu);
				request.getRequestDispatcher("AdminQuanLyKho.jsp").forward(request, response);
				
			} else if (action.equals("edit")) {
				// Lấy thông tin nguyên liệu để sửa
				int maNguyenLieu = Integer.parseInt(request.getParameter("id"));
				NguyenLieu nguyenLieu = nguyenLieuBO.layNguyenLieuTheoID(maNguyenLieu);
				
				if (nguyenLieu != null) {
					request.setAttribute("nguyenLieuCanSua", nguyenLieu);
					request.setAttribute("action", "edit");
				}
				
				ArrayList<NguyenLieu> danhSachNguyenLieu = nguyenLieuBO.layDanhSachNguyenLieu();
				request.setAttribute("danhSachNguyenLieu", danhSachNguyenLieu);
				request.getRequestDispatcher("AdminQuanLyKho.jsp").forward(request, response);
				
			} else if (action.equals("delete")) {
				// Xóa nguyên liệu
				int maNguyenLieu = Integer.parseInt(request.getParameter("id"));
				boolean success = nguyenLieuBO.xoaNguyenLieu(maNguyenLieu);
				
				if (success) {
					session.setAttribute("messageType", "success");
				} else {
					session.setAttribute("messageType", "danger");
				}
				
				response.sendRedirect("AdminQuanLyKhoController");
			}
			
		} catch (Exception e) {
			e.printStackTrace();
			session.setAttribute("messageType", "danger");
			response.sendRedirect("AdminQuanLyKhoController");
		}
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		response.setCharacterEncoding("UTF-8");
		
		// Kiểm tra đăng nhập và quyền admin
		HttpSession session = request.getSession();
		NguoiDung nguoiDung = (NguoiDung) session.getAttribute("nguoiDung");
		if (nguoiDung == null || nguoiDung.getMaVaiTro() != 1) {
			response.sendRedirect("DangNhapController");
			return;
		}
		
		String action = request.getParameter("action");
		
		try {
			if (action.equals("add")) {
				// Thêm nguyên liệu mới
				String tenNguyenLieu = request.getParameter("tenNguyenLieu");
				double soLuong = Double.parseDouble(request.getParameter("soLuong"));
				String donVi = request.getParameter("donVi");
				
				// Validate
				if (tenNguyenLieu == null || tenNguyenLieu.trim().isEmpty()) {
					session.setAttribute("message", "Tên nguyên liệu không được để trống!");
					session.setAttribute("messageType", "warning");
					response.sendRedirect("AdminQuanLyKhoController");
					return;
				}
				
				if (soLuong < 0) {
					session.setAttribute("message", "Số lượng phải lớn hơn hoặc bằng 0!");
					session.setAttribute("messageType", "warning");
					response.sendRedirect("AdminQuanLyKhoController");
					return;
				}
				
				boolean success = nguyenLieuBO.themNguyenLieu(tenNguyenLieu, soLuong, donVi);
				
				if (success) {
					session.setAttribute("message", "Thêm nguyên liệu thành công!");
					session.setAttribute("messageType", "success");
				} else {
					session.setAttribute("message", "Thêm nguyên liệu thất bại!");
					session.setAttribute("messageType", "danger");
				}
				
			} else if (action.equals("update")) {
				// Cập nhật nguyên liệu
				int maNguyenLieu = Integer.parseInt(request.getParameter("maNguyenLieu"));
				String tenNguyenLieu = request.getParameter("tenNguyenLieu");
				double soLuong = Double.parseDouble(request.getParameter("soLuong"));
				String donVi = request.getParameter("donVi");
				
				// Validate
				if (tenNguyenLieu == null || tenNguyenLieu.trim().isEmpty()) {
					session.setAttribute("message", "Tên nguyên liệu không được để trống!");
					session.setAttribute("messageType", "warning");
					response.sendRedirect("AdminQuanLyKhoController");
					return;
				}
				
				if (soLuong < 0) {
					session.setAttribute("message", "Số lượng phải lớn hơn hoặc bằng 0!");
					session.setAttribute("messageType", "warning");
					response.sendRedirect("AdminQuanLyKhoController");
					return;
				}
				
				boolean success = nguyenLieuBO.capNhatNguyenLieu(maNguyenLieu, tenNguyenLieu, soLuong, donVi);
				
				if (success) {
					session.setAttribute("message", "Cập nhật nguyên liệu thành công!");
					session.setAttribute("messageType", "success");
				} else {
					session.setAttribute("message", "Cập nhật nguyên liệu thất bại!");
					session.setAttribute("messageType", "danger");
				}
			}
			
			response.sendRedirect("AdminQuanLyKhoController");
			
		} catch (Exception e) {
			e.printStackTrace();
			session.setAttribute("message", "Có lỗi xảy ra: " + e.getMessage());
			session.setAttribute("messageType", "danger");
			response.sendRedirect("AdminQuanLyKhoController");
		}
	}
}
