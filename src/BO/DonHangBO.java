package BO;

import java.util.ArrayList;
import DAO.DonHangDAO;
import DAO.BanDAO;
import Modal.DonHang;
import Modal.ChiTietDonHang;

public class DonHangBO {
	private DonHangDAO donHangDAO = new DonHangDAO();

	public ArrayList<DonHang> layTatCaDonHang() {
		try {
			return donHangDAO.layTatCaDonHang();
		} catch (Exception e) {
			e.printStackTrace();
			return new ArrayList<>();
		}
	}
	
	public ArrayList<DonHang> layDonHangTheoTrangThai(String trangThai) {
		try {
			return donHangDAO.layDonHangTheoTrangThai(trangThai);
		} catch (Exception e) {
			e.printStackTrace();
			return new ArrayList<>();
		}
	}
	
	public DonHang layDonHangTheoMa(int maDonHang) {
		try {
			return donHangDAO.layDonHangTheoMa(maDonHang);
		} catch (Exception e) {
			e.printStackTrace();
			return null;
		}
	}
	
	public boolean capNhatTrangThai(int maDonHang, String trangThai) {
		try {
			return donHangDAO.capNhatTrangThai(maDonHang, trangThai);
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}
	}
	
	public int themDonHang(int maNguoiDung, double tongTien, String phuongThucThanhToan) {
		try {
			return donHangDAO.themDonHang(maNguoiDung, tongTien, phuongThucThanhToan);
		} catch (Exception e) {
			e.printStackTrace();
			return -1;
		}
	}
	
	public boolean themChiTietDonHang(int maDonHang, int maSanPham, int soLuong, double giaTaiThoiDiem) {
		try {
			return donHangDAO.themChiTietDonHang(maDonHang, maSanPham, soLuong, giaTaiThoiDiem);
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}
	}
	
	public boolean ganBanChoDonHang(int maDonHang, int maBan) {
		try {
			boolean success = donHangDAO.ganBanChoDonHang(maDonHang, maBan);
			if (success) {
				// Update table status to 'Đang dùng'
				BanDAO banDAO = new BanDAO();
				banDAO.capNhatTrangThai(maBan, "Đang dùng");
			}
			return success;
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}
	}
	
	public ArrayList<String[]> layDanhSachBan() {
		try {
			return donHangDAO.layDanhSachBan();
		} catch (Exception e) {
			e.printStackTrace();
			return new ArrayList<>();
		}
	}
	
	public int taoHoaDonTuDonHang(int maDonHang) {
		try {
			return donHangDAO.taoHoaDonTuDonHang(maDonHang);
		} catch (Exception e) {
			e.printStackTrace();
			return -1;
		}
	}
	
	public boolean kiemTraDaCoHoaDon(int maDonHang) {
		try {
			return donHangDAO.kiemTraDaCoHoaDon(maDonHang);
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}
	}
	
	public ArrayList<ChiTietDonHang> layChiTietDonHang(int maDonHang) {
		try {
			return donHangDAO.layChiTietDonHang(maDonHang);
		} catch (Exception e) {
			e.printStackTrace();
			return new ArrayList<>();
		}
	}
}
