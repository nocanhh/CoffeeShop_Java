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
import Modal.DonHang;
import Modal.NguoiDung;

/**
 * Controller cho trang trạng thái đơn hàng ĐANG PHA CHẾ
 */
@WebServlet("/StaffTrangThaiDonHangController")
public class StaffTrangThaiDonHangController extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private DonHangBO donHangBO = new DonHangBO();
       
    public StaffTrangThaiDonHangController() {
        super();
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		response.setCharacterEncoding("UTF-8");
		
		// Lấy đơn hàng đang pha chế
		ArrayList<DonHang> dsDangPhaChe = donHangBO.layDonHangTheoTrangThai("Đang pha chế");
		
		// Lấy danh sách bàn
		ArrayList<String[]> dsBan = donHangBO.layDanhSachBan();
		
		request.setAttribute("dsDangPhaChe", dsDangPhaChe);
		request.setAttribute("countDangPhaChe", dsDangPhaChe.size());
		request.setAttribute("dsBan", dsBan);
		
		request.getRequestDispatcher("StaffTrangThaiDonHang.jsp").forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		response.setCharacterEncoding("UTF-8");
		
		String action = request.getParameter("action");
		
		if ("updateStatus".equals(action)) {
			// Cập nhật trạng thái (hoàn thành)
			int maDonHang = Integer.parseInt(request.getParameter("maDonHang"));
			String trangThaiMoi = request.getParameter("trangThaiMoi");
			
			boolean success = donHangBO.capNhatTrangThai(maDonHang, trangThaiMoi);
			
			if (success) {
				// Nếu trạng thái là "Hoàn thành", tự động tạo hóa đơn
				if ("Hoàn thành".equals(trangThaiMoi)) {
					// Kiểm tra xem đã có hóa đơn chưa
					if (!donHangBO.kiemTraDaCoHoaDon(maDonHang)) {
						int maHoaDon = donHangBO.taoHoaDonTuDonHang(maDonHang);
						if (maHoaDon > 0) {
							request.getSession().setAttribute("message", "Đơn hàng đã hoàn thành và hóa đơn #" + maHoaDon + " đã được tạo!");
						} else {
							request.getSession().setAttribute("message", "Đơn hàng đã hoàn thành nhưng tạo hóa đơn thất bại!");
						}
					} else {
						request.getSession().setAttribute("message", "Đơn hàng đã hoàn thành!");
					}
				} else {
					request.getSession().setAttribute("message", "Cập nhật trạng thái thành công!");
				}
				request.getSession().setAttribute("messageType", "success");
			} else {
				request.getSession().setAttribute("message", "Cập nhật thất bại!");
				request.getSession().setAttribute("messageType", "error");
			}
		} else if ("assignTable".equals(action)) {
			// Gán bàn
			int maDonHang = Integer.parseInt(request.getParameter("maDonHang"));
			int maBan = Integer.parseInt(request.getParameter("maBan"));
			
			boolean success = donHangBO.ganBanChoDonHang(maDonHang, maBan);
			
			if (success) {
				request.getSession().setAttribute("message", "Gán bàn thành công!");
				request.getSession().setAttribute("messageType", "success");
			} else {
				request.getSession().setAttribute("message", "Gán bàn thất bại!");
				request.getSession().setAttribute("messageType", "error");
			}
		}
		
		response.sendRedirect("StaffTrangThaiDonHangController");
	}
}
