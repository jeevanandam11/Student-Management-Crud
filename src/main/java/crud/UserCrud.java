package crud;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class UserCrud {
	public static Connection getConnection() {
		Connection con=null;
		try {
			Class.forName("com.mysql.jdbc.Driver");
			con=DriverManager.getConnection("jdbc:mysql://localhost:3306/crud","root","ssajm5158");
		}catch(Exception e) {
			System.out.println(e);
		}return con;
	}
	public static int save(Variables u) {
		int status=0;
		try {
			Connection con=getConnection();
			PreparedStatement ps=con.prepareStatement("insert into students(name,email,gender,address,country)values(?,?,?,?,?)");
			ps.setString(1, u.getName());
			ps.setString(2, u.getEmail());
			ps.setString(3, u.getGender());
			ps.setString(4, u.getAddress());
			ps.setString(5, u.getCountry());
			status=ps.executeUpdate();		
			}catch(Exception e) {
				System.out.println(e);
			}return status;
	}
	public static int update(Variables u) {
		int status=0;
		try {
			Connection con=getConnection();
			PreparedStatement ps=con.prepareStatement("UPDATE students SET name=?,email=?,gender=?,address=?,country=? where id=?");
			System.out.println(u.getName());
			System.out.println(u.getEmail());
			System.out.println(u.getGender());
			System.out.println(u.getAddress());
			System.out.println(u.getCountry());
			System.out.println(u.getId());
			ps.setString(1, u.getName());
			ps.setString(2, u.getEmail());
			ps.setString(3, u.getGender());
			ps.setString(4, u.getAddress());
			ps.setString(5, u.getCountry());
			ps.setInt(6, u.getId());
			status=ps.executeUpdate();
			ps.close();
			con.close();
		}catch(Exception e) {
			System.out.println(e);
		}return status;
	}
	public static int delete(Variables u) {
		int status=0;
		try {
			Connection con=getConnection();
			PreparedStatement ps=con.prepareStatement("Delete from students where id=?");
			ps.setInt(1, u.getId());
			status=ps.executeUpdate();
		}catch(Exception e) {
			System.out.println(e);
		}return status;
	}
	public static ResultSet getAllRecords() {
		ResultSet rs=null;
		Connection con=getConnection();
		try {
			PreparedStatement ps=con.prepareStatement("select* from students");
			rs=ps.executeQuery();
		}catch(Exception e) {
			System.out.println(e);
		}return rs;
	}
	public static Variables getRecordByID(int id) {
		Variables u=null;
		Connection con=getConnection();
		try {
			PreparedStatement ps=con.prepareStatement("select *from students where id=?");
			ps.setInt(1, id);
			ResultSet rs=ps.executeQuery();
			while(rs.next()) {
				u=new Variables();
				u.setId(rs.getInt("id"));
				u.setName(rs.getString("name"));
				u.setEmail(rs.getString("email"));
				u.setGender(rs.getString("gender"));
				u.setAddress(rs.getString("address"));
				u.setCountry(rs.getString("country"));
				
			}
		}catch(Exception e) {
			System.out.println(e);
		}return u;
	}

}
