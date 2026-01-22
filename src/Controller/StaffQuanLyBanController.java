package Controller;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import BO.BanBO;
import Modal.Ban;

/**
 * Controller cho trang quản lý bàn
 */
@WebServlet("/StaffQuanLyBanController")
public class StaffQuanLyBanController extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private BanBO banBO = new BanBO();
       
    public StaffQuanLyBanController() {
        super();
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		response.setCharacterEncoding("UTF-8");
		
		// Lấy danh sách tất cả bàn
		ArrayList<Ban> dsBan = banBO.layTatCaBan();
		
		// Đếm số lượng bàn theo trạng thái
		int soBanTrong = banBO.demBanTheoTrangThai("Trống");
		int soBanDangDung = banBO.demBanTheoTrangThai("Đang sử dụng");
		
		request.setAttribute("dsBan", dsBan);
		request.setAttribute("tongSoBan", dsBan.size());
		request.setAttribute("soBanTrong", soBanTrong);
		request.setAttribute("soBanDangDung", soBanDangDung);
		
		request.getRequestDispatcher("StaffQuanLyBan.jsp").forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		response.setCharacterEncoding("UTF-8");
		
		String action = request.getParameter("action");
		
		if ("add".equals(action)) {
			// Thêm bàn mới
			String tenBan = request.getParameter("tenBan");
			String trangThai = request.getParameter("trangThai");
			
			int maBan = banBO.themBan(tenBan, trangThai);
			
			if (maBan > 0) {
				request.getSession().setAttribute("message", "Thêm bàn thành công!");
				request.getSession().setAttribute("messageType", "success");
			} else {
				request.getSession().setAttribute("message", "Thêm bàn thất bại!");
				request.getSession().setAttribute("messageType", "error");
			}
			
		} else if ("edit".equals(action)) {
			// Cập nhật bàn
			int maBan = Integer.parseInt(request.getParameter("maBan"));
			String tenBan = request.getParameter("tenBan");
			String trangThai = request.getParameter("trangThai");
			
			boolean success = banBO.capNhatBan(maBan, tenBan, trangThai);
			
			if (success) {
				request.getSession().setAttribute("messageType", "success");
			} else {
				request.getSession().setAttribute("messageType", "error");
			}
			
		} else if ("delete".equals(action)) {
			// Xóa bàn
			int maBan = Integer.parseInt(request.getParameter("maBan"));
			
			boolean success = banBO.xoaBan(maBan);
			
			if (success) {
				request.getSession().setAttribute("messageType", "success");
			} else {
				request.getSession().setAttribute("message", "Xóa bàn thất bại! Có thể bàn đang được sử dụng.");
				request.getSession().setAttribute("messageType", "error");
			}
			
		} else if ("updateStatus".equals(action)) {
			// Cập nhật trạng thái
			int maBan = Integer.parseInt(request.getParameter("maBan"));
			String trangThai = request.getParameter("trangThai");
			
			boolean success = banBO.capNhatTrangThai(maBan, trangThai);
			
			if (success) {
				request.getSession().setAttribute("messageType", "success");
			} else {
				request.getSession().setAttribute("messageType", "error");
			}
		}
		
		response.sendRedirect("StaffQuanLyBanController");
	}
}
