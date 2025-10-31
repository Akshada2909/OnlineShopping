package com.model;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.Vector;

import javax.sql.rowset.JdbcRowSet;
import javax.sql.rowset.RowSetFactory;
import javax.sql.rowset.RowSetProvider;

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
	
	
	public List validate() {
		List li=new Vector();
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			
			RowSetFactory rf=RowSetProvider.newFactory();
			
			JdbcRowSet jrs=rf.createJdbcRowSet();
			jrs.setUrl("jdbc:mysql://localhost:3306/onlineshopping");
			jrs.setUsername("root");
			jrs.setPassword("akshada2881");
			
			jrs.setCommand("select email, password from users");
			
			jrs.execute();
			
			while(jrs.next()) {
				li.add( jrs.getString("email"));
				li.add( jrs.getString("password"));
			}
			
		}catch (Exception e) {
			e.printStackTrace();
		}
		
			return li;
	}
	
	
	public List<Category> getCategories() {
	    List<Category> list = new ArrayList<>();
	    try {
	        Connection con = getcon(); // tumhara existing getcon() method
	        String sql = "SELECT category_id, category_name, category_image FROM categories";
	        PreparedStatement pst = con.prepareStatement(sql);
	        ResultSet rs = pst.executeQuery();
	        while(rs.next()) {
	            Category c = new Category(
	                rs.getInt("category_id"),
	                rs.getString("category_name"),
	                rs.getString("category_image")
	            );
	            list.add(c);
	        }
	    } catch(Exception e) {
	        e.printStackTrace();
	    }
	    return list;
	}
	
	 // Fetch All Categories
    public List<Category> getAllCategories() {
        List<Category> list = new ArrayList<>();

        try {
            Connection con = getcon();
            String sql = "SELECT * FROM categories";
            PreparedStatement pst = con.prepareStatement(sql);
            ResultSet rs = pst.executeQuery();

            while(rs.next()) {
                Category c = new Category(
                    rs.getInt("category_id"),
                    rs.getString("category_name"),
                    rs.getString("category_image")
                );
                list.add(c);
            }

        } catch(Exception e) { e.printStackTrace(); }
        return list;
    }

	
	public List<Category> searchCategories(String keyword) {
	    List<Category> list = new ArrayList<>();
	    try {
	    	 Connection con = getcon(); // tumhara existing getcon() method
	        String query = "SELECT * FROM categories WHERE category_name LIKE ?";
	        PreparedStatement ps = con.prepareStatement(query);
	        ps.setString(1, "%" + keyword + "%");
	        ResultSet rs = ps.executeQuery();

	        while (rs.next()) {
	            Category c = new Category();
	            c.setId(rs.getInt("category_id"));
	            c.setName(rs.getString("category_name"));
	            c.setImage(rs.getString("category_image"));
	            list.add(c);
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return list;
	}

	

}
