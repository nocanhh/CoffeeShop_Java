package BO;

import java.util.ArrayList;
import java.util.List;

import DAO.SanPhamBanChayDAO;
import Modal.SanPhamBanChay;

public class SanPhamBanChayBO {
    private SanPhamBanChayDAO dao = new SanPhamBanChayDAO();
    
    public List<SanPhamBanChay> getTop5SanPhamBanChay() {
        try {
            return dao.getTop5SanPhamBanChay();
        } catch (Exception e) {
            e.printStackTrace();
            return new ArrayList<>();
        }
    }
}
