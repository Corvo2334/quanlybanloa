package Dao;
import java.sql.*;
import java.util.*;
import Model.Product;
import Model.Spec;
import Utils.DBConnection;

public class ProductDAO {
    public List<Product> getAllProducts() {
    List<Product> list = new ArrayList<>();
    String sql = "SELECT p.*, " +
                 "COALESCE(AVG(r.Rating), 0) AS AvgRating, " +
                 "COUNT(r.ReviewID) AS ReviewCount " +
                 "FROM Products p " +
                 "LEFT JOIN Reviews r ON p.ProductID = r.ProductID " +
                 "GROUP BY p.ProductID";

    try (Connection conn = DBConnection.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql);
         ResultSet rs = ps.executeQuery()) {

        while (rs.next()) {
            Product p = new Product();
            p.setId(rs.getInt("ProductID"));
            p.setName(rs.getString("ProductName"));
            p.setPrice(rs.getDouble("Price"));
            p.setOldPrice(rs.getDouble("OldPrice"));
            p.setStock(rs.getInt("StockQuantity"));
            p.setDescription(rs.getString("Description"));
            p.setDetailContent(rs.getString("DetailContent"));  // THÊM DÒNG NÀY

            // Tính trung bình + số lượng đánh giá (không cần 2 hàm riêng nữa)
            double avg = rs.getDouble("AvgRating");
            p.setAverageRating(avg);
            p.setReviewCount(rs.getInt("ReviewCount"));

            list.add(p);
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
    return list;
}
    
    public double getAverageRating(int productId) {
    double avgRating = 0;
    String sql = "SELECT AVG(Rating) FROM Reviews WHERE ProductID = ?";
    try {
        Connection conn = DBConnection.getConnection();
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, productId);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            avgRating = rs.getDouble(1);
        }
        conn.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
    return avgRating;
}

public int getReviewCount(int productId) {
    int count = 0;
    String sql = "SELECT COUNT(*) FROM Reviews WHERE ProductID = ?";
    try {
        Connection conn = DBConnection.getConnection();
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, productId);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            count = rs.getInt(1);
        }
        conn.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
    return count;
}
public Product getProductById(int id) {
    Product p = null;
    String sql = "SELECT p.*, " +
                 "COALESCE(AVG(r.Rating), 0) AS AvgRating, " +
                 "COUNT(r.ReviewID) AS ReviewCount " +
                 "FROM Products p " +
                 "LEFT JOIN Reviews r ON p.ProductID = r.ProductID " +
                 "WHERE p.ProductID = ? " +
                 "GROUP BY p.ProductID";

    try (Connection conn = DBConnection.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {

        ps.setInt(1, id);
        try (ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                p = new Product();
                p.setId(rs.getInt("ProductID"));
                p.setName(rs.getString("ProductName"));
                p.setPrice(rs.getDouble("Price"));
                p.setOldPrice(rs.getDouble("OldPrice"));
                p.setStock(rs.getInt("StockQuantity"));
                p.setDescription(rs.getString("Description"));
                p.setDetailContent(rs.getString("DetailContent"));  // THÊM DÒNG NÀY

                p.setAverageRating(rs.getDouble("AvgRating"));
                p.setReviewCount(rs.getInt("ReviewCount"));
            }
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
    return p;
}
public List<Spec> getSpecsByProductId(int productId) {
    List<Spec> specs = new ArrayList<>();
    String sql = "SELECT * FROM ProductSpecs WHERE ProductID = ? ORDER BY SpecID";
    
    try (Connection conn = DBConnection.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {
         
        ps.setInt(1, productId);
        ResultSet rs = ps.executeQuery();
        
        while (rs.next()) {
            Spec s = new Spec();
            s.setSpecID(rs.getInt("SpecID"));
            s.setProductID(rs.getInt("ProductID"));
            s.setSpecName(rs.getString("SpecName"));
            s.setSpecValue(rs.getString("SpecValue"));
            specs.add(s);
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
    return specs;
}
public List<Product> searchByName(String keyword) {
    List<Product> list = new ArrayList<>();
    
    // Câu lệnh SQL mới: JOIN với Reviews và tính toán Rating/Count
    String sql = "SELECT p.*, " +
                 "COALESCE(AVG(r.Rating), 0) AS AvgRating, " +
                 "COUNT(r.ReviewID) AS ReviewCount " +
                 "FROM Products p " +
                 "LEFT JOIN Reviews r ON p.ProductID = r.ProductID " +
                 "WHERE p.ProductName LIKE ? " +
                 "GROUP BY p.ProductID";

    try (Connection conn = DBConnection.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {

        ps.setString(1, "%" + keyword + "%");
        
        try (ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Product p = new Product();
                
                // Set các thuộc tính cơ bản
                p.setId(rs.getInt("ProductID"));
                p.setName(rs.getString("ProductName"));
                p.setPrice(rs.getDouble("Price"));
                p.setOldPrice(rs.getDouble("OldPrice"));
                p.setStock(rs.getInt("StockQuantity"));
                p.setDescription(rs.getString("Description"));
                p.setDetailContent(rs.getString("DetailContent"));

                // THÊM: Set các thuộc tính ĐÁNH GIÁ được tính toán từ SQL
                p.setAverageRating(rs.getDouble("AvgRating"));
                p.setReviewCount(rs.getInt("ReviewCount"));

                list.add(p);
            }
        } // Kết thúc try-with-resources cho ResultSet
    } catch (Exception e) {
        e.printStackTrace();
    }
    return list;
}
    
}
