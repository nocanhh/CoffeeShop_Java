package DAO;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import Modal.ChiTietHoaDon;
import Modal.HoaDon;
import Modal.KetNoi;

public class HoaDonDAO {

	public ArrayList<HoaDon> layTatCaHoaDon() throws Exception {
		ArrayList<HoaDon> dsHoaDon = new ArrayList<>();
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		String sql = "SELECT hd.maHoaDon, hd.maDonHang, hd.tongTien, hd.ngayTao, " +
					 "nd.tenDangNhap as tenKhachHang, b.tenBan, dh.trangThai " +
					 "FROM HOA_DON hd " +
					 "INNER JOIN DON_HANG dh ON hd.maDonHang = dh.maDonHang " +
					 "LEFT JOIN NGUOI_DUNG nd ON dh.maNguoiDung = nd.maNguoiDung " +
					 "LEFT JOIN BAN b ON dh.maBan = b.maBan " +
					 "ORDER BY hd.ngayTao DESC";
		
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		ResultSet rs = cmd.executeQuery();
		
		while (rs.next()) {
			HoaDon hd = new HoaDon();
			hd.setMaHoaDon(rs.getInt("maHoaDon"));
			hd.setMaDonHang(rs.getInt("maDonHang"));
			hd.setTongTien(rs.getDouble("tongTien"));
			hd.setNgayTao(rs.getTimestamp("ngayTao"));
			hd.setTenKhachHang(rs.getString("tenKhachHang"));
			hd.setTenBan(rs.getString("tenBan"));
			hd.setTrangThaiDonHang(rs.getString("trangThai"));
			
			dsHoaDon.add(hd);
		}
		
		rs.close();
		cmd.close();
		kn.cn.close();
		
		return dsHoaDon;
	}
	
	public HoaDon layHoaDonTheoMa(int maHoaDon) throws Exception {
		HoaDon hd = null;
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		String sql = "SELECT hd.maHoaDon, hd.maDonHang, hd.tongTien, hd.ngayTao, " +
					 "nd.tenDangNhap as tenKhachHang, b.tenBan, dh.trangThai " +
					 "FROM HOA_DON hd " +
					 "INNER JOIN DON_HANG dh ON hd.maDonHang = dh.maDonHang " +
					 "LEFT JOIN NGUOI_DUNG nd ON dh.maNguoiDung = nd.maNguoiDung " +
					 "LEFT JOIN BAN b ON dh.maBan = b.maBan " +
					 "WHERE hd.maHoaDon = ?";
		
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		cmd.setInt(1, maHoaDon);
		ResultSet rs = cmd.executeQuery();
		
		if (rs.next()) {
			hd = new HoaDon();
			hd.setMaHoaDon(rs.getInt("maHoaDon"));
			hd.setMaDonHang(rs.getInt("maDonHang"));
			hd.setTongTien(rs.getDouble("tongTien"));
			hd.setNgayTao(rs.getTimestamp("ngayTao"));
			hd.setTenKhachHang(rs.getString("tenKhachHang"));
			hd.setTenBan(rs.getString("tenBan"));
			hd.setTrangThaiDonHang(rs.getString("trangThai"));
		}
		
		rs.close();
		cmd.close();
		kn.cn.close();
		
		return hd;
	}
	
	public boolean xoaHoaDon(int maHoaDon) throws Exception {
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		String sql = "DELETE FROM HOA_DON WHERE maHoaDon = ?";
		
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		cmd.setInt(1, maHoaDon);
		
		int rowsAffected = cmd.executeUpdate();
		
		cmd.close();
		kn.cn.close();
		
		return rowsAffected > 0;
	}
	
	/**
	 * Lấy hóa đơn theo ngày
	 * @param tuNgay - Từ ngày (dd/MM/yyyy)
	 * @param denNgay - Đến ngày (dd/MM/yyyy)
	 * @return ArrayList chứa hóa đơn trong khoảng thời gian
	 */
	public ArrayList<HoaDon> layHoaDonTheoNgay(String tuNgay, String denNgay) throws Exception {
		ArrayList<HoaDon> dsHoaDon = new ArrayList<>();
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		String sql = "SELECT hd.maHoaDon, hd.maDonHang, hd.tongTien, hd.ngayTao, " +
					 "nd.tenDangNhap as tenKhachHang, b.tenBan, dh.trangThai " +
					 "FROM HOA_DON hd " +
					 "INNER JOIN DON_HANG dh ON hd.maDonHang = dh.maDonHang " +
					 "LEFT JOIN NGUOI_DUNG nd ON dh.maNguoiDung = nd.maNguoiDung " +
					 "LEFT JOIN BAN b ON dh.maBan = b.maBan " +
					 "WHERE CAST(hd.ngayTao AS DATE) BETWEEN ? AND ? " +
					 "ORDER BY hd.ngayTao DESC";
		
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		cmd.setString(1, tuNgay);
		cmd.setString(2, denNgay);
		ResultSet rs = cmd.executeQuery();
		
		while (rs.next()) {
			HoaDon hd = new HoaDon();
			hd.setMaHoaDon(rs.getInt("maHoaDon"));
			hd.setMaDonHang(rs.getInt("maDonHang"));
			hd.setTongTien(rs.getDouble("tongTien"));
			hd.setNgayTao(rs.getTimestamp("ngayTao"));
			hd.setTenKhachHang(rs.getString("tenKhachHang"));
			hd.setTenBan(rs.getString("tenBan"));
			hd.setTrangThaiDonHang(rs.getString("trangThai"));
			
			dsHoaDon.add(hd);
		}
		
		rs.close();
		cmd.close();
		kn.cn.close();
		
		return dsHoaDon;
	}

	public double tinhTongDoanhThu() throws Exception {
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		String sql = "SELECT ISNULL(SUM(tongTien), 0) as tongDoanhThu FROM HOA_DON";
		
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		ResultSet rs = cmd.executeQuery();
		
		double tongDoanhThu = 0;
		if (rs.next()) {
			tongDoanhThu = rs.getDouble("tongDoanhThu");
		}
		
		rs.close();
		cmd.close();
		kn.cn.close();
		
		return tongDoanhThu;
	}
	
	public ArrayList<ChiTietHoaDon> layChiTietHoaDon(int maDonHang) throws Exception {
		ArrayList<ChiTietHoaDon> dsChiTiet = new ArrayList<>();
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		String sql = "SELECT ct.maSanPham, sp.tenSanPham, ct.soLuong, ct.giaTaiThoiDiem " +
					 "FROM CHI_TIET_DON_HANG ct " +
					 "INNER JOIN SAN_PHAM sp ON ct.maSanPham = sp.maSanPham " +
					 "WHERE ct.maDonHang = ?";
		
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		cmd.setInt(1, maDonHang);
		ResultSet rs = cmd.executeQuery();
		
		while (rs.next()) {
			ChiTietHoaDon ct = new ChiTietHoaDon();
			ct.setMaSanPham(rs.getInt("maSanPham"));
			ct.setTenSanPham(rs.getString("tenSanPham"));
			ct.setSoLuong(rs.getInt("soLuong"));
			ct.setGiaTaiThoiDiem(rs.getDouble("giaTaiThoiDiem"));
			ct.setThanhTien(rs.getInt("soLuong") * rs.getDouble("giaTaiThoiDiem"));
			
			dsChiTiet.add(ct);
		}
		
		rs.close();
		cmd.close();
		kn.cn.close();
		
		return dsChiTiet;
	}
}
