package Controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * Servlet implementation class DangXuatController (LogoutController)
 */
@WebServlet("/DangXuatController")
public class DangXuatController extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    public DangXuatController() {
        super();
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		// Xóa session
		HttpSession session = request.getSession(false);
		
		if (session != null) {
			// Xóa toàn bộ session
			session.invalidate();
		}
		
		// Redirect về trang đăng nhập với thông báo (tuân thủ MVC)
		request.getSession().setAttribute("message", "Đăng xuất thành công!");
		response.sendRedirect("DangNhapController");
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		doGet(request, response);
	}
}
