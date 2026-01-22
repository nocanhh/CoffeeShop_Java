package DAO;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import Modal.KetNoi;
import Modal.SanPham;
import Modal.ThongKeDonHang;

public class ThongKeDonHangDAO {
	
	private String theoGioSQL = """		
			SELECT 
				DATEPART(HOUR, ngayTao) AS MocThoiGian, 
				COUNT(maHoaDon) as SoLuong,
				SUM(tongTien) as DoanhThu
			FROM HOA_DON
			WHERE CAST(ngayTao AS DATE) = ?
			GROUP BY DATEPART(HOUR, ngayTao) 
			""";
	
	private String theoNgaySQL = """
			SELECT 
				DAY(ngayTao) AS MocThoiGian, 
				COUNT(maHoaDon) as SoLuong,
				SUM(tongTien) as DoanhThu
			FROM HOA_DON
			WHERE 
				MONTH(ngayTao) = ? 
				AND YEAR(ngayTao) = ?
			GROUP BY 
				DAY(ngayTao)
			""";
	
	private String theoThangSQL = """
				SELECT 
					MONTH(ngayTao) AS MocThoiGian,
					COUNT(maHoaDon) as SoLuong,
					SUM(tongTien) as DoanhThu
				FROM HOA_DON
				WHERE 
					YEAR(ngayTao) = ? 
				GROUP BY 
					MONTH(ngayTao)
			""";
	
	public List<ThongKeDonHang> GetThongKeDonHang(String mocThoiGian, String date, String month, String year) throws Exception {
		List<ThongKeDonHang> ds = new ArrayList<ThongKeDonHang>();
		String sqlStm = null;
		
		System.out.println("Mốc thời gian: " + mocThoiGian);
		System.out.println("Date: " + date + ", Month: " + month + ", Year: " + year);

		switch (mocThoiGian) {
			case "GIO":
				sqlStm = theoGioSQL;
				break;
			case "NGAY":
				sqlStm = theoNgaySQL;
				break;
			case "THANG":
				sqlStm = theoThangSQL;
				break;
		}
		
		System.out.println("SQL: " + sqlStm);

		KetNoi kn = new KetNoi();
        kn.ketnoi();
        
		PreparedStatement cmd = kn.cn.prepareStatement(sqlStm);
		
		// Set parameters based on type
		switch (mocThoiGian) {
			case "GIO":
				if (date != null && !date.isEmpty()) {
					cmd.setString(1, date);
				} else {
					cmd.setDate(1, new java.sql.Date(System.currentTimeMillis()));
				}
				break;
			case "NGAY":
				if (month != null && !month.isEmpty()) {
					String[] parts = month.split("-");
					cmd.setInt(1, Integer.parseInt(parts[1])); // month
					cmd.setInt(2, Integer.parseInt(parts[0])); // year
				} else {
					java.util.Calendar cal = java.util.Calendar.getInstance();
					cmd.setInt(1, cal.get(java.util.Calendar.MONTH) + 1);
					cmd.setInt(2, cal.get(java.util.Calendar.YEAR));
				}
				break;
			case "THANG":
				if (year != null && !year.isEmpty()) {
					cmd.setInt(1, Integer.parseInt(year));
				} else {
					java.util.Calendar cal = java.util.Calendar.getInstance();
					cmd.setInt(1, cal.get(java.util.Calendar.YEAR));
				}
				break;
		}
		
		ResultSet rs = cmd.executeQuery();

        while (rs.next()) {
            Integer mocTG = rs.getInt("MocThoiGian");
            Integer soLuong = rs.getInt("SoLuong");
			Long tongDoanhThu = rs.getLong("DoanhThu");
            switch (mocThoiGian) {
				case "GIO":
					ds.add(ThongKeDonHang.ThongKeDonHangTheoGio(mocTG, soLuong, tongDoanhThu));
					break;
				case "NGAY":
					ds.add(ThongKeDonHang.ThongKeDonHangTheoNgay(mocTG, soLuong, tongDoanhThu));
					break;
				case "THANG":
					ds.add(ThongKeDonHang.ThongKeDonHangTheoThang(mocTG, soLuong, tongDoanhThu));
					break;
			}
			System.out.println("MocTG: " + mocTG + ", SoLuong: " + soLuong + ", DoanhThu: " + tongDoanhThu);
        }

        rs.close();
        cmd.close();
        kn.cn.close();
        
		return ds;
	}
}
