package Modal;

public class ChiTietHoaDon {
	private int maSanPham;
	private String tenSanPham;
	private int soLuong;
	private double giaTaiThoiDiem;
	private double thanhTien;
	
	// Constructor không tham số
	public ChiTietHoaDon() {
	}
	
	// Constructor đầy đủ
	public ChiTietHoaDon(int maSanPham, String tenSanPham, int soLuong, double giaTaiThoiDiem) {
		this.maSanPham = maSanPham;
		this.tenSanPham = tenSanPham;
		this.soLuong = soLuong;
		this.giaTaiThoiDiem = giaTaiThoiDiem;
		this.thanhTien = soLuong * giaTaiThoiDiem;
	}

	// Getters và Setters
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

	public int getSoLuong() {
		return soLuong;
	}

	public void setSoLuong(int soLuong) {
		this.soLuong = soLuong;
		this.thanhTien = soLuong * giaTaiThoiDiem;
	}

	public double getGiaTaiThoiDiem() {
		return giaTaiThoiDiem;
	}

	public void setGiaTaiThoiDiem(double giaTaiThoiDiem) {
		this.giaTaiThoiDiem = giaTaiThoiDiem;
		this.thanhTien = soLuong * giaTaiThoiDiem;
	}

	public double getThanhTien() {
		return thanhTien;
	}

	public void setThanhTien(double thanhTien) {
		this.thanhTien = thanhTien;
	}
}
