package BO;

import java.util.ArrayList;

import DAO.LoaiDAO;
import Modal.Loai;

public class LoaiBO {
	LoaiDAO ldao = new LoaiDAO();

	public ArrayList<Loai> getloai() throws Exception {
		return ldao.getLoai();
	}
	
	// Phương thức cho quản lý menu
	public ArrayList<Loai> layDanhSachLoai() throws Exception {
		return ldao.getLoai();
	}
}
