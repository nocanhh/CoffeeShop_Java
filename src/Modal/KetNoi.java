package Modal;

import java.sql.Connection;
import java.sql.DriverManager;

public class KetNoi {
	public Connection cn;
	public void ketnoi() throws Exception{
	   Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
	   cn= (Connection) DriverManager.getConnection("jdbc:sqlserver://ADMIN-PC\\SQLEXPRESS:1433;databaseName=cfShop1;user=sa; password=123");
	   System.out.println("Da ket noi");
	}
}
