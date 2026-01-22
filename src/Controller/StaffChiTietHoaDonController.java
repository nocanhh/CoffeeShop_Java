package Controller;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import BO.HoaDonBO;
import Modal.ChiTietHoaDon;
import Modal.HoaDon;

/**
 * Controller cho trang xem chi tiết hóa đơn
 */
@WebServlet("/StaffChiTietHoaDonController")
public class StaffChiTietHoaDonController extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private HoaDonBO hoaDonBO = new HoaDonBO();
       
    public StaffChiTietHoaDonController() {
        super();
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		response.setCharacterEncoding("UTF-8");
		
		// Lấy mã hóa đơn từ parameter
		String maHoaDonStr = request.getParameter("maHoaDon");
		
		if (maHoaDonStr == null || maHoaDonStr.isEmpty()) {
			response.sendRedirect("StaffQuanLyHoaDonController");
			return;
		}
		
		int maHoaDon = Integer.parseInt(maHoaDonStr);
		
		// Lấy thông tin hóa đơn
		HoaDon hoaDon = hoaDonBO.layHoaDonTheoMa(maHoaDon);
		
		if (hoaDon == null) {
			request.getSession().setAttribute("message", "Không tìm thấy hóa đơn!");
			request.getSession().setAttribute("messageType", "error");
			response.sendRedirect("StaffQuanLyHoaDonController");
			return;
		}
		
		// Lấy chi tiết hóa đơn
		ArrayList<ChiTietHoaDon> dsChiTiet = hoaDonBO.layChiTietHoaDon(hoaDon.getMaDonHang());
		
		request.setAttribute("hoaDon", hoaDon);
		request.setAttribute("dsChiTiet", dsChiTiet);
		
		request.getRequestDispatcher("StaffChiTietHoaDon.jsp").forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		doGet(request, response);
	}
}
