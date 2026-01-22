package DAO;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import Modal.KetNoi;
import Modal.LichSu;

public class LichSuDAO {
	// Lấy lịch sử mua hàng theo mã người dùng
	public ArrayList<LichSu> getLichSuByMaNguoiDung(int maNguoiDung) throws Exception {
		ArrayList<LichSu> ds = new ArrayList<LichSu>();
		
		// Bước 1: Kết nối database
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		// Bước 2: Viết câu lệnh SQL
		// SQL JOIN giữa DON_HANG, CHI_TIET_DON_HANG và SAN_PHAM
		String sql = "SELECT dh.maDonHang, sp.maSanPham, sp.tenSanPham, " +
					 "ct.giaTaiThoiDiem as gia, ct.soLuong, " +
					 "(ct.soLuong * ct.giaTaiThoiDiem) as thanhTien, " +
					 "dh.trangThai, dh.ngayTao " +
					 "FROM DON_HANG dh " +
					 "INNER JOIN CHI_TIET_DON_HANG ct ON dh.maDonHang = ct.maDonHang " +
					 "INNER JOIN SAN_PHAM sp ON ct.maSanPham = sp.maSanPham " +
					 "WHERE dh.maNguoiDung = ? " +
					 "ORDER BY dh.ngayTao DESC";
		
		// Bước 3: Tạo PreparedStatement để tránh SQL Injection
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		cmd.setInt(1, maNguoiDung); // Set tham số ? = maNguoiDung
		
		// Bước 4: Thực thi câu lệnh và lấy kết quả
		ResultSet rs = cmd.executeQuery();
		
		// Bước 5: Đọc dữ liệu từ ResultSet
		while(rs.next()) {
			int maDonHang = rs.getInt("maDonHang");
			int maSanPham = rs.getInt("maSanPham");
			String tenSanPham = rs.getString("tenSanPham");
			Double gia = rs.getDouble("gia");
			Double soLuong = rs.getDouble("soLuong");
			Double thanhTien = rs.getDouble("thanhTien");
			String trangThai = rs.getString("trangThai"); // Lấy giá trị String
			java.sql.Date ngayTao = rs.getDate("ngayTao");
			
			// Tạo đối tượng LichSu và thêm vào danh sách
			LichSu ls = new LichSu(maDonHang, tenSanPham, gia, soLuong, thanhTien, trangThai, ngayTao);
			ls.setMaSanPham(maSanPham);
			ds.add(ls);
		}
		
		// Bước 6: Đóng kết nối
		rs.close();
		cmd.close();
		kn.cn.close();
		
		return ds;
	}
	
	// Lấy tất cả lịch sử mua hàng
	public ArrayList<LichSu> getAllLichSu() throws Exception {
		ArrayList<LichSu> ds = new ArrayList<LichSu>();
		
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		// SQL lấy tất cả lịch sử
		String sql = "SELECT dh.maDonHang, sp.maSanPham, sp.tenSanPham, " +
					 "ct.giaTaiThoiDiem as gia, ct.soLuong, " +
					 "(ct.soLuong * ct.giaTaiThoiDiem) as thanhTien, " +
					 "dh.trangThai, dh.ngayTao " +
					 "FROM DON_HANG dh " +
					 "INNER JOIN CHI_TIET_DON_HANG ct ON dh.maDonHang = ct.maDonHang " +
					 "INNER JOIN SAN_PHAM sp ON ct.maSanPham = sp.maSanPham " +
					 "ORDER BY dh.ngayTao DESC";
		
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		ResultSet rs = cmd.executeQuery();
		
		while(rs.next()) {
			int maDonHang = rs.getInt("maDonHang");
			int maSanPham = rs.getInt("maSanPham");
			String tenSanPham = rs.getString("tenSanPham");
			Double gia = rs.getDouble("gia");
			Double soLuong = rs.getDouble("soLuong");
			Double thanhTien = rs.getDouble("thanhTien");
			String trangThai = rs.getString("trangThai");
			java.sql.Date ngayTao = rs.getDate("ngayTao");
			
			LichSu ls = new LichSu(maDonHang, tenSanPham, gia, soLuong, thanhTien, trangThai, ngayTao);
			ls.setMaSanPham(maSanPham);
			ds.add(ls);
		}
		
		rs.close();
		cmd.close();
		kn.cn.close();
		
		return ds;
	}
}
