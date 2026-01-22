package Modal;

public class SanPham {
	private int maSanPham;
	private String tenSanPham;
	private double gia;
	private String hinhAnh;
	private String moTa;
	private boolean trangThai;
	private int maLoai;
	private String tenLoai;
	
	public SanPham() {
		super();
	}

	public SanPham(String tenSanPham, double gia, String hinhAnh) {
		super();
		this.tenSanPham = tenSanPham;
		this.gia = gia;
		this.hinhAnh = hinhAnh;
	}

	public SanPham(String tenSanPham, double gia, String hinhAnh, int maLoai) {
		super();
		this.tenSanPham = tenSanPham;
		this.gia = gia;
		this.hinhAnh = hinhAnh;
		this.maLoai = maLoai;
	}

	public int getMaSanPham() {
		return maSanPham;
	}

	public void setMaSanPham(int maSanPham) {
		this.maSanPham = maSanPham;
	}

	public SanPham(int maSanPham, String tenSanPham, double gia, String hinhAnh, int maLoai) {
		super();
		this.maSanPham = maSanPham;
		this.tenSanPham = tenSanPham;
		this.gia = gia;
		this.hinhAnh = hinhAnh;
		this.maLoai = maLoai;
	}

	public String getTenSanPham() {
		return tenSanPham;
	}
	public void setTenSanPham(String tenSanPham) {
		this.tenSanPham = tenSanPham;
	}
	public double getGia() {
		return gia;
	}
	public void setGia(double gia) {
		this.gia = gia;
	}
	public String getHinhAnh() {
		return hinhAnh;
	}
	public void setHinhAnh(String hinhAnh) {
		this.hinhAnh = hinhAnh;
	}
	public String getMoTa() {
		return moTa;
	}
	public void setMoTa(String moTa) {
		this.moTa = moTa;
	}
	public boolean isTrangThai() {
		return trangThai;
	}
	public void setTrangThai(boolean trangThai) {
		this.trangThai = trangThai;
	}
	public int getMaLoai() {
		return maLoai;
	}
	public void setMaLoai(int maLoai) {
		this.maLoai = maLoai;
	}
	public String getTenLoai() {
		return tenLoai;
	}
	public void setTenLoai(String tenLoai) {
		this.tenLoai = tenLoai;
	}
}
