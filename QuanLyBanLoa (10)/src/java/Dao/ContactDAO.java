package Dao;

import Model.ContactMessage;
import Utils.DBConnection;

import java.sql.*;

public class ContactDAO {

    private static final String INSERT_SQL =
        "INSERT INTO contact_messages " +
        "(full_name,email,phone,topic,subject,message," +
        " attachment_name,attachment_path,ip_address,user_agent,sent_ok) " +
        "VALUES (?,?,?,?,?,?,?,?,?,?,?)";

    public long insert(ContactMessage m) {
        try (Connection cn = DBConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(INSERT_SQL, Statement.RETURN_GENERATED_KEYS)) {

            ps.setString(1,  m.getFullName());
            ps.setString(2,  m.getEmail());
            ps.setString(3,  m.getPhone());
            ps.setString(4,  m.getTopic());
            ps.setString(5,  m.getSubject());
            ps.setString(6,  m.getMessage());
            ps.setString(7,  m.getAttachmentName());
            ps.setString(8,  m.getAttachmentPath());
            ps.setString(9,  m.getIp());
            ps.setString(10, m.getUserAgent());
            ps.setBoolean(11, m.isSentOk());

            ps.executeUpdate();

            try (ResultSet rs = ps.getGeneratedKeys()) {
                return rs.next() ? rs.getLong(1) : 0L;
            }
        } catch (SQLException e) {
            // log để kiểm tra, tránh crash người dùng
            e.printStackTrace();
            return 0L;
        }
    }
}
