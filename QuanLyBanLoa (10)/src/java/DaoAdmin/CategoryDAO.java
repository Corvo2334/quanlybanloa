/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package DaoAdmin;

import ModelAdmin.Category;
import UtilsAdmin.DBConnection;
import java.util.ArrayList;
import java.util.List;
import java.sql.*;
/**
 *
 * @author QUANG TRUNG
 */
public class CategoryDAO {
    public List<Category> getAllCategories() {
    List<Category> list = new ArrayList<>();
    String sql = "SELECT CategoryID, CategoryName FROM Categories";

    try (java.sql.Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

        while (rs.next()) {
            Category c = new Category();
            c.setCategoryID(rs.getInt("CategoryID"));
            c.setCategoryName(rs.getString("CategoryName"));
            list.add(c);
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
    return list;
}

}
