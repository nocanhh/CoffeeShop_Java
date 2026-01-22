package BO;

import java.util.ArrayList;
import DAO.NguoiDungDAO;
import Modal.MaHoaMatKhau;
import Modal.NguoiDung;

public class NguoiDungBO {
	NguoiDungDAO nguoiDungDAO = new NguoiDungDAO();
	
	public boolean dangKy(String tenDangNhap, String matKhau, String hoTen, 
						  String email, String soDienThoai) throws Exception {
		// Kiểm tra tên đăng nhập đã tồn tại chưa
		if (nguoiDungDAO.kiemTraTenDangNhapTonTai(tenDangNhap)) {
			return false;
		}
		
		// Kiểm tra email đã tồn tại chưa
		if (nguoiDungDAO.kiemTraEmailTonTai(email)) {
			return false;
		}
		
		// Mã hóa mật khẩu
		String matKhauMaHoa = MaHoaMatKhau.maHoaMD5(matKhau);
		
		// Tạo đối tượng người dùng mới với vai trò KHÁCH HÀNG (maVaiTro = 3)
		// Constructor tự động set maVaiTro = 3, không thể thay đổi
		NguoiDung nguoiDung = new NguoiDung(tenDangNhap, matKhauMaHoa, hoTen, email, soDienThoai);
		
		// Đảm bảo vai trò luôn là KHÁCH HÀNG (3) - Bảo mật kép
		nguoiDung.setMaVaiTro(4);
		
		// Thêm vào database
		return nguoiDungDAO.themNguoiDung(nguoiDung);
	}

	public boolean kiemTraTenDangNhapTonTai(String tenDangNhap) throws Exception {
		return nguoiDungDAO.kiemTraTenDangNhapTonTai(tenDangNhap);
	}
	
	public boolean kiemTraEmailTonTai(String email) throws Exception {
		return nguoiDungDAO.kiemTraEmailTonTai(email);
	}

	public NguoiDung dangNhap(String tenDangNhap, String matKhau) throws Exception {
		// Xử lý đặc biệt cho admin - mật khẩu KHÔNG mã hóa
		if ("admin".equalsIgnoreCase(tenDangNhap)) {
			// Admin: So sánh trực tiếp plain text
			return nguoiDungDAO.dangNhap(tenDangNhap, matKhau);
		} else {
			// Staff & Customer: Mã hóa mật khẩu trước khi so sánh
			String matKhauMaHoa = MaHoaMatKhau.maHoaMD5(matKhau);
			return nguoiDungDAO.dangNhap(tenDangNhap, matKhauMaHoa);
		}
	}

	public ArrayList<NguoiDung> layDanhSachNguoiDung() throws Exception {
		return nguoiDungDAO.layDanhSachNguoiDung();
	}

	public NguoiDung layNguoiDungTheoID(int maNguoiDung) throws Exception {
		return nguoiDungDAO.layNguoiDungTheoID(maNguoiDung);
	}
	

	 // Thêm người dùng mới (dành cho Admin) - Có thể chọn vai trò
	public boolean themNguoiDung(String tenDangNhap, String matKhau, String hoTen, 
								 String email, String soDienThoai, int maVaiTro) throws Exception {
		// Kiểm tra tên đăng nhập đã tồn tại chưa
		if (nguoiDungDAO.kiemTraTenDangNhapTonTai(tenDangNhap)) {
			return false;
		}
		
		// Kiểm tra email đã tồn tại chưa
		if (nguoiDungDAO.kiemTraEmailTonTai(email)) {
			return false;
		}
		
		// Mã hóa mật khẩu
		String matKhauMaHoa = MaHoaMatKhau.maHoaMD5(matKhau);
		
		// Tạo đối tượng người dùng mới
		NguoiDung nguoiDung = new NguoiDung();
		nguoiDung.setTenDangNhap(tenDangNhap);
		nguoiDung.setMatKhauMaHoa(matKhauMaHoa);
		nguoiDung.setHoTen(hoTen);
		nguoiDung.setEmail(email);
		nguoiDung.setSoDienThoai(soDienThoai);
		nguoiDung.setMaVaiTro(maVaiTro);
		nguoiDung.setTrangThai(true);
		
		// Thêm vào database
		return nguoiDungDAO.themNguoiDung(nguoiDung);
	}
	
	public boolean capNhatNguoiDung(NguoiDung nguoiDung) throws Exception {
		// Kiểm tra email đã tồn tại chưa (trừ người dùng hiện tại)
		if (nguoiDungDAO.kiemTraEmailTonTai(nguoiDung.getEmail(), nguoiDung.getMaNguoiDung())) {
			return false;
		}
		
		return nguoiDungDAO.capNhatNguoiDung(nguoiDung);
	}
	
	public boolean doiMatKhau(int maNguoiDung, String matKhauMoi) throws Exception {
		String matKhauMaHoa = MaHoaMatKhau.maHoaMD5(matKhauMoi);
		return nguoiDungDAO.capNhatMatKhau(maNguoiDung, matKhauMaHoa);
	}
	

	public boolean xoaNguoiDung(int maNguoiDung) throws Exception {
		return nguoiDungDAO.xoaNguoiDung(maNguoiDung);
	}
	

	public boolean xoaNguoiDungVinhVien(int maNguoiDung) throws Exception {
		return nguoiDungDAO.xoaNguoiDungVinhVien(maNguoiDung);
	}
}
