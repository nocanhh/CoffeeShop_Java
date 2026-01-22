package Modal;

public class SanPhamBanChay {
    private String tenSanPham;
    private String hinhAnh;
    private int soLuongBan;
    private int gia;
    
    public SanPhamBanChay() {
    }
    
    public SanPhamBanChay(String tenSanPham, String hinhAnh, int soLuongBan, int gia) {
        this.tenSanPham = tenSanPham;
        this.hinhAnh = hinhAnh;
        this.soLuongBan = soLuongBan;
        this.gia = gia;
    }
    
    public String getTenSanPham() {
        return tenSanPham;
    }
    
    public void setTenSanPham(String tenSanPham) {
        this.tenSanPham = tenSanPham;
    }
    
    public String getHinhAnh() {
        return hinhAnh;
    }
    
    public void setHinhAnh(String hinhAnh) {
        this.hinhAnh = hinhAnh;
    }
    
    public int getSoLuongBan() {
        return soLuongBan;
    }
    
    public void setSoLuongBan(int soLuongBan) {
        this.soLuongBan = soLuongBan;
    }
    
    public int getGia() {
        return gia;
    }
    
    public void setGia(int gia) {
        this.gia = gia;
    }
}
