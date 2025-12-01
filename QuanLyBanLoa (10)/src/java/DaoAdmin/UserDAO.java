package DaoAdmin;

import ModelAdmin.Product;
import ModelAdmin.User;
import UtilsAdmin.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class UserDAO {

    public List<User> getAllUsers() {
        List<User> list = new ArrayList<>();
        String sql = "SELECT UserID, FullName, Email, Phone, CreatedAt, LastLogin FROM users";

        try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                User p = new User();
                p.setUserID(rs.getInt("UserID"));
                p.setFullName(rs.getString("FullName"));
                p.setEmail(rs.getString("Email"));
                p.setPhone(rs.getString("Phone"));
                p.setCreatedAt(rs.getDate("CreatedAt"));
                p.setLastLogin(rs.getDate("LastLogin"));

                list.add(p);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public void insertProduct(Product p) {
        String sql = "INSERT INTO products "
                + "(ProductName, CategoryID, SupplierID, Price, StockQuantity, Description, OldPrice, DetailContent) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, p.getProductName());
            if (p.getCategoryID() != null) {
                ps.setInt(2, p.getCategoryID());
            } else {
                ps.setNull(2, java.sql.Types.INTEGER);
            }

            if (p.getSupplierID() != null) {
                ps.setInt(3, p.getSupplierID());
            } else {
                ps.setNull(3, java.sql.Types.INTEGER);
            }

            ps.setBigDecimal(4, p.getPrice());
            ps.setInt(5, p.getStockQuantity());
            ps.setString(6, p.getDescription());
            if (p.getOldPrice() != null) {
                ps.setBigDecimal(7, p.getOldPrice());
            } else {
                ps.setNull(7, java.sql.Types.DECIMAL);
            }
            ps.setString(8, p.getDetailContent());

            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void deleteProduct(int productID) {
        String sql = "DELETE FROM products WHERE ProductID = ?";

        try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, productID);
            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

// ...
    public void updateProduct(Product p) {
        String sql = "UPDATE products SET "
                + "ProductName = ?, "
                + "CategoryID = ?, "
                + "SupplierID = ?, "
                + "Price = ?, "
                + "StockQuantity = ?, "
                + "Description = ?, "
                + "OldPrice = ?, "
                + "DetailContent = ? "
                + "WHERE ProductID = ?";

        try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

            // 1. ProductName
            ps.setString(1, p.getProductName());

            // 2. CategoryID (có thể null)
            if (p.getCategoryID() != null) {
                ps.setInt(2, p.getCategoryID());
            } else {
                ps.setNull(2, Types.INTEGER);
            }

            // 3. SupplierID (có thể null)
            if (p.getSupplierID() != null) {
                ps.setInt(3, p.getSupplierID());
            } else {
                ps.setNull(3, Types.INTEGER);
            }

            // 4. Price
            ps.setBigDecimal(4, p.getPrice());

            // 5. StockQuantity
            ps.setInt(5, p.getStockQuantity());

            // 6. Description
            ps.setString(6, p.getDescription());

            // 7. OldPrice (có thể null)
            if (p.getOldPrice() != null) {
                ps.setBigDecimal(7, p.getOldPrice());
            } else {
                ps.setNull(7, Types.DECIMAL);
            }

            // 8. DetailContent
            ps.setString(8, p.getDetailContent());

            // 9. WHERE ProductID = ?
            ps.setInt(9, p.getProductID());

            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
    public List<User> filterUsers(String userID, String fullName, String email, String phone, String createdAt) {
        List<User> list = new ArrayList<>();
        // Sử dụng tên bảng là 'users' để đồng bộ với getAllUsers()
        StringBuilder sql = new StringBuilder("SELECT UserID, FullName, Email, Phone, CreatedAt, LastLogin FROM users WHERE 1=1");
        List<Object> params = new ArrayList<>();

        if (userID != null && !userID.isEmpty()) {
            sql.append(" AND UserID = ?"); // Đảm bảo khớp tên cột 'UserID'
            try { 
                params.add(Integer.parseInt(userID)); 
            } catch (NumberFormatException e) {
                 // Xử lý lỗi nếu userID không phải số (bỏ qua tham số này nếu lỗi)
            }
        }
        if (fullName != null && !fullName.isEmpty()) {
            sql.append(" AND FullName LIKE ?"); // Đảm bảo khớp tên cột 'FullName'
            params.add("%" + fullName + "%");
        }
        if (email != null && !email.isEmpty()) {
            sql.append(" AND Email LIKE ?"); // Đảm bảo khớp tên cột 'Email'
            params.add("%" + email + "%");
        }
        if (phone != null && !phone.isEmpty()) {
            sql.append(" AND Phone LIKE ?"); // Đảm bảo khớp tên cột 'Phone'
            params.add("%" + phone + "%");
        }
        if (createdAt != null && !createdAt.isEmpty()) {
             // Sử dụng CAST nếu cột CreatedAt là DATETIME/TIMESTAMP, hoặc sử dụng hàm DATE
            sql.append(" AND CAST(CreatedAt AS DATE) = ?"); // Đảm bảo khớp tên cột 'CreatedAt'
            params.add(createdAt); // Truyền dưới dạng chuỗi 'yyyy-MM-dd'
        }
        
        // BẮT ĐẦU KẾT NỐI VÀ THỰC THI TRUY VẤN
        try (Connection con = DBConnection.getConnection(); 
             PreparedStatement ps = con.prepareStatement(sql.toString())) {
            
            // Gán các tham số đã thu thập
            int index = 1;
            for (Object param : params) {
                if (param instanceof Integer) {
                    ps.setInt(index++, (Integer) param);
                } else if (param instanceof String) {
                    ps.setString(index++, (String) param);
                } 
                // Có thể thêm các loại dữ liệu khác nếu cần (như Date)
            }
            
            // Thực thi truy vấn và đọc kết quả
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    User p = new User();
                    p.setUserID(rs.getInt("UserID"));
                    p.setFullName(rs.getString("FullName"));
                    p.setEmail(rs.getString("Email"));
                    p.setPhone(rs.getString("Phone"));
                    p.setCreatedAt(rs.getDate("CreatedAt"));
                    p.setLastLogin(rs.getDate("LastLogin"));
                    list.add(p);
                }
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        } catch (Exception e) {
             e.printStackTrace();
        }

        return list;
    }

}
