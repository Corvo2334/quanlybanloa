package Dao;

import java.sql.*;
import Model.Order;
import Utils.DBConnection;
import java.util.ArrayList;
import java.util.List;

public class OrderDAO {

    public int insertOrder(Order order, Connection conn) throws Exception {
        String sql = "INSERT INTO Orders (UserID, AddressID, OrderDate, TotalAmount, Deli_Address, Status, PaymentMethod) "
                   + "VALUES (?, ?, NOW(), ?, ?, ?, ?)";
        try (PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, order.getUserID());
            ps.setInt(2, order.getAddressID());
            ps.setDouble(3, order.getTotalAmount());
            ps.setString(4, order.getDeliAddress());
            ps.setString(5, order.getStatus());
            ps.setString(6, order.getPaymentMethod());
            ps.executeUpdate();
            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) {
                return rs.getInt(1);
            }
        }
        return 0;
    }

    public int insertOrder(Order order) throws Exception {
        return insertOrder(order, DBConnection.getConnection());
    }
    
    public List<Order> getOrdersByUserId(int userId) throws Exception {
        List<Order> orderList = new ArrayList<>();
        String sql = "SELECT OrderID, UserID, OrderDate, TotalAmount, Status, PaymentMethod, Deli_Address "
                   + "FROM Orders WHERE UserID = ? ORDER BY OrderDate DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Order order = new Order();
                    order.setOrderID(rs.getInt("OrderID"));
                    order.setUserID(rs.getInt("UserID"));
                    // Sử dụng getTimestamp() cho cột Date/DateTime/Timestamp
                    order.setOrderDate(rs.getTimestamp("OrderDate")); 
                    order.setTotalAmount(rs.getDouble("TotalAmount"));
                    order.setStatus(rs.getString("Status"));
                    order.setPaymentMethod(rs.getString("PaymentMethod"));
                    order.setDeliAddress(rs.getString("Deli_Address"));
                    
                    orderList.add(order);
                }
            }
        }
        return orderList;
    }
}