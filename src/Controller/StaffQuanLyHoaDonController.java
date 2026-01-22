package Controller;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import BO.HoaDonBO;
import Modal.HoaDon;

/**
 * Controller cho trang quản lý hóa đơn
 */
@WebServlet("/StaffQuanLyHoaDonController")
public class StaffQuanLyHoaDonController extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private HoaDonBO hoaDonBO = new HoaDonBO();
       
    public StaffQuanLyHoaDonController() {
        super();
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		response.setCharacterEncoding("UTF-8");
		
		// Lấy tham số lọc theo ngày (nếu có)
		String tuNgay = request.getParameter("tuNgay");
		String denNgay = request.getParameter("denNgay");
		
		ArrayList<HoaDon> dsHoaDon;
		
		if (tuNgay != null && !tuNgay.isEmpty() && denNgay != null && !denNgay.isEmpty()) {
			dsHoaDon = hoaDonBO.layHoaDonTheoNgay(tuNgay, denNgay);
			request.setAttribute("tuNgay", tuNgay);
			request.setAttribute("denNgay", denNgay);
		} else {
			dsHoaDon = hoaDonBO.layTatCaHoaDon();
		}
		// Tính tổng doanh thu của danh sách hiện tại
		double tongDoanhThuHienTai = 0;
		for (HoaDon hd : dsHoaDon) {
			tongDoanhThuHienTai += hd.getTongTien();
		}
		
		request.setAttribute("dsHoaDon", dsHoaDon);
		request.setAttribute("soLuongHoaDon", dsHoaDon.size());
		request.setAttribute("tongDoanhThuHienTai", tongDoanhThuHienTai);
		
		request.getRequestDispatcher("StaffQuanLyHoaDon.jsp").forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		response.setCharacterEncoding("UTF-8");
		
		String action = request.getParameter("action");
		
		if ("delete".equals(action)) {
			// Xóa hóa đơn
			int maHoaDon = Integer.parseInt(request.getParameter("maHoaDon"));
			
			boolean success = hoaDonBO.xoaHoaDon(maHoaDon);
			
			if (success) {
				request.getSession().setAttribute("messageType", "success");
			} else {
				request.getSession().setAttribute("messageType", "error");
			}
		}
		
		response.sendRedirect("StaffQuanLyHoaDonController");
	}
}
