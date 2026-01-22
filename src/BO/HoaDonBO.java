package BO;

import java.util.ArrayList;
import DAO.HoaDonDAO;
import Modal.ChiTietHoaDon;
import Modal.HoaDon;

public class HoaDonBO {
	private HoaDonDAO hoaDonDAO = new HoaDonDAO();

	public ArrayList<HoaDon> layTatCaHoaDon() {
		try {
			return hoaDonDAO.layTatCaHoaDon();
		} catch (Exception e) {
			e.printStackTrace();
			return new ArrayList<>();
		}
	}

	public HoaDon layHoaDonTheoMa(int maHoaDon) {
		try {
			return hoaDonDAO.layHoaDonTheoMa(maHoaDon);
		} catch (Exception e) {
			e.printStackTrace();
			return null;
		}
	}

	public boolean xoaHoaDon(int maHoaDon) {
		try {
			return hoaDonDAO.xoaHoaDon(maHoaDon);
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}
	}

	public ArrayList<HoaDon> layHoaDonTheoNgay(String tuNgay, String denNgay) {
		try {
			return hoaDonDAO.layHoaDonTheoNgay(tuNgay, denNgay);
		} catch (Exception e) {
			e.printStackTrace();
			return new ArrayList<>();
		}
	}
	
	public double tinhTongDoanhThu() {
		try {
			return hoaDonDAO.tinhTongDoanhThu();
		} catch (Exception e) {
			e.printStackTrace();
			return 0;
		}
	}
	
	public ArrayList<ChiTietHoaDon> layChiTietHoaDon(int maDonHang) {
		try {
			return hoaDonDAO.layChiTietHoaDon(maDonHang);
		} catch (Exception e) {
			e.printStackTrace();
			return new ArrayList<>();
		}
	}
}
