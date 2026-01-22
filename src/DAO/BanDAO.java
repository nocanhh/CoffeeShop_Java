package DAO;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import Modal.Ban;
import Modal.KetNoi;

public class BanDAO {
	
	/**
	 * Lấy tất cả bàn
	 * @return ArrayList chứa tất cả bàn
	 */
	public ArrayList<Ban> layTatCaBan() throws Exception {
		ArrayList<Ban> dsBan = new ArrayList<>();
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		String sql = "SELECT maBan, tenBan, trangThai FROM BAN ORDER BY tenBan";
		
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		ResultSet rs = cmd.executeQuery();
		
		while (rs.next()) {
			Ban ban = new Ban();
			ban.setMaBan(rs.getInt("maBan"));
			ban.setTenBan(rs.getString("tenBan"));
			ban.setTrangThai(rs.getString("trangThai"));
			
			dsBan.add(ban);
		}
		
		rs.close();
		cmd.close();
		kn.cn.close();
		
		return dsBan;
	}
	
	/**
	 * Lấy bàn theo mã
	 * @param maBan - Mã bàn
	 * @return Ban object hoặc null nếu không tìm thấy
	 */
	public Ban layBanTheoMa(int maBan) throws Exception {
		Ban ban = null;
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		String sql = "SELECT maBan, tenBan, trangThai FROM BAN WHERE maBan = ?";
		
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		cmd.setInt(1, maBan);
		ResultSet rs = cmd.executeQuery();
		
		if (rs.next()) {
			ban = new Ban();
			ban.setMaBan(rs.getInt("maBan"));
			ban.setTenBan(rs.getString("tenBan"));
			ban.setTrangThai(rs.getString("trangThai"));
		}
		
		rs.close();
		cmd.close();
		kn.cn.close();
		
		return ban;
	}
	
	/**
	 * Thêm bàn mới
	 * @param tenBan - Tên bàn
	 * @param trangThai - Trạng thái bàn
	 * @return maBan vừa tạo hoặc -1 nếu thất bại
	 */
	public int themBan(String tenBan, String trangThai) throws Exception {
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		String sql = "INSERT INTO BAN(tenBan, trangThai) VALUES(?, ?)";
		
		PreparedStatement cmd = kn.cn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
		cmd.setString(1, tenBan);
		cmd.setString(2, trangThai);
		
		int rowsAffected = cmd.executeUpdate();
		
		int maBan = -1;
		if (rowsAffected > 0) {
			ResultSet rs = cmd.getGeneratedKeys();
			if (rs.next()) {
				maBan = rs.getInt(1);
			}
			rs.close();
		}
		
		cmd.close();
		kn.cn.close();
		
		return maBan;
	}
	
	/**
	 * Cập nhật thông tin bàn
	 * @param maBan - Mã bàn
	 * @param tenBan - Tên bàn
	 * @param trangThai - Trạng thái
	 * @return true nếu thành công, false nếu thất bại
	 */
	public boolean capNhatBan(int maBan, String tenBan, String trangThai) throws Exception {
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		String sql = "UPDATE BAN SET tenBan = ?, trangThai = ? WHERE maBan = ?";
		
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		cmd.setString(1, tenBan);
		cmd.setString(2, trangThai);
		cmd.setInt(3, maBan);
		
		int rowsAffected = cmd.executeUpdate();
		
		cmd.close();
		kn.cn.close();
		
		return rowsAffected > 0;
	}
	
	/**
	 * Xóa bàn
	 * @param maBan - Mã bàn
	 * @return true nếu thành công, false nếu thất bại
	 */
	public boolean xoaBan(int maBan) throws Exception {
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		String sql = "DELETE FROM BAN WHERE maBan = ?";
		
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		cmd.setInt(1, maBan);
		
		int rowsAffected = cmd.executeUpdate();
		
		cmd.close();
		kn.cn.close();
		
		return rowsAffected > 0;
	}
	
	/**
	 * Cập nhật trạng thái bàn
	 * @param maBan - Mã bàn
	 * @param trangThai - Trạng thái mới
	 * @return true nếu thành công, false nếu thất bại
	 */
	public boolean capNhatTrangThai(int maBan, String trangThai) throws Exception {
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		String sql = "UPDATE BAN SET trangThai = ? WHERE maBan = ?";
		
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		cmd.setString(1, trangThai);
		cmd.setInt(2, maBan);
		
		int rowsAffected = cmd.executeUpdate();
		
		cmd.close();
		kn.cn.close();
		
		return rowsAffected > 0;
	}
	
	/**
	 * Lấy danh sách bàn trống
	 * @return ArrayList chứa các bàn có trạng thái "Trống"
	 */
	public ArrayList<Ban> layBanTrong() throws Exception {
		ArrayList<Ban> dsBanTrong = new ArrayList<>();
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		String sql = "SELECT maBan, tenBan, trangThai FROM BAN WHERE trangThai = N'Trống' ORDER BY tenBan";
		
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		ResultSet rs = cmd.executeQuery();
		
		while (rs.next()) {
			Ban ban = new Ban();
			ban.setMaBan(rs.getInt("maBan"));
			ban.setTenBan(rs.getString("tenBan"));
			ban.setTrangThai(rs.getString("trangThai"));
			
			dsBanTrong.add(ban);
		}
		
		rs.close();
		cmd.close();
		kn.cn.close();
		
		return dsBanTrong;
	}
	
	/**
	 * Đếm số lượng bàn theo trạng thái
	 * @param trangThai - Trạng thái cần đếm
	 * @return Số lượng bàn
	 */
	public int demBanTheoTrangThai(String trangThai) throws Exception {
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		
		String sql = "SELECT COUNT(*) as total FROM BAN WHERE trangThai = ?";
		
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		cmd.setString(1, trangThai);
		ResultSet rs = cmd.executeQuery();
		
		int total = 0;
		if (rs.next()) {
			total = rs.getInt("total");
		}
		
		rs.close();
		cmd.close();
		kn.cn.close();
		
		return total;
	}
}
