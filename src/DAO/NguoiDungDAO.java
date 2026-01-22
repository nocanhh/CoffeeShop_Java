package DAO;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import Modal.KetNoi;
import Modal.NguoiDung;

public class NguoiDungDAO {

	public boolean kiemTraTenDangNhapTonTai(String tenDangNhap) throws Exception {
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		String sql = "SELECT COUNT(*) FROM NGUOI_DUNG WHERE tenDangNhap = ?";
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		cmd.setString(1, tenDangNhap);
		
		ResultSet rs = cmd.executeQuery();
		boolean tonTai = false;
		
		if (rs.next()) {
			tonTai = rs.getInt(1) > 0;
		}
		
		rs.close();
		cmd.close();
		kn.cn.close();
		
		return tonTai;
	}

	public boolean kiemTraEmailTonTai(String email) throws Exception {
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		String sql = "SELECT COUNT(*) FROM NGUOI_DUNG WHERE email = ?";
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		cmd.setString(1, email);
		
		ResultSet rs = cmd.executeQuery();
		boolean tonTai = false;
		
		if (rs.next()) {
			tonTai = rs.getInt(1) > 0;
		}
		
		rs.close();
		cmd.close();
		kn.cn.close();
		
		return tonTai;
	}
	
	public boolean themNguoiDung(NguoiDung nguoiDung) throws Exception {
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		String sql = "INSERT INTO NGUOI_DUNG(tenDangNhap, matKhauMaHoa, hoTen, email, soDienThoai, maVaiTro, trangThai, ngayTao) " +
					 "VALUES(?, ?, ?, ?, ?, ?, ?, GETDATE())";
		
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		cmd.setString(1, nguoiDung.getTenDangNhap());
		cmd.setString(2, nguoiDung.getMatKhauMaHoa());
		cmd.setString(3, nguoiDung.getHoTen());
		cmd.setString(4, nguoiDung.getEmail());
		cmd.setString(5, nguoiDung.getSoDienThoai());
		cmd.setInt(6, nguoiDung.getMaVaiTro());
		cmd.setBoolean(7, nguoiDung.isTrangThai());
		
		int rowsAffected = cmd.executeUpdate();
		
		cmd.close();
		kn.cn.close();
		
		return rowsAffected > 0;
	}

	public NguoiDung dangNhap(String tenDangNhap, String matKhauMaHoa) throws Exception {
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		String sql = "SELECT * FROM NGUOI_DUNG WHERE tenDangNhap = ? AND matKhauMaHoa = ? AND trangThai = 1";
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		cmd.setString(1, tenDangNhap);
		cmd.setString(2, matKhauMaHoa);
		
		ResultSet rs = cmd.executeQuery();
		NguoiDung nguoiDung = null;
		
		if (rs.next()) {
			nguoiDung = new NguoiDung();
			nguoiDung.setMaNguoiDung(rs.getInt("maNguoiDung"));
			nguoiDung.setTenDangNhap(rs.getString("tenDangNhap"));
			nguoiDung.setMatKhauMaHoa(rs.getString("matKhauMaHoa"));
			nguoiDung.setHoTen(rs.getString("hoTen"));
			nguoiDung.setEmail(rs.getString("email"));
			nguoiDung.setSoDienThoai(rs.getString("soDienThoai"));
			nguoiDung.setMaVaiTro(rs.getInt("maVaiTro"));
			nguoiDung.setTrangThai(rs.getBoolean("trangThai"));
			nguoiDung.setNgayTao(rs.getDate("ngayTao"));
		}
		
		rs.close();
		cmd.close();
		kn.cn.close();
		
		return nguoiDung;
	}

	public ArrayList<NguoiDung> layDanhSachNguoiDung() throws Exception {
		ArrayList<NguoiDung> danhSach = new ArrayList<>();
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		String sql = "SELECT nd.*, vt.tenVaiTro FROM NGUOI_DUNG nd " +
					 "LEFT JOIN VAI_TRO vt ON nd.maVaiTro = vt.maVaiTro " +
					 "WHERE nd.maVaiTro != 1 " +
					 "ORDER BY nd.ngayTao DESC";
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		ResultSet rs = cmd.executeQuery();
		
		while (rs.next()) {
			NguoiDung nguoiDung = new NguoiDung();
			nguoiDung.setMaNguoiDung(rs.getInt("maNguoiDung"));
			nguoiDung.setTenDangNhap(rs.getString("tenDangNhap"));
			nguoiDung.setMatKhauMaHoa(rs.getString("matKhauMaHoa"));
			nguoiDung.setHoTen(rs.getString("hoTen"));
			nguoiDung.setEmail(rs.getString("email"));
			nguoiDung.setSoDienThoai(rs.getString("soDienThoai"));
			nguoiDung.setMaVaiTro(rs.getInt("maVaiTro"));
			nguoiDung.setTenvaiTro(rs.getString("tenVaiTro"));
			nguoiDung.setTrangThai(rs.getBoolean("trangThai"));
			nguoiDung.setNgayTao(rs.getDate("ngayTao"));
			danhSach.add(nguoiDung);
		}
		
		rs.close();
		cmd.close();
		kn.cn.close();
		
		return danhSach;
	}

