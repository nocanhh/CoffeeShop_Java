package Modal;

import java.sql.Date;

public class LichSu {
	private int maDonHang;
	private int maSanPham;
	private String tenSanPham;
	private Double gia;
	private Double soLuong;
	private Double thanhTien;
	private String trangThai; // "Chờ xử lý", "Đang pha chế", "Huỷ"
	private Date ngayMua;
	
	public LichSu() {
		super();
	}
	
	public LichSu(int maDonHang, String tenSanPham, Double gia, Double soLuong, 
				  Double thanhTien, String trangThai, Date ngayMua) {
		super();
		this.maDonHang = maDonHang;
		this.tenSanPham = tenSanPham;
		this.gia = gia;
		this.soLuong = soLuong;
		this.thanhTien = thanhTien;
		this.trangThai = trangThai;
		this.ngayMua = ngayMua;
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
	public Double getGia() {
		return gia;
	}
	public void setGia(Double gia) {
		this.gia = gia;
	}
	public Double getSoLuong() {
		return soLuong;
	}
	public void setSoLuong(Double soLuongMua) {
		this.soLuong = soLuongMua;
	}
	public Double getThanhTien() {
		return thanhTien;
	}
	public void setThanhTien(Double thanhTien) {
		this.thanhTien = thanhTien;
	}
	
	public String getTrangThai() {
		return trangThai;
	}
	public void setTrangThai(String trangThai) {
		this.trangThai = trangThai;
	}
	
	public Date getNgayMua() {
		return ngayMua;
	}
	public void setNgayMua(Date ngayMua) {
		this.ngayMua = ngayMua;
	}
	
	// Phương thức tiện ích kiểm tra trạng thái
	public boolean isChoXuLy() {
		return "Chờ xử lý".equals(trangThai);
	}
	
	public boolean isDangPhaChE() {
		return "Đang pha chế".equals(trangThai);
	}
	
	public boolean isHuy() {
		return "Huỷ".equals(trangThai);
	}
	
	public boolean isDaHoanThanh() {
		// Giả sử có thêm trạng thái hoàn thành
		return "Hoàn thành".equals(trangThai) || "Đã thanh toán".equals(trangThai);
	}
}
