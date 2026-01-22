package DAO;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import Modal.DonHang;
import Modal.ChiTietDonHang;
import Modal.KetNoi;

public class DonHangDAO {
	
	public int themDonHang(int maNguoiDung, double tongTien, String phuongThucThanhToan) throws Exception {
		return themDonHang(maNguoiDung, tongTien, phuongThucThanhToan, "CHỜ XỬ LÝ");
	}

	public int themDonHang(int maNguoiDung, double tongTien, String phuongThucThanhToan, String trangThai) throws Exception {
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		// Tạo câu SQL INSERT với RETURN_GENERATED_KEYS để lấy maDonHang tự động tăng
		String sql = "INSERT INTO DON_HANG(maNguoiDung, trangThai, tongTien, ngayTao) " +
					 "VALUES(?, ?, ?, GETDATE())";
		
		PreparedStatement cmd = kn.cn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
		cmd.setInt(1, maNguoiDung);
		cmd.setString(2, trangThai);
		cmd.setDouble(3, tongTien);
		
		int rowsAffected = cmd.executeUpdate();
		
		int maDonHang = -1;
		if (rowsAffected > 0) {
			// Lấy maDonHang vừa được tạo
			ResultSet rs = cmd.getGeneratedKeys();
			if (rs.next()) {
				maDonHang = rs.getInt(1);
			}
			rs.close();
		}
		
		cmd.close();
		kn.cn.close();
		
		return maDonHang;
	}
	
	public boolean themChiTietDonHang(int maDonHang, int maSanPham, int soLuong, double giaTaiThoiDiem) throws Exception {
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		String sql = "INSERT INTO CHI_TIET_DON_HANG(maDonHang, maSanPham, soLuong, giaTaiThoiDiem) " +
					 "VALUES(?, ?, ?, ?)";
		
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		cmd.setInt(1, maDonHang);
		cmd.setInt(2, maSanPham);
		cmd.setInt(3, soLuong);
		cmd.setDouble(4, giaTaiThoiDiem);
		
		int rowsAffected = cmd.executeUpdate();
		
		cmd.close();
		kn.cn.close();
		
		return rowsAffected > 0;
	}
	
	public boolean capNhatTrangThai(int maDonHang, String trangThai) throws Exception {
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		String sql = "UPDATE DON_HANG SET trangThai = ? WHERE maDonHang = ?";
		
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		cmd.setString(1, trangThai);
		cmd.setInt(2, maDonHang);
		
		int rowsAffected = cmd.executeUpdate();
		
		cmd.close();
		kn.cn.close();
		
		return rowsAffected > 0;
	}
	
	/**
	 * Lấy tất cả đơn hàng kèm thông tin người dùng và bàn
	 * @return ArrayList chứa tất cả đơn hàng
	 */
	public ArrayList<DonHang> layTatCaDonHang() throws Exception {
		ArrayList<DonHang> dsDonHang = new ArrayList<>();
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		String sql = "SELECT dh.maDonHang, dh.maNguoiDung, nd.tenDangNhap, " +
					 "dh.maBan, b.tenBan, dh.trangThai, dh.tongTien, dh.ngayTao " +
					 "FROM DON_HANG dh " +
					 "LEFT JOIN NGUOI_DUNG nd ON dh.maNguoiDung = nd.maNguoiDung " +
					 "LEFT JOIN BAN b ON dh.maBan = b.maBan " +
					 "ORDER BY dh.ngayTao DESC";
		
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		ResultSet rs = cmd.executeQuery();
		
		while (rs.next()) {
			DonHang dh = new DonHang();
			dh.setMaDonHang(rs.getInt("maDonHang"));
			dh.setMaNguoiDung(rs.getInt("maNguoiDung"));
			dh.setTenNguoiDung(rs.getString("tenDangNhap"));
			
			// Kiểm tra nếu maBan null
			int maBan = rs.getInt("maBan");
			if (!rs.wasNull()) {
				dh.setMaBan(maBan);
			}
			
			dh.setTenBan(rs.getString("tenBan"));
			dh.setTrangThai(rs.getString("trangThai"));
			dh.setTongTien(rs.getDouble("tongTien"));
			dh.setNgayTao(rs.getTimestamp("ngayTao"));
			
			dsDonHang.add(dh);
		}
		
		rs.close();
		cmd.close();
		kn.cn.close();
		
		return dsDonHang;
	}
	
