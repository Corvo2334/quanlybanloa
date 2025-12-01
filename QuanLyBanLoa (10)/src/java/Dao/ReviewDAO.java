package Dao;

import Model.Review;
import Utils.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ReviewDAO {

    // Lấy danh sách đánh giá theo ProductID (hiển thị ở chi tiết sản phẩm)
    public List<Review> getReviewsByProductId(int productId) {
        List<Review> reviews = new ArrayList<>();
        String sql = "SELECT * FROM reviews WHERE ProductID = ? ORDER BY ReviewDate DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, productId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Review r = new Review();
                r.setReviewID(rs.getInt("ReviewID"));
                r.setProductID(rs.getInt("ProductID"));
                r.setUserID(rs.getInt("UserID"));
                r.setRating(rs.getInt("Rating"));
                r.setComment(rs.getString("Comment"));
                r.setIsPurchased(rs.getBoolean("IsPurchased"));
                
                // Định dạng ngày đẹp: 2025-11-06 14:30
                Timestamp ts = rs.getTimestamp("ReviewDate");
                if (ts != null) {
                    r.setReviewDate(ts.toString().substring(0, 16).replace("T", " "));
                }

                reviews.add(r);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return reviews;
    }

    // (Tùy chọn) Thêm đánh giá mới
    public boolean addReview(Review review) {
        String sql = "INSERT INTO reviews (ProductID, UserID, Rating, Comment, IsPurchased) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, review.getProductID());
            ps.setInt(2, review.getUserID());
            ps.setInt(3, review.getRating());
            ps.setString(4, review.getComment());
            ps.setBoolean(5, review.isIsPurchased());

            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    public static boolean insertReview(Review r) {
        String sql = """
            INSERT INTO Reviews (ProductID, UserID, Rating, Comment, IsPurchased, ReviewDate)
            VALUES (?, ?, ?, ?, ?, GETDATE())
            """;

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, r.getProductID());
            ps.setInt(2, r.getUserID());
            ps.setInt(3, r.getRating());
            ps.setString(4, r.getComment());
            ps.setBoolean(5, true); // vì chỉ cho đánh giá khi đã mua

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

     public static int getProductIDByOrder(int orderID) {
        String sql = "SELECT TOP 1 ProductID FROM OrderDetails WHERE OrderID=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, orderID);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt("ProductID");
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }
     // =================== LẤY REVIEW THEO PRODUCT ===================
    public static List<Review> getReviewsByProduct(int productID) {
        List<Review> list = new ArrayList<>();
        String sql = """
            SELECT * FROM Reviews
            WHERE ProductID = ?
            ORDER BY ReviewDate DESC
            """;

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, productID);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Review r = new Review(
                        rs.getInt("ReviewID"),
                        rs.getInt("ProductID"),
                        rs.getInt("UserID"),
                        rs.getInt("Rating"),
                        rs.getString("Comment"),
                        rs.getBoolean("IsPurchased"),
                        rs.getString("ReviewDate")
                );
                list.add(r);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // =================== KIỂM TRA ĐÃ ĐÁNH GIÁ CHƯA ===================
    public static boolean isReviewed(int productID, int userID) {
        String sql = """
            SELECT COUNT(*) 
            FROM Reviews 
            WHERE ProductID = ? AND UserID = ?
            """;

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, productID);
            ps.setInt(2, userID);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // =================== TRUNG BÌNH SAO ===================
    public static double getAverageRating(int productID) {
        String sql = """
            SELECT AVG(CAST(Rating AS FLOAT)) 
            FROM Reviews 
            WHERE ProductID = ?
            """;

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, productID);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getDouble(1);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    // =================== DEM SO LUONG REVIEW ===================
    public static int countReview(int productID) {
        String sql = "SELECT COUNT(*) FROM Reviews WHERE ProductID=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, productID);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);

        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }
}