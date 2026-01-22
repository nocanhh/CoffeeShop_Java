package Modal;

public class ThongKeDonHang {
	private Integer bangGio;
	private Integer bangNgay;
	private Integer bangThang;
	private int soLuong;
	private Long tongDoanhThu;
	
	private ThongKeDonHang(Integer bangGio, Integer bangNgay, Integer bangThang, int soLuong, Long tongDoanhThu) {
		this.bangGio = bangGio;
		this.bangNgay = bangNgay;
		this.bangThang = bangThang;
		this.soLuong = soLuong;
		this.tongDoanhThu = tongDoanhThu;
	}
	
	public static ThongKeDonHang ThongKeDonHangTheoGio(Integer bangGio, int soLuong, Long tongDoanhThu) {
		return new ThongKeDonHang(bangGio, null, null, soLuong, tongDoanhThu);
	}
	
	public static ThongKeDonHang ThongKeDonHangTheoNgay(Integer bangNgay, int soLuong, Long tongDoanhThu) {
		return new ThongKeDonHang(null, bangNgay, null, soLuong, tongDoanhThu);
	}
	
	public static ThongKeDonHang ThongKeDonHangTheoThang(Integer bangThang, int soLuong, Long tongDoanhThu) {
		return new ThongKeDonHang(null, null, bangThang, soLuong, tongDoanhThu);
	}
	
	// Getters
	public Integer getBangGio() {
		return bangGio;
	}
	
	public Integer getBangNgay() {
		return bangNgay;
	}
	
	public Integer getBangThang() {
		return bangThang;
	}
	
	public int getSoLuong() {
		return soLuong;
	}
	
	public String getThoiGian() {
		if (bangGio != null) {
			return bangGio + ":00";
		} else if (bangNgay != null) {
			return "Ngày " + bangNgay;
		} else if (bangThang != null) {
			return "Tháng " + bangThang;
		}
		return "N/A";
	}
	
	public int getSoDonHang() {
		return soLuong;
	}
	
	public long getDoanhThu() {
		return tongDoanhThu;
	}
}

