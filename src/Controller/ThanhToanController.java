package Controller;

import java.io.IOException;
import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import BO.GioHangBO;
import DAO.DonHangDAO;
import Modal.GioHang;

/**
 * Servlet implementation class ThanhToanController
 */
@WebServlet("/ThanhToanController")
public class ThanhToanController extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    public ThanhToanController() {
        super();
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		response.setCharacterEncoding("UTF-8");
		
		HttpSession session = request.getSession();
		
		// Lấy giỏ hàng từ session
		GioHangBO gh = (GioHangBO) session.getAttribute("gh");
		
		// Kiểm tra giỏ hàng có rỗng không
		if (gh == null || gh.getDs().isEmpty()) {
			session.setAttribute("error", "Giỏ hàng trống! Vui lòng thêm sản phẩm trước khi thanh toán.");
			response.sendRedirect("MenuController");
			return;
		}
		
		// Kiểm tra đăng nhập (nếu có hệ thống đăng nhập)
		Integer maNguoiDung = (Integer) session.getAttribute("maNguoiDung");
		if (maNguoiDung == null) {
			// Tạm thời dùng maNguoiDung = 1 để test
			// Sau này bạn có thể chuyển về trang đăng nhập
			maNguoiDung = 1;
			session.setAttribute("maNguoiDung", maNguoiDung);
			// response.sendRedirect("Login.jsp");
			// return;
		}
		
		// Tính tổng tiền và số món
		double tongTien = gh.Tong();
		int soMon = gh.DemSoMon();
		
		// Chuyển dữ liệu sang trang thanh toán
		request.setAttribute("dsGioHang", gh.getDs());
		request.setAttribute("tongTien", tongTien);
		request.setAttribute("soMon", soMon);
		request.getRequestDispatcher("ThanhToan.jsp").forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		response.setCharacterEncoding("UTF-8");
		
		HttpSession session = request.getSession();
		
		// Lấy giỏ hàng từ session
		GioHangBO gh = (GioHangBO) session.getAttribute("gh");
		
		if (gh == null || gh.getDs().isEmpty()) {
			session.setAttribute("error", "Giỏ hàng trống!");
			response.sendRedirect("MenuController");
			return;
		}
		
		// Lấy thông tin từ form
		String phuongThucThanhToan = request.getParameter("phuongThucThanhToan");
		String ghiChu = request.getParameter("ghiChu");
		
		// Kiểm tra phương thức thanh toán
		if (phuongThucThanhToan == null || phuongThucThanhToan.isEmpty()) {
			request.setAttribute("error", "Vui lòng chọn phương thức thanh toán!");
			request.setAttribute("dsGioHang", gh.getDs());
			request.setAttribute("tongTien", gh.Tong());
			request.setAttribute("soMon", gh.DemSoMon());
			request.getRequestDispatcher("ThanhToan.jsp").forward(request, response);
			return;
		}
		
		// Lấy mã người dùng
		Integer maNguoiDung = (Integer) session.getAttribute("maNguoiDung");
		if (maNguoiDung == null) {
			maNguoiDung = 1; // Tạm thời
		}
		
		DonHangDAO dhDAO = new DonHangDAO();
		
