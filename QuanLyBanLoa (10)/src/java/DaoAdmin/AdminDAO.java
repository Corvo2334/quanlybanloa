/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package DaoAdmin;

import ModelAdmin.Admin;
import UtilsAdmin.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.sql.SQLIntegrityConstraintViolationException;

/**
 *
 * @author QUANG TRUNG
 */
public class AdminDAO {
    
    public Admin checkLogin(String email, String password) {
        Admin admin = null;

        String sql = "SELECT * FROM admins WHERE Email = ? AND PasswordHash = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, email);
            ps.setString(2, password); // ✅ chưa hash

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    admin = new Admin();

                    admin.setAdminID(rs.getInt("AdminID"));
                    admin.setEmployeeID(rs.getString("EmployeeID"));
                    admin.setFullName(rs.getString("FullName"));
                    admin.setGender(rs.getString("Gender"));
                    admin.setDateOfBirth(rs.getDate("DateOfBirth")); // ✅ Date
                    admin.setAddress(rs.getString("Address"));
                    admin.setRole(rs.getString("Role"));
                    admin.setEmail(rs.getString("Email"));
                    admin.setPhone(rs.getString("Phone"));
                    admin.setPassWord(rs.getString("PasswordHash")); // ✅ đúng tên field
                    admin.setCreatedAt(rs.getTimestamp("CreatedAt"));
                    admin.setLastLogin(rs.getTimestamp("LastLogin"));

                    // ✅ cập nhật LastLogin
                    try (PreparedStatement update = conn.prepareStatement(
                            "UPDATE admin SET LastLogin = CURRENT_TIMESTAMP WHERE AdminID = ?")) {
                        update.setInt(1, admin.getAdminID());
                        update.executeUpdate();
                    }
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return admin;
    }
    
    public List<Admin> getAllAdmins() {
        List<Admin> list = new ArrayList<>();
        // Lưu ý: Tên cột 'ROle' nên là 'Role', và 'CratedAt' nên là 'CreatedAt'
        String sql = "SELECT AdminID, EmployeeID, FullName, Gender, DateOfBirth, " +
             "Address, Email, Phone, Role FROM admins";   // ROle ở cuối
        try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Admin p = new Admin();

                // NOTE: Bạn sử dụng "UserID" ở code gốc, nhưng SQL là "AdminID". 
                // Tôi đã sửa lại thành "AdminID" để khớp với SELECT.
                p.setAdminID(rs.getInt("AdminID"));
                p.setEmployeeID(rs.getString("EmployeeID"));
                p.setFullName(rs.getString("FullName"));
                p.setGender(rs.getString("Gender"));
                p.setDateOfBirth(rs.getDate("DateOfBirth"));
                p.setAddress(rs.getString("Address"));
                p.setEmail(rs.getString("Email"));
                p.setPhone(rs.getString("Phone"));
                p.setRole(rs.getString("Role"));

                // Lấy timestamp/datetime cho ngày tạo và lần đăng nhập cuối
                list.add(p);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public void updateAdmin(Admin admin) {
        // ⚠️ Lưu ý: Đảm bảo tên bảng 'Admin' và tên các cột khớp chính xác với CSDL của bạn.
        String sql = "UPDATE admins SET EmployeeID=?, FullName=?, Gender=?, DateOfBirth=?, "
                   + "Address=?, Email=?, Phone=?, Role=? WHERE AdminID=?";
        
        

        try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, admin.getEmployeeID());
            ps.setString(2, admin.getFullName());
            ps.setString(3, admin.getGender());
            
            // Chuyển java.util.Date sang java.sql.Date cho CSDL
            
            if (admin.getDateOfBirth() != null) {
                ps.setDate(4, new java.sql.Date(admin.getDateOfBirth().getTime()));
            } else {
                ps.setNull(4, java.sql.Types.DATE); // Hoặc xử lý lỗi nếu không được null
            }
            
            ps.setString(5, admin.getAddress());
            ps.setString(6, admin.getEmail());
            ps.setString(7, admin.getPhone());
            ps.setString(8, admin.getRole());

            // Tham số 9: Điều kiện WHERE (adminID)
            ps.setInt(9, admin.getAdminID());
            
            // 4. Thực thi câu lệnh
            ps.executeUpdate();
            
        } catch (Exception e) {
            System.err.println("Lỗi khi cập nhật Admin: " + e.getMessage());
            e.printStackTrace();
            // Tùy chọn: ném ngoại lệ RuntimeException để báo lỗi ra tầng Service/Controller
            // throw new RuntimeException("Lỗi CSDL khi cập nhật Admin", e);
        } 
        
    }
    public boolean insertAdmin(Admin a) {
    String sql = "INSERT INTO admins " +
            "(EmployeeID, FullName, Gender, DateOfBirth, Address, Role, Email, Phone, PasswordHash, CreatedAt) " +
            "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setString(1, a.getEmployeeID());
        ps.setString(2, a.getFullName());
        ps.setString(3, a.getGender() != null ? a.getGender() : "Nam");

        // DateOfBirth – xử lý null an toàn
        if (a.getDateOfBirth() != null) {
            ps.setDate(4, new java.sql.Date(a.getDateOfBirth().getTime()));
        } else {
            ps.setNull(4, java.sql.Types.DATE);
        }

        ps.setString(5, a.getAddress());
        ps.setString(6, a.getRole() != null ? a.getRole() : "Admin");
        ps.setString(7, a.getEmail());
        ps.setString(8, a.getPhone());

        // SỬA LỖI CHÍNH: Không được để PasswordHash = null
        String pass = a.getPassWord();
        if (pass != null && !pass.trim().isEmpty()) {
            ps.setString(9, pass);
        } else {
            // Nếu không có mật khẩu → đặt mặc định hoặc báo lỗi
            ps.setString(9, "123456"); // hoặc throw new IllegalArgumentException("Mật khẩu không được để trống");
        }

        // CreatedAt – an toàn 100%
        ps.setTimestamp(10, new java.sql.Timestamp(System.currentTimeMillis()));

        int rows = ps.executeUpdate();
        System.out.println("Thêm admin thành công! Rows affected: " + rows); // để debug
        return true;

    } catch (SQLIntegrityConstraintViolationException e) {
        System.out.println("Email đã tồn tại!");
        return false;
    } catch (SQLException e) {
        e.printStackTrace();
        return false;
    }
}
    public boolean deleteAdmin(int adminID) {
    String sql = "DELETE FROM admins WHERE AdminID = ?";

    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setInt(1, adminID);
        int rows = ps.executeUpdate();

        return rows > 0;

    } catch (SQLException e) {
        e.printStackTrace();
        return false;
    }
}

}
