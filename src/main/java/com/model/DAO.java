package com.model;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class DAO {
	public static Connection getcon() 
	{
		Connection con=null;
		try
		{
		Class.forName("com.mysql.cj.jdbc.Driver");
		con=DriverManager.getConnection("jdbc:mysql://localhost:3306/onlineshopping" , "root"  , "akshada2881");
		System.out.println(con);
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		return con;
		 
		
	}
	
	public int signUp(Data d)
	{
		int res=0;
		try
		{
		Connection con=DAO.getcon();
		
		PreparedStatement pst=con.prepareStatement("insert into users values(?,?,?,?,?,?,?)");
		
		
		pst.setInt(1, d.getUId());
		pst.setString(2, d.getName());
		pst.setString(3, d.getEmail());
		pst.setString(4, d.getPassword());
		pst.setString(5, d.getDob());
		pst.setLong(6, d.getPhoneno());
		pst.setString(7, d.getGender());
		
		
		res=pst.executeUpdate();
		}
		
		catch (Exception e)
		{
			e.printStackTrace();
		}
		return res;
	}

}
