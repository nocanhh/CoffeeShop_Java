package BO;

import java.util.ArrayList;

import DAO.NguyenLieuDAO;
import Modal.NguyenLieu;

public class NguyenLieuBO {
	NguyenLieuDAO nguyenLieuDAO = new NguyenLieuDAO();
	
	public ArrayList<NguyenLieu> layDanhSachNguyenLieu() throws Exception {
		return nguyenLieuDAO.layDanhSachNguyenLieu();
	}
	
	public NguyenLieu layNguyenLieuTheoID(int maNguyenLieu) throws Exception {
		return nguyenLieuDAO.layNguyenLieuTheoID(maNguyenLieu);
	}
	
	public boolean themNguyenLieu(String tenNguyenLieu, double soLuong, String donVi) throws Exception {
		return nguyenLieuDAO.themNguyenLieu(tenNguyenLieu, soLuong, donVi);
	}
	
	public boolean capNhatNguyenLieu(int maNguyenLieu, String tenNguyenLieu, double soLuong, String donVi) throws Exception {
		return nguyenLieuDAO.capNhatNguyenLieu(maNguyenLieu, tenNguyenLieu, soLuong, donVi);
	}
	
	public boolean xoaNguyenLieu(int maNguyenLieu) throws Exception {
		return nguyenLieuDAO.xoaNguyenLieu(maNguyenLieu);
	}
}
