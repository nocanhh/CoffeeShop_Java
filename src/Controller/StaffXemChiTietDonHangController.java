package Controller;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import BO.DonHangBO;
import BO.BanBO;
import BO.HoaDonBO;
import Modal.DonHang;
import Modal.ChiTietDonHang;
import Modal.Ban;

@WebServlet("/StaffXemChiTietDonHangController")
public class StaffXemChiTietDonHangController extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private DonHangBO donHangBO = new DonHangBO();
	private BanBO banBO = new BanBO();
	private HoaDonBO hoaDonBO = new HoaDonBO();
       
    public StaffXemChiTietDonHangController() {
        super();
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		response.setCharacterEncoding("UTF-8");
		
		HttpSession session = request.getSession();
		
		// Lấy mã đơn hàng
		String maDonHangStr = request.getParameter("maDonHang");
		if (maDonHangStr == null || maDonHangStr.isEmpty()) {
			session.setAttribute("messageType", "error");
			response.sendRedirect("StaffQuanLyDonHangController");
			return;
		}
		
		int maDonHang = Integer.parseInt(maDonHangStr);
		
		// Lấy thông tin đơn hàng
		DonHang donHang = donHangBO.layDonHangTheoMa(maDonHang);
		if (donHang == null) {
			session.setAttribute("messageType", "error");
			response.sendRedirect("StaffQuanLyDonHangController");
			return;
		}
		
		// Lấy chi tiết sản phẩm
		ArrayList<ChiTietDonHang> dsChiTiet = donHangBO.layChiTietDonHang(maDonHang);
		
		// Lấy danh sách bàn trống (nếu cần gán bàn)
		ArrayList<Ban> dsBanTrong = banBO.layBanTrong();
		
		request.setAttribute("donHang", donHang);
		request.setAttribute("dsChiTiet", dsChiTiet);
		request.setAttribute("dsBanTrong", dsBanTrong);
		
		request.getRequestDispatcher("StaffXemChiTietDonHang.jsp").forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		response.setCharacterEncoding("UTF-8");
		
		HttpSession session = request.getSession();
		String action = request.getParameter("action");
		int maDonHang = Integer.parseInt(request.getParameter("maDonHang"));
		
		if ("updateStatus".equals(action)) {
			// Cập nhật trạng thái đơn hàng
			String trangThaiMoi = request.getParameter("trangThaiMoi");
			boolean success = donHangBO.capNhatTrangThai(maDonHang, trangThaiMoi);
			
			if (success) {
				// Nếu trạng thái là HOÀN THÀNH, tạo hóa đơn
				if ("HOÀN THÀNH".equalsIgnoreCase(trangThaiMoi)) {
					// Kiểm tra xem đã có hóa đơn chưa
					if (!donHangBO.kiemTraDaCoHoaDon(maDonHang)) {
						int maHoaDon = donHangBO.taoHoaDonTuDonHang(maDonHang);
						if (maHoaDon > 0) {
							session.setAttribute("messageType", "success");
						} else {
							session.setAttribute("messageType", "warning");
						}
					} else {
						session.setAttribute("message", "Đơn hàng đã hoàn thành!");
						session.setAttribute("messageType", "success");
					}
				} else {
					session.setAttribute("messageType", "success");
				}
			} else {
				session.setAttribute("messageType", "error");
			}
			
		} else if ("ganBan".equals(action)) {
			// Gán bàn cho đơn hàng
			int maBan = Integer.parseInt(request.getParameter("maBan"));
			
			// Kiểm tra bàn có trạng thái "Trống" hay không
			Ban ban = banBO.layBanTheoMa(maBan);
			if (ban == null || !"Trống".equalsIgnoreCase(ban.getTrangThai())) {
				session.setAttribute("messageType", "error");
				response.sendRedirect("StaffXemChiTietDonHangController?maDonHang=" + maDonHang);
				return;
			}
			
			boolean success = donHangBO.ganBanChoDonHang(maDonHang, maBan);
			
			if (success) {
				session.setAttribute("messageType", "success");
			} else {
				session.setAttribute("messageType", "error");
			}
		}
		
		// Redirect về trang chi tiết
		response.sendRedirect("StaffXemChiTietDonHangController?maDonHang=" + maDonHang);
	}
}
