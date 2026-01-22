package Controller;

import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

// NOTE: Import Commons FileUpload để xử lý upload file
import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;

import BO.LoaiBO;
import BO.SanPhamBO;
import Modal.Loai;
import Modal.NguoiDung;
import Modal.SanPham;

/**
 * Servlet implementation class AdminQuanLyMenuController
 */
@WebServlet("/AdminQuanLyMenuController")
public class AdminQuanLyMenuController extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private SanPhamBO sanPhamBO = new SanPhamBO();
	private LoaiBO loaiBO = new LoaiBO();
       
    public AdminQuanLyMenuController() {
        super();
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		response.setCharacterEncoding("UTF-8");
		
		// Kiểm tra quyền Admin
		HttpSession session = request.getSession();
		NguoiDung nguoiDung = (NguoiDung) session.getAttribute("nguoiDung");
		
		if (nguoiDung == null || nguoiDung.getMaVaiTro() != 1) {
			response.sendRedirect("DangNhapController");
			return;
		}
		
		String action = request.getParameter("action");
		
		try {
			if (action == null || action.equals("list")) {
				// Hiển thị danh sách sản phẩm
				ArrayList<SanPham> danhSachSanPham = sanPhamBO.layDanhSachSanPhamQuanLy();
				ArrayList<Loai> danhSachLoai = loaiBO.layDanhSachLoai();
				
				request.setAttribute("danhSachSanPham", danhSachSanPham);
				request.setAttribute("danhSachLoai", danhSachLoai);
				request.getRequestDispatcher("AdminQuanLyMenu.jsp").forward(request, response);
				
			} else if (action.equals("edit")) {
				// Lấy thông tin sản phẩm để sửa
				int maSanPham = Integer.parseInt(request.getParameter("id"));
				SanPham sanPham = sanPhamBO.laySanPhamTheoID(maSanPham);
				ArrayList<Loai> danhSachLoai = loaiBO.layDanhSachLoai();
				
				if (sanPham != null) {
					request.setAttribute("sanPhamCanSua", sanPham);
					request.setAttribute("action", "edit");
				}
				
				ArrayList<SanPham> danhSachSanPham = sanPhamBO.layDanhSachSanPhamQuanLy();
				request.setAttribute("danhSachSanPham", danhSachSanPham);
				request.setAttribute("danhSachLoai", danhSachLoai);
				request.getRequestDispatcher("AdminQuanLyMenu.jsp").forward(request, response);
				
			} else if (action.equals("toggleStatus")) {
				// Thay đổi trạng thái sản phẩm
				int maSanPham = Integer.parseInt(request.getParameter("id"));
				String statusStr = request.getParameter("status");
				boolean newStatus = "true".equals(statusStr);
				
				boolean ketQua = sanPhamBO.thayDoiTrangThai(maSanPham, newStatus);
				
				if (ketQua) {
					session.setAttribute("messageType", "success");
				} else {
					session.setAttribute("messageType", "danger");
				}
				
				response.sendRedirect("AdminQuanLyMenuController");
			}
			
		} catch (Exception e) {
			e.printStackTrace();
			session.setAttribute("message", "Lỗi: " + e.getMessage());
			session.setAttribute("messageType", "danger");
			response.sendRedirect("AdminQuanLyMenuController");
		}
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		response.setCharacterEncoding("UTF-8");
		
		// Kiểm tra quyền Admin
		HttpSession session = request.getSession();
		NguoiDung nguoiDung = (NguoiDung) session.getAttribute("nguoiDung");
		
		if (nguoiDung == null || nguoiDung.getMaVaiTro() != 1) {
			response.sendRedirect("DangNhapController");
			return;
		}
		
		// NOTE: Kiểm tra nếu form có multipart (có upload file)
		boolean isMultipart = ServletFileUpload.isMultipartContent(request);
		
		try {
			// NOTE: Xử lý upload file với Commons FileUpload
			if (isMultipart) {
				// Cấu hình FileUpload
				DiskFileItemFactory factory = new DiskFileItemFactory();
				ServletFileUpload upload = new ServletFileUpload(factory);
				upload.setFileSizeMax(5 * 1024 * 1024); // Max 5MB per file
				upload.setSizeMax(10 * 1024 * 1024); // Max 10MB total
				
				List<FileItem> formItems = upload.parseRequest(request);
				
				// Biến lưu dữ liệu form
				String action = null;
				String tenSanPham = null;
				Double gia = null;
				String hinhAnh = null;
				String moTa = null;
				Integer maLoai = null;
				boolean trangThai = false;
				
				// NOTE: Đọc tất cả các field trong form
				for (FileItem item : formItems) {
					if (item.isFormField()) {
						// Field thông thường (text, number, select...)
						String fieldName = item.getFieldName();
						String fieldValue = item.getString("UTF-8");
						
						if ("action".equals(fieldName)) action = fieldValue;
						else if ("tenSanPham".equals(fieldName)) tenSanPham = fieldValue;
						else if ("gia".equals(fieldName)) gia = Double.parseDouble(fieldValue);
						else if ("moTa".equals(fieldName)) moTa = fieldValue;
						else if ("maLoai".equals(fieldName)) maLoai = Integer.parseInt(fieldValue);
						else if ("trangThai".equals(fieldName)) trangThai = true;
					} else {
						// NOTE: Xử lý file upload
						if ("hinhAnh".equals(item.getFieldName()) && item.getSize() > 0) {
							String fileName = new File(item.getName()).getName();
							
							// Tạo tên file unique để tránh trùng
							String fileExtension = fileName.substring(fileName.lastIndexOf("."));
							String newFileName = System.currentTimeMillis() + fileExtension;
							
							// Đường dẫn lưu file
							String uploadPath = getServletContext().getRealPath("") + File.separator + "imageThucDon";
							File uploadDir = new File(uploadPath);
							if (!uploadDir.exists()) uploadDir.mkdirs();
							
							String filePath = uploadPath + File.separator + newFileName;
							File storeFile = new File(filePath);
							
							// Lưu file vào disk
							item.write(storeFile);
							hinhAnh = newFileName; // Chỉ lưu tên file vào DB
						}
					}
				}
				
				// NOTE: Xử lý action add sản phẩm
				if ("add".equals(action)) {
					// Validation
					if (tenSanPham == null || tenSanPham.trim().isEmpty()) {
						session.setAttribute("message", "Vui lòng nhập tên sản phẩm!");
						session.setAttribute("messageType", "warning");
						response.sendRedirect("AdminQuanLyMenuController");
						return;
					}
					
					if (gia == null || gia <= 0) {
						session.setAttribute("message", "Giá sản phẩm phải lớn hơn 0!");
						session.setAttribute("messageType", "warning");
						response.sendRedirect("AdminQuanLyMenuController");
						return;
					}
					
					if (hinhAnh == null || hinhAnh.isEmpty()) {
						session.setAttribute("message", "Vui lòng chọn hình ảnh!");
						session.setAttribute("messageType", "warning");
						response.sendRedirect("AdminQuanLyMenuController");
						return;
					}
					
					SanPham sp = new SanPham();
					sp.setTenSanPham(tenSanPham);
					sp.setGia(gia);
					sp.setHinhAnh(hinhAnh);
					sp.setMoTa(moTa);
					sp.setMaLoai(maLoai);
					sp.setTrangThai(trangThai);
					
					boolean ketQua = sanPhamBO.themSanPham(sp);
					
					if (ketQua) {
						session.setAttribute("message", "Thêm món mới thành công!");
						session.setAttribute("messageType", "success");
					} else {
						session.setAttribute("message", "Thêm món thất bại!");
						session.setAttribute("messageType", "danger");
					}
					
					response.sendRedirect("AdminQuanLyMenuController");
					return;
				}
			}
			// NOTE: Nếu không phải multipart form, xử lý bình thường (action update, toggleStatus...)
			else {
				String action = request.getParameter("action");
				
				if ("update".equals(action)) {
					// Cập nhật sản phẩm
					int maSanPham = Integer.parseInt(request.getParameter("maSanPham"));
					String tenSanPham = request.getParameter("tenSanPham");
					double gia = Double.parseDouble(request.getParameter("gia"));
					String hinhAnh = request.getParameter("hinhAnh");
					String moTa = request.getParameter("moTa");
					int maLoai = Integer.parseInt(request.getParameter("maLoai"));
					boolean trangThai = request.getParameter("trangThai") != null;
					
					// Validation
					if (tenSanPham == null || tenSanPham.trim().isEmpty()) {
						session.setAttribute("message", "Vui lòng nhập tên sản phẩm!");
						session.setAttribute("messageType", "warning");
						response.sendRedirect("AdminQuanLyMenuController?action=edit&id=" + maSanPham);
						return;
					}
					
					if (gia <= 0) {
						session.setAttribute("message", "Giá sản phẩm phải lớn hơn 0!");
						session.setAttribute("messageType", "warning");
						response.sendRedirect("AdminQuanLyMenuController?action=edit&id=" + maSanPham);
						return;
					}
					
					SanPham sp = new SanPham();
					sp.setMaSanPham(maSanPham);
					sp.setTenSanPham(tenSanPham);
					sp.setGia(gia);
					sp.setHinhAnh(hinhAnh);
					sp.setMoTa(moTa);
					sp.setMaLoai(maLoai);
					sp.setTrangThai(trangThai);
					
					boolean ketQua = sanPhamBO.capNhatSanPham(sp);
					
					if (ketQua) {
						session.setAttribute("messageType", "success");
					} else {
						session.setAttribute("messageType", "danger");
					}
					
					response.sendRedirect("AdminQuanLyMenuController");
					return;
				}
				else if ("toggleStatus".equals(action)) {
					int maSanPham = Integer.parseInt(request.getParameter("maSanPham"));
					SanPham sp = sanPhamBO.laySanPhamTheoID(maSanPham);
					
					if (sp != null) {
						sp.setTrangThai(!sp.isTrangThai());
						boolean ketQua = sanPhamBO.capNhatSanPham(sp);
						
						if (ketQua) {
							session.setAttribute("messageType", "success");
						} else {
							session.setAttribute("messageType", "danger");
						}
					}
					
					response.sendRedirect("AdminQuanLyMenuController");
					return;
				}
			}
			
			response.sendRedirect("AdminQuanLyMenuController");
			
		} catch (Exception e) {
			e.printStackTrace();
			session.setAttribute("message", "Lỗi: " + e.getMessage());
			session.setAttribute("messageType", "danger");
			response.sendRedirect("AdminQuanLyMenuController");
		}
	}
}
