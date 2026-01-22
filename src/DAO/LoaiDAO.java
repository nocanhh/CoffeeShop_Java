package DAO;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import Modal.KetNoi;
import Modal.Loai;

public class LoaiDAO {
	public ArrayList<Loai> getLoai() throws Exception{
	    ArrayList<Loai> ds= new ArrayList<Loai>();
	    //b1: Kết nối vao csdl
	      KetNoi kn= new KetNoi();
	      kn.ketnoi();
	    //b2: Thiet lap cau lenh sql
	      String sql= "select * from LOAI";
	      PreparedStatement cmd = kn.cn.prepareStatement(sql);
	    //b3: Truyen tham so vao cau lẹnh sql (neu co)
	      //b4: Cho thuc hien cau lenh sql
	      ResultSet rs= cmd.executeQuery();
	    //b5: Duyet rs va luu vao mang dong
	      while(rs.next()) {
	    	  int maloai =rs.getInt("maloai");
	    	  String tenloai=rs.getString("tenloai");
	    	  ds.add(new Loai(maloai, tenloai));
	      }
	    //b6: Dong  cac doi tuong dang mo: rs, ket noi
	      rs.close();kn.cn.close();
	    return ds;
	}
}
