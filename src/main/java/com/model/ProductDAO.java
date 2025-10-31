
package com.model;

import java.sql.*;
import java.util.*;

public class ProductDAO {

    // DB connection method (reuse DAO.getcon() if available)
    public static Connection getConnection() {
        return DAO.getcon();
    }

    // ✅ Get products by category name
    public List<Product> getProductsByCategory(String categoryName) {
        List<Product> list = new ArrayList<>();
        try {
            Connection con = getConnection();

            // 🔹 Correct column names & join condition
            String sql = "SELECT p.product_id, p.category_id, p.product_name, p.price, p.image, p.description " +
                         "FROM products p " +
                         "JOIN categories c ON p.category_id = c.category_id " +
                         "WHERE c.category_name = ?";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, categoryName);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Product p = new Product(
                    rs.getInt("product_id"),
                    rs.getInt("category_id"),
                    rs.getString("product_name"),
                    rs.getDouble("price"),
                    rs.getString("image"),
                    rs.getString("description"),
                    1 // ✅ default quantity
                );
                list.add(p);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // ✅ Get product by ID
    public Product getProductById(int id) {
        Product p = null;
        try {
            Connection con = getConnection();
            String query = "SELECT * FROM products WHERE product_id = ?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                p = new Product(
                    rs.getInt("product_id"),
                    rs.getInt("category_id"),
                    rs.getString("product_name"),
                    rs.getDouble("price"),
                    rs.getString("image"),
                    rs.getString("description"),
                    1 // ✅ default quantity
                );
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return p;
    }
}
