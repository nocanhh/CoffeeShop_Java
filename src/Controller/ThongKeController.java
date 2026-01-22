package Controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.google.gson.Gson;

import BO.ThongKeDonHangBO;
import BO.SanPhamBanChayBO;
import Modal.ThongKeDonHang;
import Modal.SanPhamBanChay;

/**
 * Servlet implementation class ThongKeController
 * Xử lý các request thống kê đơn hàng theo GIO, NGAY, THANG
 */
@WebServlet("/ThongKeController")
public class ThongKeController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ThongKeDonHangBO bo = new ThongKeDonHangBO();
    private SanPhamBanChayBO sanPhamBO = new SanPhamBanChayBO();
    private Gson gson = new Gson();

    /**
     * @see HttpServlet#HttpServlet()
     */
    public ThongKeController() {
        super();
    }

    /**
     * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse
     *      response)
     *      Xử lý request với query parameters: ?loai=GIO hoặc ?loai=NGAY hoặc
     *      ?loai=THANG
     */
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Set encoding
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        try {
            // Lấy tham số từ query string
            String loaiThongKe = request.getParameter("loai");
            String date = request.getParameter("date");
            String month = request.getParameter("month");
            String year = request.getParameter("year");

            // Nếu không có tham số, mặc định là NGAY
            if (loaiThongKe == null || loaiThongKe.trim().isEmpty()) {
                loaiThongKe = "NGAY";
            }
            
            System.out.println("Loại thống kê: " + loaiThongKe);
            System.out.println("Date: " + date + ", Month: " + month + ", Year: " + year);
            
            // Gọi BO để lấy dữ liệu
            List<ThongKeDonHang> danhSachThongKe = bo.layThongKeDonHang(loaiThongKe, date, month, year);
            
            // Lấy top 5 sản phẩm bán chạy trong tháng qua
            List<SanPhamBanChay> topSanPham = sanPhamBO.getTop5SanPhamBanChay();

            // Set dữ liệu vào request attribute
            request.setAttribute("danhSachThongKe", danhSachThongKe);
            request.setAttribute("loaiThongKe", loaiThongKe);
            request.setAttribute("topSanPham", topSanPham);            // Forward tới Statistic.jsp để render
            request.getRequestDispatcher("AdminDashboard.jsp").forward(request, response);

        } catch (IllegalArgumentException e) {
            // Lỗi tham số không hợp lệ
            e.printStackTrace();
            response.getWriter().println("Lỗi: " + e.getMessage());

        } catch (Exception e) {
            // Lỗi server
            e.printStackTrace();
            response.getWriter().println("Lỗi server: " + e.getMessage());
        }
    }

    /**
     * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse
     *      response)
     */
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

}
