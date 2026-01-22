package BO;

import java.util.ArrayList;

import Modal.GioHang;

public class GioHangBO {
	private ArrayList<GioHang> ds = new ArrayList<GioHang>();
	
	public ArrayList<GioHang> getDs() {
		return ds;
	}
	
	// Thêm sản phẩm vào giỏ hàng
	public void Them(int maSanPham, String tenSanPham, String anh, double gia, int soLuong) {
		// Kiểm tra sản phẩm đã có trong giỏ chưa
		for(GioHang h: ds) {
			if(h.getMaSanPham() == maSanPham) {
				// Đã có -> tăng số lượng
				h.setSoLuong(h.getSoLuong() + soLuong);
				return;
			}
		}
		// Chưa có -> thêm mới
		ds.add(new GioHang(maSanPham, tenSanPham, anh, gia, soLuong));
	}
	
	// Xóa sản phẩm theo mã sản phẩm
	public void Xoa(int maSanPham) {
		for(GioHang h: ds) {
			if(h.getMaSanPham() == maSanPham) {
				ds.remove(h);
				return;
			}
		}
	}
	
	// Cập nhật số lượng
	public void CapNhatSoLuong(int maSanPham, int soLuong) {
		for(GioHang h: ds) {
			if(h.getMaSanPham() == maSanPham) {
				h.setSoLuong(soLuong);  
				return;
			}
		}
	}
	
	// Xóa toàn bộ giỏ hàng
	public void XoaTatCa() {
		ds.clear();
	}
	
	// Tính tổng tiền
	public double Tong() {
		double tongTien = 0;
		for(GioHang h: ds) {
			tongTien += h.getThanhTien();
		}
		return tongTien;
	}
	
	// Đếm số món trong giỏ
	public int DemSoMon() {
		return ds.size();
	}
	
	// Đếm tổng số lượng sản phẩm
	public int DemTongSoLuong() {
		int tongSoLuong = 0;
		for(GioHang h: ds) {
			tongSoLuong += h.getSoLuong();
		}
		return tongSoLuong;
	}
}
