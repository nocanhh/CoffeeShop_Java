package Modal;

import java.util.Date;

public class HoaDon {
	private int maHoaDon;
	private int maDonHang;
	private double tongTien;
	private Date ngayTao;
	
	// Thông tin bổ sung từ JOIN
	private String tenKhachHang;
	private String tenBan;
	private String trangThaiDonHang;
	
	// Constructor không tham số
	public HoaDon() {
	}
	
	// Constructor đầy đủ
	public HoaDon(int maHoaDon, int maDonHang, double tongTien, Date ngayTao) {
		this.maHoaDon = maHoaDon;
		this.maDonHang = maDonHang;
		this.tongTien = tongTien;
		this.ngayTao = ngayTao;
	}

	// Getters và Setters
	public int getMaHoaDon() {
		return maHoaDon;
	}

	public void setMaHoaDon(int maHoaDon) {
		this.maHoaDon = maHoaDon;
	}

	public int getMaDonHang() {
		return maDonHang;
	}

	public void setMaDonHang(int maDonHang) {
		this.maDonHang = maDonHang;
	}

	public double getTongTien() {
		return tongTien;
	}

	public void setTongTien(double tongTien) {
		this.tongTien = tongTien;
	}

	public Date getNgayTao() {
		return ngayTao;
	}

	public void setNgayTao(Date ngayTao) {
		this.ngayTao = ngayTao;
	}

	public String getTenKhachHang() {
		return tenKhachHang;
	}

	public void setTenKhachHang(String tenKhachHang) {
		this.tenKhachHang = tenKhachHang;
	}

	public String getTenBan() {
		return tenBan;
	}

	public void setTenBan(String tenBan) {
		this.tenBan = tenBan;
	}

	public String getTrangThaiDonHang() {
		return trangThaiDonHang;
	}

	public void setTrangThaiDonHang(String trangThaiDonHang) {
		this.trangThaiDonHang = trangThaiDonHang;
	}
}
