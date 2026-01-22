package Modal;

public class Ban {
	private int maBan;
	private String tenBan;
	private String trangThai;
	
	// Constructor không tham số
	public Ban() {
	}
	
	// Constructor đầy đủ
	public Ban(int maBan, String tenBan, String trangThai) {
		this.maBan = maBan;
		this.tenBan = tenBan;
		this.trangThai = trangThai;
	}

	// Getters và Setters
	public int getMaBan() {
		return maBan;
	}

	public void setMaBan(int maBan) {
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
}
