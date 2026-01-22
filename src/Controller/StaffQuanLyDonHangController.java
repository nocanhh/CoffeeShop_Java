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
 * Controller cho trang quản lý đơn hàng
 */
@WebServlet("/StaffQuanLyDonHangController")
public class StaffQuanLyDonHangController extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private DonHangBO donHangBO = new DonHangBO();
       
    public StaffQuanLyDonHangController() {
        super();
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		response.setCharacterEncoding("UTF-8");
		
		// Lấy tất cả đơn hàng
		ArrayList<DonHang> dsDonHang = donHangBO.layTatCaDonHang();
		
		// Đếm số đơn hàng theo trạng thái
		int countChoXuLy = 0;
		int countDangPhaCheTrangThai = 0;
		int countHoanThanh = 0;
		int countHuy = 0;
		
		for (DonHang dh : dsDonHang) {
			String trangThai = dh.getTrangThai();
			if ("Chờ xử lý".equals(trangThai)) {
				countChoXuLy++;
			} else if ("Đang pha chế".equals(trangThai)) {
				countDangPhaCheTrangThai++;
			} else if ("Hoàn thành".equals(trangThai)) {
				countHoanThanh++;
			} else if ("Hủy".equals(trangThai)) {
				countHuy++;
			}
		}
		
		request.setAttribute("dsDonHang", dsDonHang);
		request.setAttribute("countChoXuLy", countChoXuLy);
		request.setAttribute("countDangPhaChe", countDangPhaCheTrangThai);
		request.setAttribute("countHoanThanh", countHoanThanh);
		request.setAttribute("countHuy", countHuy);
		
		request.getRequestDispatcher("StaffQuanLyDonHang.jsp").forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		response.setCharacterEncoding("UTF-8");
		
		String action = request.getParameter("action");
		
		// Xử lý cập nhật trạng thái
		if ("updateStatus".equals(action)) {
			int maDonHang = Integer.parseInt(request.getParameter("maDonHang"));
			String trangThaiMoi = request.getParameter("trangThaiMoi");
			
			boolean success = donHangBO.capNhatTrangThai(maDonHang, trangThaiMoi);
			
			if (success) {
				request.getSession().setAttribute("message", "Cập nhật trạng thái đơn hàng thành công!");
				request.getSession().setAttribute("messageType", "success");
			} else {
				request.getSession().setAttribute("message", "Cập nhật trạng thái thất bại!");
				request.getSession().setAttribute("messageType", "error");
			}
		}
		
		response.sendRedirect("StaffQuanLyDonHangController");
	}
}
