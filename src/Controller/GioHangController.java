package Controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import BO.GioHangBO;

/**
 * Servlet implementation class GioHangController
 * Updated: 2026-01-09 - Fixed JSON response issue, now using redirect
 */
@WebServlet("/GioHangController")
public class GioHangController extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    public GioHangController() {
        super();
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		response.setCharacterEncoding("UTF-8");
		
		String action = request.getParameter("action");
		HttpSession session = request.getSession();
		
		// Khởi tạo giỏ hàng nếu chưa có
		GioHangBO gh = (GioHangBO) session.getAttribute("gh");
		if (gh == null) {
			gh = new GioHangBO();
			session.setAttribute("gh", gh);
		}
		
		try {
			if ("view".equals(action) || action == null) {
				// view
				double tongTien = gh.Tong();
				int soMon = gh.DemSoMon();
				
				request.setAttribute("dsGioHang", gh.getDs());
				request.setAttribute("tongTien", tongTien);
				request.setAttribute("soMon", soMon);
				request.getRequestDispatcher("GioHang.jsp").forward(request, response);
				
			} else if ("delete".equals(action)) {
				// delete
				int maSanPham = Integer.parseInt(request.getParameter("maSanPham"));
				gh.Xoa(maSanPham);
				session.setAttribute("gh", gh);
				session.setAttribute("message", "Đã xoá sản phẩm khỏi giỏ hàng!");
				response.sendRedirect("GioHangController?action=view");
				
			} else if ("clear".equals(action)) {
				// clear
				gh.XoaTatCa();
				session.setAttribute("gh", gh);
				session.setAttribute("message", "Đã xoá toàn bộ giỏ hàng!");
				response.sendRedirect("GioHangController?action=view");
				
			} else if ("count".equals(action)) {
				// Trả về số lượng sản phẩm trong giỏ hàng (cho AJAX)
				int soMon = gh.DemSoMon();
				response.setContentType("application/json");
				response.setCharacterEncoding("UTF-8");
				response.getWriter().write("{\"count\": " + soMon + "}");
			}
			
		} catch (Exception e) {
			e.printStackTrace();
			request.setAttribute("error", "Lỗi " + e.getMessage());
			request.getRequestDispatcher("GioHang.jsp").forward(request, response);
		}
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		response.setCharacterEncoding("UTF-8");
		
		String action = request.getParameter("action");
		HttpSession session = request.getSession();
		
		// Khoi tao
		GioHangBO gh = (GioHangBO) session.getAttribute("gh");
		if (gh == null) {
			gh = new GioHangBO();
			session.setAttribute("gh", gh);
		}
		
		try {
			if ("add".equals(action)) {
				// Them san pham vao gio
				int maSanPham = Integer.parseInt(request.getParameter("maSanPham"));
				String tenSanPham = request.getParameter("tenSanPham");
				String anh = request.getParameter("anh");
				double gia = Double.parseDouble(request.getParameter("gia"));
				int soLuong = Integer.parseInt(request.getParameter("soLuong"));
				
				gh.Them(maSanPham, tenSanPham, anh, gia, soLuong);
				session.setAttribute("gh", gh);
				
				// Cap nhat san pham trong session
				int soMon = gh.DemSoMon();
				session.setAttribute("cartCount", soMon);
				session.setAttribute("message", "Đã thêm \"" + tenSanPham + "\" vào giỏ hàng!");
				
				// Redirect về trang menu
				response.sendRedirect("MenuController");
				
			} else if ("update".equals(action)) {
				// Cap nhat
				int maSanPham = Integer.parseInt(request.getParameter("maSanPham"));
				int soLuong = Integer.parseInt(request.getParameter("soLuong"));
				
				if (soLuong <= 0) {
					gh.Xoa(maSanPham);
					session.setAttribute("message", "Đã xoá sản phẩm khỏi giỏ hàng!");
				} else {
					gh.CapNhatSoLuong(maSanPham, soLuong);
					session.setAttribute("message", "Đã cập nhật số lượng");
				}
				
				session.setAttribute("gh", gh);
				response.sendRedirect("GioHangController?action=view");
			}
			
		} catch (Exception e) {
			e.printStackTrace();
			session.setAttribute("error", "Lỗi " + e.getMessage());
			response.sendRedirect("GioHangController?action=view");
		}
	}
}
