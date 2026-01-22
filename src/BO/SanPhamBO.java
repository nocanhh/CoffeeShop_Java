package BO;

import java.util.ArrayList;

import DAO.SanPhamDAO;
import Modal.SanPham;

public class SanPhamBO {

    SanPhamDAO spDAO = new SanPhamDAO();

    public ArrayList<SanPham> getDanhSachSanPham() throws Exception {
        return spDAO.getDanhSachSanPham();
    }
    
    public ArrayList<SanPham> getDanhSachSanPhamTheoLoai(int maLoai) throws Exception {
        return spDAO.getDanhSachSanPhamTheoLoai(maLoai);
    }
  
	public ArrayList<SanPham> layDanhSachSanPhamQuanLy() throws Exception {
		return spDAO.layDanhSachSanPhamQuanLy();
	}
	
	public SanPham laySanPhamTheoID(int maSanPham) throws Exception {
		return spDAO.laySanPhamTheoID(maSanPham);
	}
	
	public boolean themSanPham(SanPham sp) throws Exception {
		return spDAO.themSanPham(sp);
	}
	
	public boolean capNhatSanPham(SanPham sp) throws Exception {
		return spDAO.capNhatSanPham(sp);
	}
	
	public boolean thayDoiTrangThai(int maSanPham, boolean trangThai) throws Exception {
		return spDAO.thayDoiTrangThai(maSanPham, trangThai);
	}
}
