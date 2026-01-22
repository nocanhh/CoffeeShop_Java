package BO;

import java.util.ArrayList;
import DAO.LichSuDAO;
import Modal.LichSu;

public class LichSuBO {
	LichSuDAO lsDAO = new LichSuDAO();
	
	// Lấy lịch sử mua hàng theo mã người dùng
	public ArrayList<LichSu> getLichSuByMaNguoiDung(int maNguoiDung) throws Exception {
		return lsDAO.getLichSuByMaNguoiDung(maNguoiDung);
	}
	
	// Lấy tất cả lịch sử mua hàng
	public ArrayList<LichSu> getAllLichSu() throws Exception {
		return lsDAO.getAllLichSu();
	}

	
	// Tính tổng tiền đã mua (loại trừ đơn bị huỷ)
	public Double getTongTienDaMua(int maNguoiDung) throws Exception {
		ArrayList<LichSu> ds = getLichSuByMaNguoiDung(maNguoiDung);
		Double tongTien = 0.0;
		for(LichSu ls : ds) {
			// Không tính đơn đã huỷ
			if(!ls.isHuy()) {
				tongTien += ls.getThanhTien();
			}
		}
		return tongTien;
	}
	
	// Đếm số đơn hàng (không tính đơn huỷ)
	public int getSoDonHang(int maNguoiDung) throws Exception {
		ArrayList<LichSu> ds = getLichSuByMaNguoiDung(maNguoiDung);
		// Đếm số đơn hàng duy nhất (theo maDonHang)
		ArrayList<Integer> dsMaDonHang = new ArrayList<Integer>();
		for(LichSu ls : ds) {
			if(!ls.isHuy() && !dsMaDonHang.contains(ls.getMaDonHang())) {
				dsMaDonHang.add(ls.getMaDonHang());
			}
		}
		return dsMaDonHang.size();
	}
}
