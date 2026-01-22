package Controller;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import BO.GioHangBO;
import DAO.DonHangDAO;

/**
 * Servlet xử lý xác nhận thanh toán QR Code
 * Được gọi sau 15 giây từ trang QRPayment.jsp
 */
@WebServlet("/XacNhanThanhToanQRController")
public class XacNhanThanhToanQRController extends HttpServlet {
	private static final long serialVersionUID = 1L;
    
    public XacNhanThanhToanQRController() {
        super();
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		doPost(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		
		request.setCharacterEncoding("UTF-8");
		response.setCharacterEncoding("UTF-8");
		response.setContentType("application/json; charset=UTF-8");
		
		HttpSession session = request.getSession();
		PrintWriter out = response.getWriter();
		
		try {
			// Lấy mã đơn hàng từ session
			Integer maDonHang = (Integer) session.getAttribute("maDonHangVuaTao");
			
			if (maDonHang == null) {
				out.print("{\"success\": false, \"message\": \"Không tìm thấy thông tin đơn hàng\"}");
				out.flush();
				return;
			}
			
			// Cập nhật trạng thái đơn hàng từ "CHỜ THANH TOÁN" thành "CHỜ XỬ LÝ"
			DonHangDAO dhDAO = new DonHangDAO();
			boolean updated = dhDAO.capNhatTrangThai(maDonHang, "CHỜ XỬ LÝ");
			
			if (updated) {
				// Xóa giỏ hàng sau khi thanh toán thành công
				GioHangBO gh = (GioHangBO) session.getAttribute("gh");
				if (gh != null) {
					gh.XoaTatCa();
					session.setAttribute("gh", gh);
					session.setAttribute("cartCount", 0);
				}
				
				// Lưu thông báo thành công vào session
				session.setAttribute("successMessage", "Thanh toán QR Code thành công! Mã đơn hàng: #" + maDonHang + " - Vui lòng chờ nhân viên xử lý");
				
				// Trả về JSON response thành công
				out.print("{\"success\": true, \"message\": \"Thanh toán thành công\", \"maDonHang\": " + maDonHang + "}");
			} else {
				out.print("{\"success\": false, \"message\": \"Không thể cập nhật trạng thái đơn hàng. Vui lòng liên hệ quản trị viên.\"}");
			}
			
		} catch (Exception e) {
			e.printStackTrace();
			out.print("{\"success\": false, \"message\": \"Lỗi hệ thống: " + e.getMessage() + "\"}");
		} finally {
			out.flush();
			out.close();
		}
	}
}
