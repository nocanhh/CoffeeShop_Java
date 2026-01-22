package Modal;

import java.util.Date;

public class DonHang {
	private int maDonHang;
	private int maNguoiDung;
	private String tenNguoiDung;
	private Integer maBan;
	private String tenBan;
	private String trangThai;
	private double tongTien;
	private Date ngayTao;
	
	public DonHang() {
	}
	
	public DonHang(int maDonHang, int maNguoiDung, String tenNguoiDung, Integer maBan, 
				   String tenBan, String trangThai, double tongTien, Date ngayTao) {
		this.maDonHang = maDonHang;
		this.maNguoiDung = maNguoiDung;
		this.tenNguoiDung = tenNguoiDung;
		this.maBan = maBan;
		this.tenBan = tenBan;
		this.trangThai = trangThai;
		this.tongTien = tongTien;
		this.ngayTao = ngayTao;
	}

	public int getMaDonHang() {
		return maDonHang;
	}

	public void setMaDonHang(int maDonHang) {
		this.maDonHang = maDonHang;
	}

	public int getMaNguoiDung() {
		return maNguoiDung;
	}

	public void setMaNguoiDung(int maNguoiDung) {
		this.maNguoiDung = maNguoiDung;
	}

	public String getTenNguoiDung() {
		return tenNguoiDung;
	}

	public void setTenNguoiDung(String tenNguoiDung) {
		this.tenNguoiDung = tenNguoiDung;
	}

	public Integer getMaBan() {
		return maBan;
	}

	public void setMaBan(Integer maBan) {
		this.maBan = maBan;
	}

	public String getTenBan() {
		return tenBan;
	}

	public void setTenBan(String tenBan) {
		this.tenBan = tenBan;
	}

	public String getTrangThai() {
		return trangThai;
	}

	public void setTrangThai(String trangThai) {
		this.trangThai = trangThai;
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
}
