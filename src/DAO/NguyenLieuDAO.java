package DAO;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import Modal.KetNoi;
import Modal.NguyenLieu;

public class NguyenLieuDAO {
	
	// Lấy danh sách tất cả nguyên liệu
	public ArrayList<NguyenLieu> layDanhSachNguyenLieu() throws Exception {
		ArrayList<NguyenLieu> ds = new ArrayList<NguyenLieu>();
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		String sql = "SELECT * FROM KHO_NGUYEN_LIEU ORDER BY maNguyenLieu ASC";
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		ResultSet rs = cmd.executeQuery();
		
		while(rs.next()) {
			int maNguyenLieu = rs.getInt("maNguyenLieu");
			String tenNguyenLieu = rs.getString("tenNguyenLieu");
			double soLuong = rs.getDouble("soLuong");
			String donVi = rs.getString("donVi");
			
			ds.add(new NguyenLieu(maNguyenLieu, tenNguyenLieu, soLuong, donVi));
		}
		
		rs.close();
		kn.cn.close();
		return ds;
	}
	
	// Lấy nguyên liệu theo ID
	public NguyenLieu layNguyenLieuTheoID(int maNguyenLieu) throws Exception {
		NguyenLieu nguyenLieu = null;
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		String sql = "SELECT * FROM KHO_NGUYEN_LIEU WHERE maNguyenLieu = ?";
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		cmd.setInt(1, maNguyenLieu);
		ResultSet rs = cmd.executeQuery();
		
		if(rs.next()) {
			String tenNguyenLieu = rs.getString("tenNguyenLieu");
			double soLuong = rs.getDouble("soLuong");
			String donVi = rs.getString("donVi");
			
			nguyenLieu = new NguyenLieu(maNguyenLieu, tenNguyenLieu, soLuong, donVi);
		}
		
		rs.close();
		kn.cn.close();
		return nguyenLieu;
	}
	
	// Thêm nguyên liệu mới
	public boolean themNguyenLieu(String tenNguyenLieu, double soLuong, String donVi) throws Exception {
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		String sql = "INSERT INTO KHO_NGUYEN_LIEU (tenNguyenLieu, soLuong, donVi) VALUES (?, ?, ?)";
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		cmd.setString(1, tenNguyenLieu);
		cmd.setDouble(2, soLuong);
		cmd.setString(3, donVi);
		
		int result = cmd.executeUpdate();
		kn.cn.close();
		return result > 0;
	}
	
	// Cập nhật nguyên liệu
	public boolean capNhatNguyenLieu(int maNguyenLieu, String tenNguyenLieu, double soLuong, String donVi) throws Exception {
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		String sql = "UPDATE KHO_NGUYEN_LIEU SET tenNguyenLieu = ?, soLuong = ?, donVi = ? WHERE maNguyenLieu = ?";
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		cmd.setString(1, tenNguyenLieu);
		cmd.setDouble(2, soLuong);
		cmd.setString(3, donVi);
		cmd.setInt(4, maNguyenLieu);
		
		int result = cmd.executeUpdate();
		kn.cn.close();
		return result > 0;
	}
	
	// Xóa nguyên liệu
	public boolean xoaNguyenLieu(int maNguyenLieu) throws Exception {
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		String sql = "DELETE FROM KHO_NGUYEN_LIEU WHERE maNguyenLieu = ?";
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		cmd.setInt(1, maNguyenLieu);
		
		int result = cmd.executeUpdate();
		kn.cn.close();
		return result > 0;
	}
}
