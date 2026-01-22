package Modal;

public class GioHang {
	private int maSanPham;
	private String tenSanPham;
	private String anh;
	private double gia;
	private int soLuong;
	private double thanhTien;
	
	public GioHang() {
		super();
	}
	
	public GioHang(int maSanPham, String tenSanPham, String anh, double gia, int soLuong) {
		super();
		this.maSanPham = maSanPham;
		this.tenSanPham = tenSanPham;
		this.anh = anh;
		this.gia = gia;
		this.soLuong = soLuong;
		this.thanhTien = soLuong * gia;
	}
	
	public int getMaSanPham() {
		return maSanPham;
	}
	
	public void setMaSanPham(int maSanPham) {
		this.maSanPham = maSanPham;
	}
	
	public String getTenSanPham() {
		return tenSanPham;
	}
	
	public void setTenSanPham(String tenSanPham) {
		this.tenSanPham = tenSanPham;
	}
	
	public String getAnh() {
		return anh;
	}
	
	public void setAnh(String anh) {
		this.anh = anh;
	}
	
	public double getGia() {
		return gia;
	}
	
	public void setGia(double gia) {
		this.gia = gia;
	}
	
	public int getSoLuong() {
		return soLuong;
	}
	
	public void setSoLuong(int soLuong) {
		this.soLuong = soLuong;
	}
	
	public double getThanhTien() {
		return soLuong * gia;
	}
	
	public void setThanhTien(double thanhTien) {
		this.thanhTien = thanhTien;
	}
}