	public ArrayList<DonHang> layDonHangTheoTrangThai(String trangThai) throws Exception {
		ArrayList<DonHang> dsDonHang = new ArrayList<>();
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		String sql = "SELECT dh.maDonHang, dh.maNguoiDung, nd.tenDangNhap, " +
					 "dh.maBan, b.tenBan, dh.trangThai, dh.tongTien, dh.ngayTao " +
					 "FROM DON_HANG dh " +
					 "LEFT JOIN NGUOI_DUNG nd ON dh.maNguoiDung = nd.maNguoiDung " +
					 "LEFT JOIN BAN b ON dh.maBan = b.maBan " +
					 "WHERE dh.trangThai = ? " +
					 "ORDER BY dh.ngayTao DESC";
		
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		cmd.setString(1, trangThai);
		ResultSet rs = cmd.executeQuery();
		
		while (rs.next()) {
			DonHang dh = new DonHang();
			dh.setMaDonHang(rs.getInt("maDonHang"));
			dh.setMaNguoiDung(rs.getInt("maNguoiDung"));
			dh.setTenNguoiDung(rs.getString("tenDangNhap"));
			
			int maBan = rs.getInt("maBan");
			if (!rs.wasNull()) {
				dh.setMaBan(maBan);
			}
			
			dh.setTenBan(rs.getString("tenBan"));
			dh.setTrangThai(rs.getString("trangThai"));
			dh.setTongTien(rs.getDouble("tongTien"));
			dh.setNgayTao(rs.getTimestamp("ngayTao"));
			
			dsDonHang.add(dh);
		}
		
		rs.close();
		cmd.close();
		kn.cn.close();
		
		return dsDonHang;
	}

	public DonHang layDonHangTheoMa(int maDonHang) throws Exception {
		DonHang dh = null;
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		String sql = "SELECT dh.maDonHang, dh.maNguoiDung, nd.tenDangNhap, " +
					 "dh.maBan, b.tenBan, dh.trangThai, dh.tongTien, dh.ngayTao " +
					 "FROM DON_HANG dh " +
					 "LEFT JOIN NGUOI_DUNG nd ON dh.maNguoiDung = nd.maNguoiDung " +
					 "LEFT JOIN BAN b ON dh.maBan = b.maBan " +
					 "WHERE dh.maDonHang = ?";
		
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		cmd.setInt(1, maDonHang);
		ResultSet rs = cmd.executeQuery();
		
		if (rs.next()) {
			dh = new DonHang();
			dh.setMaDonHang(rs.getInt("maDonHang"));
			dh.setMaNguoiDung(rs.getInt("maNguoiDung"));
			dh.setTenNguoiDung(rs.getString("tenDangNhap"));
			
			int maBan = rs.getInt("maBan");
			if (!rs.wasNull()) {
				dh.setMaBan(maBan);
			}
			
			dh.setTenBan(rs.getString("tenBan"));
			dh.setTrangThai(rs.getString("trangThai"));
			dh.setTongTien(rs.getDouble("tongTien"));
			dh.setNgayTao(rs.getTimestamp("ngayTao"));
		}
		
		rs.close();
		cmd.close();
		kn.cn.close();
		
		return dh;
	}
	

	public boolean ganBanChoDonHang(int maDonHang, int maBan) throws Exception {
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		String sql = "UPDATE DON_HANG SET maBan = ? WHERE maDonHang = ?";
		
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		cmd.setInt(1, maBan);
		cmd.setInt(2, maDonHang);
		
		int rowsAffected = cmd.executeUpdate();
		
		cmd.close();
		kn.cn.close();
		
		return rowsAffected > 0;
	}
	
