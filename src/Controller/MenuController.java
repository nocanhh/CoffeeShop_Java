package Controller;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import BO.SanPhamBO;
import BO.LoaiBO;
import Modal.SanPham;
import Modal.Loai;

/**
 * Servlet implementation class MenuController
 */
@WebServlet("/MenuController")
public class MenuController extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public MenuController() {
        super();
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		try {
			// Set encoding
			request.setCharacterEncoding("UTF-8");
			response.setCharacterEncoding("UTF-8");
			
			// Get filter parameter
			String loaiParam = request.getParameter("loai");
			
			// Get data from BO
			SanPhamBO spBO = new SanPhamBO();
			LoaiBO loaiBO = new LoaiBO();
			ArrayList<SanPham> dsSanPham;
			
			// Lấy danh sách loại từ database
			ArrayList<Loai> dsLoai = loaiBO.getloai();
			
			if (loaiParam != null && !loaiParam.isEmpty()) {
				int maLoai = Integer.parseInt(loaiParam);
				dsSanPham = spBO.getDanhSachSanPhamTheoLoai(maLoai);
				request.setAttribute("selectedLoai", maLoai);
			} else {
				dsSanPham = spBO.getDanhSachSanPham();
			}
			
			// Set attribute to request
			request.setAttribute("dsSanPham", dsSanPham);
			request.setAttribute("dsLoai", dsLoai);
			
			// Forward to Menu.jsp
			request.getRequestDispatcher("Menu.jsp").forward(request, response);
			
		} catch (Exception e) {
			e.printStackTrace();
			response.getWriter().println("Error: " + e.getMessage());
		}
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		doGet(request, response);
	}

}