		try {
			double tongTien = gh.Tong();
			
			// === XỬ LÝ THANH TOÁN TIỀN MẶT ===
			if ("TienMat".equals(phuongThucThanhToan)) {
				int maDonHang = dhDAO.themDonHang(maNguoiDung, tongTien, phuongThucThanhToan, "CHỜ XỬ LÝ");
				
				if (maDonHang > 0) {
					// Bước 2: Thêm chi tiết đơn hàng (từng sản phẩm)
					ArrayList<GioHang> dsGioHang = gh.getDs();
					boolean allSuccess = true;
					
					for (GioHang item : dsGioHang) {
						boolean success = dhDAO.themChiTietDonHang(
							maDonHang, 
							item.getMaSanPham(), 
							(int)item.getSoLuong(), 
							item.getGia()
						);
						
						if (!success) {
							allSuccess = false;
							break;
						}
					}
					
					if (allSuccess) {
						// Bước 3: Xoá giỏ hàng sau khi đặt hàng thành công
						gh.XoaTatCa();
						session.setAttribute("gh", gh);
						session.setAttribute("cartCount", 0);
						
						// Chuyển đến trang xác nhận thành công
						session.setAttribute("successMessage", "Đặt hàng thành công! Mã đơn hàng: #" + maDonHang + " - Vui lòng chờ nhân viên xử lý");
						session.setAttribute("maDonHangVuaTao", maDonHang);
						session.setAttribute("phuongThucThanhToan", phuongThucThanhToan);
						session.setAttribute("tongTienDonHang", tongTien);
						
						// Redirect sang Controller (tuân thủ MVC)
						response.sendRedirect("ThanhToanThanhCongController");
					} else {
						// Nếu có lỗi khi thêm chi tiết, cập nhật trạng thái đơn hàng thành "Huỷ"
						dhDAO.capNhatTrangThai(maDonHang, "Huỷ");
						request.setAttribute("error", "Có lỗi khi xử lý chi tiết đơn hàng!");
						request.setAttribute("dsGioHang", gh.getDs());
						request.setAttribute("tongTien", tongTien);
						request.setAttribute("soMon", gh.DemSoMon());
						request.getRequestDispatcher("ThanhToan.jsp").forward(request, response);
					}
				} else {
					request.setAttribute("error", "Không thể tạo đơn hàng. Vui lòng thử lại!");
					request.setAttribute("dsGioHang", gh.getDs());
					request.setAttribute("tongTien", tongTien);
					request.setAttribute("soMon", gh.DemSoMon());
					request.getRequestDispatcher("ThanhToan.jsp").forward(request, response);
				}
			} 
			// === XỬ LÝ THANH TOÁN QR CODE ===
			else if ("QRCode".equals(phuongThucThanhToan)) {
				int maDonHang = dhDAO.themDonHang(maNguoiDung, tongTien, phuongThucThanhToan, "CHỜ THANH TOÁN");
				
				if (maDonHang > 0) {
					// Bước 2: Thêm chi tiết đơn hàng (từng sản phẩm)
					ArrayList<GioHang> dsGioHang = gh.getDs();
					boolean allSuccess = true;
					
					for (GioHang item : dsGioHang) {
						boolean success = dhDAO.themChiTietDonHang(
							maDonHang, 
							item.getMaSanPham(), 
							(int)item.getSoLuong(), 
							item.getGia()
						);
						
						if (!success) {
							allSuccess = false;
							break;
						}
					}
					
					if (allSuccess) {
						// KHÔNG xóa giỏ hàng, để sau khi QR confirm
						session.setAttribute("maDonHangVuaTao", maDonHang);
						session.setAttribute("phuongThucThanhToan", phuongThucThanhToan);
						session.setAttribute("tongTienDonHang", tongTien);
						
						// Redirect sang Controller (tuân thủ MVC)
						response.sendRedirect("QRPaymentController");
					} else {
						// Nếu có lỗi khi thêm chi tiết, cập nhật trạng thái đơn hàng thành "Huỷ"
						dhDAO.capNhatTrangThai(maDonHang, "Huỷ");
						request.setAttribute("error", "Có lỗi khi xử lý chi tiết đơn hàng!");
						request.setAttribute("dsGioHang", gh.getDs());
						request.setAttribute("tongTien", tongTien);
						request.setAttribute("soMon", gh.DemSoMon());
						request.getRequestDispatcher("ThanhToan.jsp").forward(request, response);
					}
				} else {
					request.setAttribute("error", "Không thể tạo đơn hàng. Vui lòng thử lại!");
					request.setAttribute("dsGioHang", gh.getDs());
					request.setAttribute("tongTien", tongTien);
					request.setAttribute("soMon", gh.DemSoMon());
					request.getRequestDispatcher("ThanhToan.jsp").forward(request, response);
				}
			}
			
		} catch (Exception e) {
			e.printStackTrace();
			request.setAttribute("error", "Lỗi: " + e.getMessage());
			request.setAttribute("dsGioHang", gh.getDs());
			request.setAttribute("tongTien", gh.Tong());
			request.setAttribute("soMon", gh.DemSoMon());
			request.getRequestDispatcher("ThanhToan.jsp").forward(request, response);
		}
	}
}
