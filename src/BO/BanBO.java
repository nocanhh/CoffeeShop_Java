package BO;

import java.util.ArrayList;
import DAO.BanDAO;
import Modal.Ban;

public class BanBO {
	private BanDAO banDAO = new BanDAO();

	public ArrayList<Ban> layTatCaBan() {
		try {
			return banDAO.layTatCaBan();
		} catch (Exception e) {
			e.printStackTrace();
			return new ArrayList<>();
		}
	}

	public Ban layBanTheoMa(int maBan) {
		try {
			return banDAO.layBanTheoMa(maBan);
		} catch (Exception e) {
			e.printStackTrace();
			return null;
		}
	}

	public ArrayList<Ban> layBanTrong() {
		try {
			return banDAO.layBanTrong();
		} catch (Exception e) {
			e.printStackTrace();
			return new ArrayList<>();
		}
	}
	
	public int themBan(String tenBan, String trangThai) {
		try {
			return banDAO.themBan(tenBan, trangThai);
		} catch (Exception e) {
			e.printStackTrace();
			return -1;
		}
	}

	public boolean capNhatBan(int maBan, String tenBan, String trangThai) {
		try {
			return banDAO.capNhatBan(maBan, tenBan, trangThai);
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}
	}

	public boolean xoaBan(int maBan) {
		try {
			return banDAO.xoaBan(maBan);
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}
	}

	public boolean capNhatTrangThai(int maBan, String trangThai) {
		try {
			return banDAO.capNhatTrangThai(maBan, trangThai);
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}
	}
	
	public int demBanTheoTrangThai(String trangThai) {
		try {
			return banDAO.demBanTheoTrangThai(trangThai);
		} catch (Exception e) {
			e.printStackTrace();
			return 0;
		}
	}
}
