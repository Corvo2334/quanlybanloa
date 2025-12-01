package DaoAdmin;

import ModelAdmin.Product;
import ModelAdmin.Order;
import UtilsAdmin.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class OrderDAO {

    
    public List<Order> getAllOrders() {
        List<Order> list = new ArrayList<>();
        String sql = "SELECT * FROM orders";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

           while (rs.next()) {
                Order p = new Order();
                p.setOrderID(rs.getInt("OrderID"));
                p.setUserID(rs.getInt("UserID"));
                p.setAddressID(rs.getInt("AddressID") );
                p.setOrderDate(rs.getDate("OrderDate") );
                p.setTotalAmount(rs.getDouble("TotalAmount"));
                p.setDeliAddress(rs.getString("Deli_Address"));
                p.setStatus(rs.getString("Status"));
                p.setPaymentMethod(rs.getString("PaymentMethod") );
                list.add(p);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
    
     public void updateOrder(Order o) throws SQLException {
    String sql = "UPDATE Orders SET UserID=?, AddressID=?, OrderDate=?, TotalAmount=?, Deli_Address=?, Status=?, PaymentMethod=? WHERE OrderID=?";
    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {
        ps.setInt(1, o.getUserID());
        ps.setInt(2, o.getAddressID());
        ps.setDate(3, new java.sql.Date(o.getOrderDate().getTime()));
        ps.setDouble(4, o.getTotalAmount());
        ps.setString(5, o.getDeliAddress());
        ps.setString(6, o.getStatus());
        ps.setString(7, o.getPaymentMethod());
        ps.setInt(8, o.getOrderID());
        ps.executeUpdate();
    }
}

 public List<Order> filterOrders(String orderID, String userID, String addressID,
                                    String orderDate, String totalMin, String totalMax,String status) {
        List<Order> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder("SELECT * FROM orders WHERE 1=1");
        
        // Dùng List để lưu trữ các tham số và thứ tự của chúng
        List<Object> params = new ArrayList<>();

        if (orderID != null && !orderID.isEmpty()) {
            sql.append(" AND OrderID = ?");
            try { params.add(Integer.parseInt(orderID)); } catch (NumberFormatException e) { /* Bỏ qua tham số nếu lỗi */ }
        }
        if (userID != null && !userID.isEmpty()) {
            sql.append(" AND UserID = ?");
            try { params.add(Integer.parseInt(userID)); } catch (NumberFormatException e) { /* Bỏ qua tham số nếu lỗi */ }
        }
        if (addressID != null && !addressID.isEmpty()) {
            sql.append(" AND AddressID = ?");
            try { params.add(Integer.parseInt(addressID)); } catch (NumberFormatException e) { /* Bỏ qua tham số nếu lỗi */ }
        }
        if (orderDate != null && !orderDate.isEmpty()) {
            sql.append(" AND OrderDate = ?");
            try { params.add(java.sql.Date.valueOf(orderDate)); } catch (IllegalArgumentException e) { /* Bỏ qua tham số nếu lỗi */ }
        }
        if (totalMin != null && !totalMin.isEmpty()) {
            sql.append(" AND TotalAmount >= ?");
            try { params.add(Double.parseDouble(totalMin)); } catch (NumberFormatException e) { /* Bỏ qua tham số nếu lỗi */ }
        }
        if (totalMax != null && !totalMax.isEmpty()) {
            sql.append(" AND TotalAmount <= ?");
            try { params.add(Double.parseDouble(totalMax)); } catch (NumberFormatException e) { /* Bỏ qua tham số nếu lỗi */ }
        }
        if (status != null && !status.isEmpty()) {
        sql.append(" AND Status = ?");
        params.add(status);
    }

        try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql.toString())) {

        // Gán các tham số đã thu thập được
        for (int i = 0; i < params.size(); i++) {
            Object param = params.get(i);
            if (param instanceof Integer) {
                ps.setInt(i + 1, (Integer) param);
            } else if (param instanceof Double) {
                ps.setDouble(i + 1, (Double) param);
            } else if (param instanceof Date) {
                ps.setDate(i + 1, (Date) param);
            } else if (param instanceof String) { // <--- Xử lý tham số chuỗi (Status)
                ps.setString(i + 1, (String) param);
            }
        }
            
            // System.out.println("Executing SQL: " + sql.toString()); // Uncomment để gỡ lỗi SQL
            // System.out.println("Parameters: " + params); // Uncomment để gỡ lỗi tham số

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Order o = new Order();
                // *************** SỬA TÊN CỘT ĐÃ ĐỒNG NHẤT ***************
                o.setOrderID(rs.getInt("OrderID")); 
                o.setUserID(rs.getInt("UserID"));   
                o.setAddressID(rs.getInt("AddressID"));
                o.setOrderDate(rs.getDate("OrderDate"));
                o.setTotalAmount(rs.getDouble("TotalAmount"));
                o.setDeliAddress(rs.getString("Deli_Address")); 
                o.setStatus(rs.getString("Status"));
                o.setPaymentMethod(rs.getString("PaymentMethod"));
                // *********************************************************
                list.add(o);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

}



