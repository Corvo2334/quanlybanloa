package DaoAdmin;

import ModelAdmin.Product;
import ModelAdmin.Order;
import ModelAdmin.User;
import UtilsAdmin.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.math.BigDecimal;

public class ProductDAO {

    public List<Product> getAllProducts() {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT * FROM products";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Product p = new Product();
                p.setProductID(rs.getInt("ProductID"));
                p.setProductName(rs.getString("ProductName"));
                p.setCategoryID((Integer) rs.getObject("CategoryID"));
                p.setSupplierID((Integer) rs.getObject("SupplierID"));
                p.setPrice(rs.getBigDecimal("Price"));
                p.setStockQuantity(rs.getInt("StockQuantity"));
                p.setDescription(rs.getString("Description"));
                p.setOldPrice((BigDecimal) rs.getObject("OldPrice"));
                p.setDetailContent(rs.getString("DetailContent"));
                list.add(p);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
    

     public int insertProduct(Product p) {
    String sql = "INSERT INTO products (productName, categoryID, supplierID, price, stockQuantity, description, OldPrice, detailContent)"
               + " VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

        ps.setString(1, p.getProductName());
        ps.setInt(2, p.getCategoryID());
        ps.setInt(3, p.getSupplierID());
        ps.setBigDecimal(4, p.getPrice());
        ps.setInt(5, p.getStockQuantity());
        ps.setString(6, p.getDescription());
        ps.setBigDecimal(7, p.getOldPrice());
        ps.setString(8, p.getDetailContent());

        ps.executeUpdate();

        ResultSet rs = ps.getGeneratedKeys();
        if (rs.next()) {
            return rs.getInt(1); // ✅ productID mới
        }

    } catch (Exception e) {
        e.printStackTrace();
    }
    return -1;
}
     
     public void updateImage(int productID, String imageName) {
    String sql = "UPDATE products SET image = ? WHERE productID = ?";

    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setString(1, imageName);
        ps.setInt(2, productID);
        ps.executeUpdate();

    } catch (Exception e) {
        e.printStackTrace();
    }
}

     public void deleteProduct(int productID) {
    String sql = "DELETE FROM products WHERE ProductID = ?";

    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {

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

    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {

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
 public List<Product> filterProducts(String productID, String productName, String categoryID, String supplierID, String price) {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT * FROM products WHERE 1=1";

        if (productID != null && !productID.isEmpty()) sql += " AND ProductID = ?";
        if (productName != null && !productName.isEmpty()) sql += " AND ProductName LIKE ?";
        if (categoryID != null && !categoryID.isEmpty()) sql += " AND CategoryID = ?";
        if (supplierID != null && !supplierID.isEmpty()) sql += " AND SupplierID = ?";
        if (price != null && !price.isEmpty()) sql += " AND Price = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            int index = 1;
            if (productID != null && !productID.isEmpty()) ps.setInt(index++, Integer.parseInt(productID));
            if (productName != null && !productName.isEmpty()) ps.setString(index++, "%" + productName + "%");
            if (categoryID != null && !categoryID.isEmpty()) ps.setInt(index++, Integer.parseInt(categoryID));
            if (supplierID != null && !supplierID.isEmpty()) ps.setInt(index++, Integer.parseInt(supplierID));
            if (price != null && !price.isEmpty()) ps.setBigDecimal(index++, new BigDecimal(price));

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Product p = new Product();
                p.setProductID(rs.getInt("ProductID"));
                p.setProductName(rs.getString("ProductName"));
                p.setCategoryID((Integer) rs.getObject("CategoryID"));
                p.setSupplierID((Integer) rs.getObject("SupplierID"));
                p.setPrice(rs.getBigDecimal("Price"));
                p.setStockQuantity(rs.getInt("StockQuantity"));
                p.setDescription(rs.getString("Description"));
                p.setOldPrice((BigDecimal) rs.getObject("OldPrice"));
                p.setDetailContent(rs.getString("DetailContent"));
                list.add(p);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

}



