package Modal;

public class NguoiDung {
	private int maNguoiDung;
	private String tenDangNhap;
	private String matKhauMaHoa;
	private String hoTen;
	private String email;
	private String soDienThoai;
	private int maVaiTro;
	private String tenvaiTro;
	private boolean trangThai;
	private java.util.Date ngayTao;
	
	public NguoiDung() {
		super();
	}
	
	// Constructor cho đăng ký - CHỈ DÀNH CHO CUSTOMER
	public NguoiDung(String tenDangNhap, String matKhauMaHoa, String hoTen, 
					 String email, String soDienThoai) {
		super();
		this.tenDangNhap = tenDangNhap;
		this.matKhauMaHoa = matKhauMaHoa;
		this.hoTen = hoTen;
		this.email = email;
		this.soDienThoai = soDienThoai;
		this.maVaiTro = 3; // LUÔN LÀ 3 (KHÁCH HÀNG) - Không thể thay đổi khi đăng ký
		this.trangThai = true;
	}

	public int getMaNguoiDung() {
		return maNguoiDung;
	}

	public void setMaNguoiDung(int maNguoiDung) {
		this.maNguoiDung = maNguoiDung;
	}

	public String getTenDangNhap() {
		return tenDangNhap;
	}

	public void setTenDangNhap(String tenDangNhap) {
		this.tenDangNhap = tenDangNhap;
	}

	public String getMatKhauMaHoa() {
		return matKhauMaHoa;
	}

	public void setMatKhauMaHoa(String matKhauMaHoa) {
		this.matKhauMaHoa = matKhauMaHoa;
	}

	public String getHoTen() {
		return hoTen;
	}

	public void setHoTen(String hoTen) {
		this.hoTen = hoTen;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getSoDienThoai() {
		return soDienThoai;
	}

	public void setSoDienThoai(String soDienThoai) {
		this.soDienThoai = soDienThoai;
	}

	public int getMaVaiTro() {
		return maVaiTro;
	}

	public void setMaVaiTro(int maVaiTro) {
		this.maVaiTro = maVaiTro;
	}
	

	public String getTenvaiTro() {
		return tenvaiTro;
	}

	public void setTenvaiTro(String tenvaiTro) {
		this.tenvaiTro = tenvaiTro;
	}

	public boolean isTrangThai() {
		return trangThai;
	}

	public void setTrangThai(boolean trangThai) {
		this.trangThai = trangThai;
	}

	public java.util.Date getNgayTao() {
		return ngayTao;
	}

	public void setNgayTao(java.util.Date ngayTao) {
		this.ngayTao = ngayTao;
	}
}
