package Modal;

public class NguyenLieu {
	private int maNguyenLieu;
	private String tenNguyenLieu;
	private double soLuong;
	private String donVi;
	
	public NguyenLieu() {
	}
	
	public NguyenLieu(int maNguyenLieu, String tenNguyenLieu, double soLuong, String donVi) {
		this.maNguyenLieu = maNguyenLieu;
		this.tenNguyenLieu = tenNguyenLieu;
		this.soLuong = soLuong;
		this.donVi = donVi;
	}

	public int getMaNguyenLieu() {
		return maNguyenLieu;
	}

	public void setMaNguyenLieu(int maNguyenLieu) {
		this.maNguyenLieu = maNguyenLieu;
	}

	public String getTenNguyenLieu() {
		return tenNguyenLieu;
	}

	public void setTenNguyenLieu(String tenNguyenLieu) {
		this.tenNguyenLieu = tenNguyenLieu;
	}

	public double getSoLuong() {
		return soLuong;
	}

	public void setSoLuong(double soLuong) {
		this.soLuong = soLuong;
	}

	public String getDonVi() {
		return donVi;
	}

	public void setDonVi(String donVi) {
		this.donVi = donVi;
	}
}
