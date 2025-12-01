package Dao;

import java.sql.*;
import java.util.List;
import Model.OrderDetail;
import Utils.DBConnection; // Đổi lại thành class kết nối DB của bạn nếu khác
import java.util.ArrayList;

public class OrderDetailDAO {

    // Giữ lại hàm insert của bạn
    public void insertOrderDetails(List<OrderDetail> list) throws Exception {
        insertOrderDetails(list, DBConnection.getConnection()); 
    }

    public void insertOrderDetails(List<OrderDetail> list, Connection conn) throws Exception {
        String sql = "INSERT INTO orderdetails (OrderID, ProductID, Quantity, UnitPrice) VALUES (?, ?, ?, ?)";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            for (OrderDetail item : list) {
                ps.setInt(1, item.getOrderID());
                ps.setInt(2, item.getProductID());
                ps.setInt(3, item.getQuantity());
                ps.setDouble(4, item.getUnitPrice());
                ps.addBatch();
            }
            int[] results = ps.executeBatch();
            System.out.println("Inserted " + results.length + " order details");
        }
    }

    // PHƯƠNG THỨC FIX LỖI 500
    public List<OrderDetail> getOrderDetailsByOrderId(int orderId) throws Exception {
        List<OrderDetail> details = new ArrayList<>();
        
        // SỬ DỤNG TÊN BẢNG CHỮ THƯỜNG VÀ TÊN CỘT CHÍNH XÁC
        String sql = "SELECT od.OrderDetailID, od.ProductID, od.Quantity, od.UnitPrice, p.ProductName "
                   + "FROM orderdetails od " // Đã sửa tên bảng (nếu cần)
                   + "JOIN products p ON od.ProductID = p.ProductID " // Đã sửa tên bảng (nếu cần)
                   + "WHERE od.OrderID = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, orderId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    OrderDetail detail = new OrderDetail();
                    detail.setOrderDetailID(rs.getInt("OrderDetailID"));
                    detail.setProductID(rs.getInt("ProductID"));
                    // Lấy tên sản phẩm từ cột 'ProductName'
                    detail.setProductName(rs.getString("ProductName")); 
                    detail.setQuantity(rs.getInt("Quantity"));
                    detail.setUnitPrice(rs.getDouble("UnitPrice"));
                    detail.setOrderID(orderId);
                    
                    details.add(detail);
                }
            }
        }
        return details;
    }
    public static int getFirstProductID(int orderID) {
    String sql = "SELECT TOP 1 ProductID FROM OrderDetails WHERE OrderID=?";

    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setInt(1, orderID);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            return rs.getInt("ProductID");
        }

    } catch (Exception e) {
        e.printStackTrace();
    }
    return 0;
}
 public List<OrderDetail> getOrderDetailsByOrderID(int orderID) {

        List<OrderDetail> list = new ArrayList<>();

        String sql = """
            SELECT od.OrderDetailID,
                   od.OrderID,
                   od.ProductID,
                   p.ProductName,
                   od.Quantity,
                   od.UnitPrice
            FROM OrderDetail od
            JOIN Product p ON od.ProductID = p.ProductID
            WHERE od.OrderID = ?
        """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, orderID);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                OrderDetail od = new OrderDetail();
                od.setOrderDetailID(rs.getInt("OrderDetailID"));
                od.setOrderID(rs.getInt("OrderID"));
                od.setProductID(rs.getInt("ProductID"));
                od.setProductName(rs.getString("ProductName"));
                od.setQuantity(rs.getInt("Quantity"));
                od.setUnitPrice(rs.getDouble("UnitPrice"));

                list.add(od);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
}