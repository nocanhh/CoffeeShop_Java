package Controller;

import java.io.IOException;
import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import BO.LichSuBO;
import Modal.LichSu;

/**
 * Servlet implementation class LichSuMuaHangController
 */
@WebServlet("/LichSuMuaHangController")
public class LichSuMuaHangController extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    public LichSuMuaHangController() {
        super();
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		response.setCharacterEncoding("UTF-8");
		
		HttpSession session = request.getSession();
		
		// Kiểm tra đăng nhập (nếu có)
		Integer maNguoiDung = (Integer) session.getAttribute("maNguoiDung");
		if (maNguoiDung == null) {
			// Nếu chưa đăng nhập, giả sử maNguoiDung = 1 để test
			// Sau này bạn có thể chuyển về trang đăng nhập
			maNguoiDung = 1;
			// response.sendRedirect("Login.jsp");
			// return;
		}
		
		LichSuBO lsBO = new LichSuBO();
		
		try {
			// Hiển thị tất cả lịch sử mua hàng
			ArrayList<LichSu> dsLichSu = lsBO.getLichSuByMaNguoiDung(maNguoiDung);
			
			// Tính tổng tiền (không tính đơn bị huỷ)
			double tongTien = lsBO.getTongTienDaMua(maNguoiDung);
			
			// Đếm số đơn hàng
			int soDonHang = lsBO.getSoDonHang(maNguoiDung);
			
			request.setAttribute("dsLichSu", dsLichSu);
			request.setAttribute("tongTien", tongTien);
			request.setAttribute("soDonHang", soDonHang);
			request.getRequestDispatcher("LichSuMuaHang.jsp").forward(request, response);
			
		} catch (Exception e) {
			e.printStackTrace();
			request.setAttribute("error", "Lỗi: " + e.getMessage());
			request.getRequestDispatcher("LichSuMuaHang.jsp").forward(request, response);
		}
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		doGet(request, response);
	}
}
