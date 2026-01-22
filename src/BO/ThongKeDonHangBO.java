package BO;

import java.util.List;
import DAO.ThongKeDonHangDAO;
import Modal.ThongKeDonHang;

public class ThongKeDonHangBO {
    private ThongKeDonHangDAO dao = new ThongKeDonHangDAO();

    public List<ThongKeDonHang> layThongKeDonHang(String loaiThongKe, String date, String month, String year) throws Exception {
        if (loaiThongKe == null || loaiThongKe.trim().isEmpty()) {
            throw new IllegalArgumentException("Loai thong ke khong hop le");
        }

        loaiThongKe = loaiThongKe.trim().toUpperCase();

        if (!loaiThongKe.equals("GIO") && !loaiThongKe.equals("NGAY") && !loaiThongKe.equals("THANG")) {
            throw new IllegalArgumentException("Loai thong ke khong hop le, chi chap nhan: GIO, NGAY, THANG");
        }

        return dao.GetThongKeDonHang(loaiThongKe, date, month, year);
    }
}