	public NguoiDung layNguoiDungTheoID(int maNguoiDung) throws Exception {
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		String sql = "SELECT nd.*, vt.tenVaiTro FROM NGUOI_DUNG nd " +
					 "LEFT JOIN VAI_TRO vt ON nd.maVaiTro = vt.maVaiTro " +
					 "WHERE nd.maNguoiDung = ?";
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		cmd.setInt(1, maNguoiDung);
		
		ResultSet rs = cmd.executeQuery();
		NguoiDung nguoiDung = null;
		
		if (rs.next()) {
			nguoiDung = new NguoiDung();
			nguoiDung.setMaNguoiDung(rs.getInt("maNguoiDung"));
			nguoiDung.setTenDangNhap(rs.getString("tenDangNhap"));
			nguoiDung.setMatKhauMaHoa(rs.getString("matKhauMaHoa"));
			nguoiDung.setHoTen(rs.getString("hoTen"));
			nguoiDung.setEmail(rs.getString("email"));
			nguoiDung.setSoDienThoai(rs.getString("soDienThoai"));
			nguoiDung.setMaVaiTro(rs.getInt("maVaiTro"));
			nguoiDung.setTenvaiTro(rs.getString("tenVaiTro"));
			nguoiDung.setTrangThai(rs.getBoolean("trangThai"));
			nguoiDung.setNgayTao(rs.getDate("ngayTao"));
		}
		
		rs.close();
		cmd.close();
		kn.cn.close();
		
		return nguoiDung;
	}

	public boolean capNhatNguoiDung(NguoiDung nguoiDung) throws Exception {
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		String sql = "UPDATE NGUOI_DUNG SET hoTen = ?, email = ?, soDienThoai = ?, " +
					 "maVaiTro = ?, trangThai = ? WHERE maNguoiDung = ?";
		
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		cmd.setString(1, nguoiDung.getHoTen());
		cmd.setString(2, nguoiDung.getEmail());
		cmd.setString(3, nguoiDung.getSoDienThoai());
		cmd.setInt(4, nguoiDung.getMaVaiTro());
		cmd.setBoolean(5, nguoiDung.isTrangThai());
		cmd.setInt(6, nguoiDung.getMaNguoiDung());
		
		int rowsAffected = cmd.executeUpdate();
		
		cmd.close();
		kn.cn.close();
		
		return rowsAffected > 0;
	}

	public boolean capNhatMatKhau(int maNguoiDung, String matKhauMaHoa) throws Exception {
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		String sql = "UPDATE NGUOI_DUNG SET matKhauMaHoa = ? WHERE maNguoiDung = ?";
		
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		cmd.setString(1, matKhauMaHoa);
		cmd.setInt(2, maNguoiDung);
		
		int rowsAffected = cmd.executeUpdate();
		
		cmd.close();
		kn.cn.close();
		
		return rowsAffected > 0;
	}

	public boolean xoaNguoiDung(int maNguoiDung) throws Exception {
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		String sql = "UPDATE NGUOI_DUNG SET trangThai = 0 WHERE maNguoiDung = ?";
		
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		cmd.setInt(1, maNguoiDung);
		
		int rowsAffected = cmd.executeUpdate();
		
		cmd.close();
		kn.cn.close();
		
		return rowsAffected > 0;
	}

	public boolean xoaNguoiDungVinhVien(int maNguoiDung) throws Exception {
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		String sql = "DELETE FROM NGUOI_DUNG WHERE maNguoiDung = ?";
		
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		cmd.setInt(1, maNguoiDung);
		
		int rowsAffected = cmd.executeUpdate();
		
		cmd.close();
		kn.cn.close();
		
		return rowsAffected > 0;
	}

	public boolean kiemTraEmailTonTai(String email, int maNguoiDung) throws Exception {
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		String sql = "SELECT COUNT(*) FROM NGUOI_DUNG WHERE email = ? AND maNguoiDung != ?";
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		cmd.setString(1, email);
		cmd.setInt(2, maNguoiDung);
		
		ResultSet rs = cmd.executeQuery();
		boolean tonTai = false;
		
		if (rs.next()) {
			tonTai = rs.getInt(1) > 0;
		}
		
		rs.close();
		cmd.close();
		kn.cn.close();
		
		return tonTai;
	}
}
