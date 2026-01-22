package Modal;

public class ChiTietDonHang {
	private int maChiTiet;
	private int maDonHang;
	private int maSanPham;
	private String tenSanPham;
	private int soLuong;
	private double giaTaiThoiDiem;
	private double thanhTien;
	
	public ChiTietDonHang() {
	}
	
	public ChiTietDonHang(int maChiTiet, int maDonHang, int maSanPham, String tenSanPham, 
						  int soLuong, double giaTaiThoiDiem, double thanhTien) {
		this.maChiTiet = maChiTiet;
		this.maDonHang = maDonHang;
		this.maSanPham = maSanPham;
		this.tenSanPham = tenSanPham;
		this.soLuong = soLuong;
		this.giaTaiThoiDiem = giaTaiThoiDiem;
		this.thanhTien = thanhTien;
	}

	public int getMaChiTiet() {
		return maChiTiet;
	}

	public void setMaChiTiet(int maChiTiet) {
		this.maChiTiet = maChiTiet;
	}

	public int getMaDonHang() {
		return maDonHang;
	}

	public void setMaDonHang(int maDonHang) {
		this.maDonHang = maDonHang;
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

	public int getSoLuong() {
		return soLuong;
	}

	public void setSoLuong(int soLuong) {
		this.soLuong = soLuong;
	}

	public double getGiaTaiThoiDiem() {
		return giaTaiThoiDiem;
	}

	public void setGiaTaiThoiDiem(double giaTaiThoiDiem) {
		this.giaTaiThoiDiem = giaTaiThoiDiem;
	}

	public double getThanhTien() {
		return thanhTien;
	}

	public void setThanhTien(double thanhTien) {
		this.thanhTien = thanhTien;
	}
}
