package Controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * Controller hiển thị trang thanh toán QR Code
 * Tuân thủ mô hình MVC
 */
@WebServlet("/QRPaymentController")
public class QRPaymentController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		response.setCharacterEncoding("UTF-8");
		
		// Kiểm tra đăng nhập
		HttpSession session = request.getSession();
		if (session.getAttribute("nguoiDung") == null) {
			response.sendRedirect("DangNhapController");
			return;
		}
		
		// Kiểm tra có mã đơn hàng không
		Integer maDonHang = (Integer) session.getAttribute("maDonHangVuaTao");
		if (maDonHang == null) {
			response.sendRedirect("GioHangController");
			return;
		}
		
		// Forward sang trang JSP hiển thị QR
		request.getRequestDispatcher("QRPayment.jsp").forward(request, response);
	}
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		doGet(request, response);
	}
}
