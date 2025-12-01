package Dao;

import java.sql.*;
import Model.User;
import Utils.DBConnection;
import Utils.HashUtil;
import java.time.LocalDateTime;

public class UserDAO {

//    public User checkLogin(String email, String password) {
//        User user = null;
//        String sql = "SELECT * FROM users WHERE Email = ? AND PasswordHash = ?";
//
//        try (Connection conn = DBConnection.getConnection(); 
//                PreparedStatement ps = conn.prepareStatement(sql)) {
//
//            ps.setString(1, email);
//            ps.setString(2, password);
//
//            try (ResultSet rs = ps.executeQuery()) {
//                if (rs.next()) {
//                    // Xử lý LastLogin có thể NULL
//                    Timestamp lastLoginTs = rs.getTimestamp("LastLogin");
//                    LocalDateTime lastLogin = lastLoginTs != null ? lastLoginTs.toLocalDateTime() : null;
//
//                    user = new User(
//                            rs.getInt("UserID"),
//                            rs.getString("FullName"),
//                            rs.getString("Email"),
//                            rs.getString("Phone"),
//                            rs.getString("PasswordHash"),
//                            rs.getTimestamp("CreatedAt").toLocalDateTime(),
//                            lastLogin
//                    );
//
//                    // Cập nhật LastLogin
//                    try (PreparedStatement update = conn.prepareStatement(
//                            "UPDATE users SET LastLogin = NOW() WHERE UserID = ?")) {
//                        update.setInt(1, user.getUserID());
//                        update.executeUpdate();
//                    }
//                }
//            }
//        } catch (Exception e) {
//            e.printStackTrace();
//        }
//        return user;
//    }
    public boolean updateUser(int userID, String fullName, String email, String phone) {
        String sql = "UPDATE Users SET fullName = ?, email = ?, phone = ? WHERE userID = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, fullName);
            ps.setString(2, email);
            ps.setString(3, phone);
            ps.setInt(4, userID);

            int rowsUpdated = ps.executeUpdate();
            return rowsUpdated > 0; // true nếu cập nhật thành công

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    public User getUserByID(int userID) {
        String sql = "SELECT * FROM Users WHERE userID = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, userID);
            var rs = ps.executeQuery();

            if (rs.next()) {
                User user = new User();
                user.setUserID(rs.getInt("userID"));
                user.setFullName(rs.getString("fullName"));
                user.setEmail(rs.getString("email"));
                user.setPhone(rs.getString("phone"));
                return user;
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public User checkLogin(String email, String password) {
    User user = null;
    String sql = "SELECT * FROM users WHERE Email = ? AND PasswordHash = ?";

    try (Connection conn = DBConnection.getConnection(); 
         PreparedStatement ps = conn.prepareStatement(sql)) {

        // Hash password nhập vào trước khi check
        ps.setString(1, email);
        ps.setString(2, HashUtil.hashPassword(password));

        try (ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                Timestamp lastLoginTs = rs.getTimestamp("LastLogin");
                LocalDateTime lastLogin = lastLoginTs != null ? lastLoginTs.toLocalDateTime() : null;

                user = new User(
                        rs.getInt("UserID"),
                        rs.getString("FullName"),
                        rs.getString("Email"),
                        rs.getString("Phone"),
                        rs.getString("PasswordHash"),
                        rs.getString("ConfirmPasswordHash"), // giữ nguyên
                        rs.getTimestamp("CreatedAt").toLocalDateTime(),
                        lastLogin
                );

                // cập nhật LastLogin
                try (PreparedStatement update = conn.prepareStatement(
                        "UPDATE users SET LastLogin = NOW() WHERE UserID = ?")) {
                    update.setInt(1, user.getUserID());
                    update.executeUpdate();
                }
            }
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
    return user;
}

    public boolean isEmailExists(String email) {
        String sql = "SELECT 1 FROM users WHERE Email = ?";
        try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean insertUser(User user) {
        String sql = "INSERT INTO users (FullName, Email, Phone, PasswordHash, ConfirmPasswordHash, CreatedAt) VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, user.getFullName());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPhone());
            ps.setString(4, user.getPasswordHash());
            ps.setString(5, user.getConfirmPasswordHash());
            ps.setTimestamp(6, Timestamp.valueOf(user.getCreatedAt()));

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
//    public boolean updatePassword(String email, String newPassword, String newConfirmPassword) {
//    String sql = "UPDATE users SET PasswordHash = ?, ConfirmPasswordHash = ? WHERE Email = ?";
//    try (Connection conn = DBConnection.getConnection();
//         PreparedStatement ps = conn.prepareStatement(sql)) {
//
//        ps.setString(1, newPassword);
//        ps.setString(2, newConfirmPassword);// vì bố dùng mật khẩu dạng thường
//        ps.setString(3, email);
//
//        int rows = ps.executeUpdate();
//        return rows > 0; // nếu có ít nhất 1 dòng được cập nhật → thành công
//
//    } catch (Exception e) {
//        System.out.println("Lỗi khi cập nhật mật khẩu cho email: " + email);
//        e.printStackTrace();
//    }
//    return false;
//}
        
    public boolean updatePassword(String email, String newPassword, String newConfirmPassword) {
    String sql = "UPDATE users SET PasswordHash = ?, ConfirmPasswordHash = ? WHERE Email = ?";
    try (Connection conn = DBConnection.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {

        ps.setString(1, HashUtil.hashPassword(newPassword));
        ps.setString(2, HashUtil.hashPassword(newConfirmPassword)); // vẫn lưu confirm
        ps.setString(3, email);

        int rows = ps.executeUpdate();
        return rows > 0;

    } catch (Exception e) {
        System.out.println("Lỗi khi cập nhật mật khẩu cho email: " + email);
        e.printStackTrace();
    }
    return false;
}



}