	public ArrayList<String[]> layDanhSachBan() throws Exception {
		ArrayList<String[]> dsBan = new ArrayList<>();
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		String sql = "SELECT maBan, tenBan, trangThai FROM BAN ORDER BY tenBan";
		
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		ResultSet rs = cmd.executeQuery();
		
		while (rs.next()) {
			String[] ban = new String[3];
			ban[0] = String.valueOf(rs.getInt("maBan"));
			ban[1] = rs.getString("tenBan");
			ban[2] = rs.getString("trangThai");
			dsBan.add(ban);
		}
		
		rs.close();
		cmd.close();
		kn.cn.close();
		
		return dsBan;
	}
	
	public int taoHoaDonTuDonHang(int maDonHang) throws Exception {
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		// Lấy thông tin đơn hàng
		String sqlGetOrder = "SELECT tongTien FROM DON_HANG WHERE maDonHang = ?";
		PreparedStatement cmdGet = kn.cn.prepareStatement(sqlGetOrder);
		cmdGet.setInt(1, maDonHang);
		ResultSet rs = cmdGet.executeQuery();
		
		int maHoaDon = -1;
		if (rs.next()) {
			double tongTien = rs.getDouble("tongTien");
			
			// Tạo hóa đơn mới
			String sqlInsert = "INSERT INTO HOA_DON(maDonHang, tongTien, ngayTao) VALUES(?, ?, GETDATE())";
			PreparedStatement cmdInsert = kn.cn.prepareStatement(sqlInsert, Statement.RETURN_GENERATED_KEYS);
			cmdInsert.setInt(1, maDonHang);
			cmdInsert.setDouble(2, tongTien);
			
			int rowsAffected = cmdInsert.executeUpdate();
			
			if (rowsAffected > 0) {
				ResultSet rsKey = cmdInsert.getGeneratedKeys();
				if (rsKey.next()) {
					maHoaDon = rsKey.getInt(1);
				}
				rsKey.close();
			}
			cmdInsert.close();
		}
		
		rs.close();
		cmdGet.close();
		kn.cn.close();
		
		return maHoaDon;
	}
	
	public boolean kiemTraDaCoHoaDon(int maDonHang) throws Exception {
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		String sql = "SELECT COUNT(*) as total FROM HOA_DON WHERE maDonHang = ?";
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		cmd.setInt(1, maDonHang);
		ResultSet rs = cmd.executeQuery();
		
		boolean exists = false;
		if (rs.next()) {
			exists = rs.getInt("total") > 0;
		}
		
		rs.close();
		cmd.close();
		kn.cn.close();
		
		return exists;
	}

	public ArrayList<ChiTietDonHang> layChiTietDonHang(int maDonHang) throws Exception {
		ArrayList<ChiTietDonHang> dsChiTiet = new ArrayList<>();
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		String sql = "SELECT ct.maChiTiet, ct.maDonHang, ct.maSanPham, sp.tenSanPham, " +
					 "ct.soLuong, ct.giaTaiThoiDiem, (ct.soLuong * ct.giaTaiThoiDiem) AS thanhTien " +
					 "FROM CHI_TIET_DON_HANG ct " +
					 "INNER JOIN SAN_PHAM sp ON ct.maSanPham = sp.maSanPham " +
					 "WHERE ct.maDonHang = ?";
		
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		cmd.setInt(1, maDonHang);
		ResultSet rs = cmd.executeQuery();
		
		while (rs.next()) {
			ChiTietDonHang ct = new ChiTietDonHang();
			ct.setMaChiTiet(rs.getInt("maChiTiet"));
			ct.setMaDonHang(rs.getInt("maDonHang"));
			ct.setMaSanPham(rs.getInt("maSanPham"));
			ct.setTenSanPham(rs.getString("tenSanPham"));
			ct.setSoLuong(rs.getInt("soLuong"));
			ct.setGiaTaiThoiDiem(rs.getDouble("giaTaiThoiDiem"));
			ct.setThanhTien(rs.getDouble("thanhTien"));
			dsChiTiet.add(ct);
		}
		
		rs.close();
		cmd.close();
		kn.cn.close();
		
		return dsChiTiet;
	}
}
