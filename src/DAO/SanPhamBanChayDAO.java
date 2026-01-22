package DAO;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import Modal.KetNoi;
import Modal.SanPhamBanChay;

public class SanPhamBanChayDAO {
    
    public List<SanPhamBanChay> getTop5SanPhamBanChay() throws Exception {
        List<SanPhamBanChay> danhSach = new ArrayList<>();
        KetNoi kn = new KetNoi();
        kn.ketnoi();
        
        String sql = """
                        SELECT TOP 5 sp.tenSanPham, sp.hinhAnh, sp.gia, COUNT(ct.maSanPham) as soLuongBan
                        FROM CHI_TIET_DON_HANG ct 
                        INNER JOIN SAN_PHAM sp ON ct.maSanPham = sp.maSanPham
                        INNER JOIN DON_HANG dh ON ct.maDonHang = dh.maDonHang 
                        WHERE dh.ngayTao >= DATEADD(MONTH, -1, GETDATE()) 
                        GROUP BY sp.tenSanPham, sp.hinhAnh, sp.gia 
                        ORDER BY COUNT(ct.maSanPham) DESC
                    """;
        
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        ResultSet rs = cmd.executeQuery();
        
        while (rs.next()) {
            String tenSanPham = rs.getString("tenSanPham");
            String hinhAnh = rs.getString("hinhAnh");
            int soLuongBan = rs.getInt("soLuongBan");
            int gia = rs.getInt("gia");
            
            danhSach.add(new SanPhamBanChay(tenSanPham, hinhAnh, soLuongBan, gia));
        }
        
        rs.close();
        kn.cn.close();
        return danhSach;
    }
}
