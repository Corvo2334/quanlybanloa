package UtilsAdmin;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    private static final String URL  = "jdbc:mysql://localhost:3306/quanlybanloa4?useUnicode=true&characterEncoding=UTF-8&serverTimezone=UTC";
    private static final String USER = "root";      // sửa theo user của bạn
    private static final String PASS = "";          // sửa theo mật khẩu của bạn

    public static Connection getConnection() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver"); // dùng mysql-connector-8.x
        } catch (ClassNotFoundException e) {
            throw new SQLException("Không tìm thấy driver MySQL", e);
        }
        return DriverManager.getConnection(URL, USER, PASS);
    }
}
