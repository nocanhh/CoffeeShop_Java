package DAO;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import Modal.KetNoi;
import Modal.SanPham;

public class SanPhamDAO {

    public ArrayList<SanPham> getDanhSachSanPham() throws Exception {

        ArrayList<SanPham> ds = new ArrayList<>();

        KetNoi kn = new KetNoi();
        kn.ketnoi();

        String sql = "SELECT maSanPham, tenSanPham, gia, hinhAnh, maLoai FROM SAN_PHAM WHERE trangThai = 1";
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        ResultSet rs = cmd.executeQuery();

        while (rs.next()) {
            int maSanPham = rs.getInt("maSanPham");
            String tenSanPham = rs.getString("tenSanPham");
            double gia = rs.getDouble("gia");
            String hinhAnh = rs.getString("hinhAnh");
            int maLoai = rs.getInt("maLoai");

            ds.add(new SanPham(maSanPham, tenSanPham, gia, hinhAnh, maLoai));
        }

        rs.close();
        cmd.close();
        kn.cn.close();

        return ds;
    }
    
    public ArrayList<SanPham> getDanhSachSanPhamTheoLoai(int maLoai) throws Exception {

        ArrayList<SanPham> ds = new ArrayList<>();

        KetNoi kn = new KetNoi();
        kn.ketnoi();

        String sql = "SELECT maSanPham, tenSanPham, gia, hinhAnh, maLoai FROM SAN_PHAM WHERE maLoai = ? AND trangThai = 1";
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        cmd.setInt(1, maLoai);
        ResultSet rs = cmd.executeQuery();

        while (rs.next()) {
            int maSanPham = rs.getInt("maSanPham");
            String tenSanPham = rs.getString("tenSanPham");
            double gia = rs.getDouble("gia");
            String hinhAnh = rs.getString("hinhAnh");
            int loai = rs.getInt("maLoai");

            ds.add(new SanPham(maSanPham, tenSanPham, gia, hinhAnh, loai));
        }

        rs.close();
        cmd.close();
        kn.cn.close();

        return ds;
    }
    
    /**
     * Lấy danh sách tất cả sản phẩm với thông tin loại (cho Admin)
     */
    public ArrayList<SanPham> layDanhSachSanPhamQuanLy() throws Exception {
        ArrayList<SanPham> ds = new ArrayList<>();
        KetNoi kn = new KetNoi();
        kn.ketnoi();

        String sql = "SELECT sp.maSanPham, sp.tenSanPham, sp.gia, sp.hinhAnh, sp.moTa, " +
                     "sp.trangThai, sp.maLoai, l.tenLoai " +
                     "FROM SAN_PHAM sp " +
                     "LEFT JOIN LOAI l ON sp.maLoai = l.maLoai " +
                     "ORDER BY sp.maSanPham DESC";
        
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        ResultSet rs = cmd.executeQuery();

        while (rs.next()) {
            SanPham sp = new SanPham();
            sp.setMaSanPham(rs.getInt("maSanPham"));
            sp.setTenSanPham(rs.getString("tenSanPham"));
            sp.setGia(rs.getDouble("gia"));
            sp.setHinhAnh(rs.getString("hinhAnh"));
            sp.setMoTa(rs.getString("moTa"));
            sp.setTrangThai(rs.getBoolean("trangThai"));
            sp.setMaLoai(rs.getInt("maLoai"));
            sp.setTenLoai(rs.getString("tenLoai"));
            ds.add(sp);
        }

        rs.close();
        cmd.close();
        kn.cn.close();

        return ds;
    }
    
    /**
     * Lấy thông tin sản phẩm theo ID
     */
    public SanPham laySanPhamTheoID(int maSanPham) throws Exception {
        KetNoi kn = new KetNoi();
        kn.ketnoi();

        String sql = "SELECT sp.maSanPham, sp.tenSanPham, sp.gia, sp.hinhAnh, sp.moTa, " +
                     "sp.trangThai, sp.maLoai, l.tenLoai " +
                     "FROM SAN_PHAM sp " +
                     "LEFT JOIN LOAI l ON sp.maLoai = l.maLoai " +
                     "WHERE sp.maSanPham = ?";
        
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        cmd.setInt(1, maSanPham);
        ResultSet rs = cmd.executeQuery();

        SanPham sp = null;
        if (rs.next()) {
            sp = new SanPham();
            sp.setMaSanPham(rs.getInt("maSanPham"));
            sp.setTenSanPham(rs.getString("tenSanPham"));
            sp.setGia(rs.getDouble("gia"));
            sp.setHinhAnh(rs.getString("hinhAnh"));
            sp.setMoTa(rs.getString("moTa"));
            sp.setTrangThai(rs.getBoolean("trangThai"));
            sp.setMaLoai(rs.getInt("maLoai"));
            sp.setTenLoai(rs.getString("tenLoai"));
        }

        rs.close();
        cmd.close();
        kn.cn.close();

        return sp;
    }
    
    /**
     * Thêm sản phẩm mới
     */
    public boolean themSanPham(SanPham sp) throws Exception {
        KetNoi kn = new KetNoi();
        kn.ketnoi();

        String sql = "INSERT INTO SAN_PHAM(tenSanPham, gia, hinhAnh, moTa, trangThai, maLoai) " +
                     "VALUES(?, ?, ?, ?, ?, ?)";
        
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        cmd.setString(1, sp.getTenSanPham());
        cmd.setDouble(2, sp.getGia());
        cmd.setString(3, sp.getHinhAnh());
        cmd.setString(4, sp.getMoTa());
        cmd.setBoolean(5, sp.isTrangThai());
        cmd.setInt(6, sp.getMaLoai());

        int rowsAffected = cmd.executeUpdate();

        cmd.close();
        kn.cn.close();

        return rowsAffected > 0;
    }
    
    /**
     * Cập nhật sản phẩm
     */
    public boolean capNhatSanPham(SanPham sp) throws Exception {
        KetNoi kn = new KetNoi();
        kn.ketnoi();

        String sql = "UPDATE SAN_PHAM SET tenSanPham = ?, gia = ?, hinhAnh = ?, " +
                     "moTa = ?, trangThai = ?, maLoai = ? " +
                     "WHERE maSanPham = ?";
        
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        cmd.setString(1, sp.getTenSanPham());
        cmd.setDouble(2, sp.getGia());
        cmd.setString(3, sp.getHinhAnh());
        cmd.setString(4, sp.getMoTa());
        cmd.setBoolean(5, sp.isTrangThai());
        cmd.setInt(6, sp.getMaLoai());
        cmd.setInt(7, sp.getMaSanPham());

        int rowsAffected = cmd.executeUpdate();

        cmd.close();
        kn.cn.close();

        return rowsAffected > 0;
    }
    
    /**
     * Thay đổi trạng thái sản phẩm (Bật/Tắt)
     */
    public boolean thayDoiTrangThai(int maSanPham, boolean trangThai) throws Exception {
        KetNoi kn = new KetNoi();
        kn.ketnoi();

        String sql = "UPDATE SAN_PHAM SET trangThai = ? WHERE maSanPham = ?";
        
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        cmd.setBoolean(1, trangThai);
        cmd.setInt(2, maSanPham);

        int rowsAffected = cmd.executeUpdate();

        cmd.close();
        kn.cn.close();

        return rowsAffected > 0;
    }
}

