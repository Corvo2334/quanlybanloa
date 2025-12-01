<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="DaoAdmin.ProductDAO"%>
<%@page import="ModelAdmin.Product"%>
<%@page import="java.util.List"%>
<%@page import="java.math.BigDecimal"%>
<%@page import="DaoAdmin.SupplierDAO"%>
<%@page import="ModelAdmin.Supplier"%>
<%@page import="DaoAdmin.CategoryDAO"%>
<%@page import="ModelAdmin.Category"%>
<%
    SupplierDAO sdao = new SupplierDAO();
    List<Supplier> suppliers = sdao.getAllSuppliers();
    CategoryDAO cdao = new CategoryDAO();
    List<Category> categories = cdao.getAllCategories();

    request.setCharacterEncoding("UTF-8");
    String productIdStr = request.getParameter("productID");
    ProductDAO dao = new ProductDAO();
    Product product = null;
    String errorMessage = null;

    // Lấy sản phẩm cần sửa
    if (productIdStr != null && !productIdStr.trim().isEmpty()) {
        try {
            int pid = Integer.parseInt(productIdStr.trim());
            List<Product> all = dao.getAllProducts();
            for (Product p : all) {
                if (p.getProductID() == pid) {
                    product = p;
                    break;
                }
            }
        } catch (NumberFormatException e) {
            errorMessage = "ID sản phẩm không hợp lệ.";
        }
    }

    // Xử lý POST
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        try {
            int pid = Integer.parseInt(request.getParameter("productID"));
            String name = request.getParameter("productName");
            String categoryIdStr = request.getParameter("categoryID");
            String supplierIdStr = request.getParameter("supplierID");
            String priceStr = request.getParameter("price");
            String stockStr = request.getParameter("stockQuantity");
            String desc = request.getParameter("description");
            String oldPriceStr = request.getParameter("oldPrice");
            String detail = request.getParameter("detailContent");

            Product pUpdate = new Product();
            pUpdate.setProductID(pid);
            pUpdate.setProductName(name);
            if (categoryIdStr != null && !categoryIdStr.trim().isEmpty()) {
                pUpdate.setCategoryID(Integer.parseInt(categoryIdStr.trim()));
            }
            if (supplierIdStr != null && !supplierIdStr.trim().isEmpty()) {
                pUpdate.setSupplierID(Integer.parseInt(supplierIdStr.trim()));
            }
            if (priceStr != null && !priceStr.trim().isEmpty()) {
                pUpdate.setPrice(new BigDecimal(priceStr.trim()));
            }
            if (stockStr != null && !stockStr.trim().isEmpty()) {
                pUpdate.setStockQuantity(Integer.parseInt(stockStr.trim()));
            } else {
                pUpdate.setStockQuantity(0);
            }
            pUpdate.setDescription(desc);
            if (oldPriceStr != null && !oldPriceStr.trim().isEmpty()) {
                pUpdate.setOldPrice(new BigDecimal(oldPriceStr.trim()));
            }
            pUpdate.setDetailContent(detail);

            dao.updateProduct(pUpdate);
            response.sendRedirect("QuanlyspAdmin.jsp");
            return;
        } catch (Exception ex) {
            errorMessage = "Lỗi khi cập nhật sản phẩm: " + ex.getMessage();
            ex.printStackTrace();
            // Giữ lại dữ liệu cũ nếu lỗi
            try {
                int pid = Integer.parseInt(request.getParameter("productID"));
                List<Product> all = dao.getAllProducts();
                for (Product p : all) {
                    if (p.getProductID() == pid) {
                        product = p;
                        break;
                    }
                }
            } catch (Exception e) {}
        }
    }

    // Nếu không tìm thấy sản phẩm
    if (product == null && !"POST".equalsIgnoreCase(request.getMethod())) {
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Sửa sản phẩm</title>
    <link rel="stylesheet" href="Css/admin.css"/>
    <style>
        .edit-card {
            max-width: 500px;
            padding: 20px;
            margin: 2rem auto;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.3);
            background-color: #1f1f2e;
            color: #fff;
        }
        .edit-card button {
            padding: 8px 16px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
        }
        .edit-card .btn--amber { background-color: #d18d00; color: #fff; }
    </style>
</head>
<body>
<div class="app">
    <main class="main">
        <section class="edit-card">
            <h2 style="margin-bottom: 1rem;">Không tìm thấy sản phẩm cần sửa.</h2>
            <button class="btn btn--amber" onclick="window.location.href='QuanlyspAdmin.jsp'">
                Quay lại danh sách
            </button>
        </section>
    </main>
</div>
</body>
</html>
<%
        return;
    }
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Sửa sản phẩm #<%= product.getProductID() %></title>
    <link rel="stylesheet" href="Css/admin.css"/>
    <style>
        .edit-card {
            max-width: 700px;
            padding: 20px;
            margin: 2rem auto;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.3);
            background-color: #1f1f2e;
            color: #fff;
        }
        .edit-card input, .edit-card select, .edit-card textarea {
            width: 100%;
            padding: 8px;
            border-radius: 6px;
            border: 1px solid #ccc;
            box-sizing: border-box;
            background-color: #333;
            color: #fff;
        }
        .edit-card label {
            display: block;
            margin-bottom: 0.25rem;
            font-weight: 500;
        }
        .edit-card button {
            padding: 8px 16px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
        }
        .edit-card .btn--amber { background-color: #d18d00; color: #fff; }
        .edit-card .btn--red { background-color: #e74c3c; color: #fff; }
        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1rem;
        }
        .full-width {
            grid-column: 1 / -1;
        }
        .error-message {
            color: #e74c3c;
            background-color: #3c1e20;
            padding: 10px;
            border-radius: 6px;
            margin-bottom: 1rem;
        }
    </style>
</head>
<body>
<div class="app">
    <main class="main">
        <%
            if (errorMessage != null) {
        %>
            <section class="edit-card" style="max-width: 800px;">
                <div class="error-message">
                    <h3>Lỗi xảy ra:</h3>
                    <p><%= errorMessage %></p>
                </div>
            </section>
        <%
            }
        %>

        <section class="edit-card">
            <h2 style="margin-bottom: 1rem;">Sửa sản phẩm (ID: <%= product.getProductID() %>)</h2>
            <form action="editProduct.jsp" method="post">
                <input type="hidden" name="productID" value="<%= product.getProductID() %>"/>

                <div class="form-grid">
                    <div>
                        <label>Tên sản phẩm</label>
                        <input type="text" name="productName" value="<%= product.getProductName() %>" required>
                    </div>
                    <div>
                        <label>Danh mục</label>
                        <select name="categoryID" required>
                            <option value="">-- Chọn danh mục --</option>
                            <% for (Category c : categories) { %>
                                <option value="<%= c.getCategoryID() %>"
                                    <%= (c.getCategoryID() == product.getCategoryID() ? "selected" : "") %>>
                                    <%= c.getCategoryName() %>
                                </option>
                            <% } %>
                        </select>
                    </div>
                    <div>
                        <label>Nhà cung cấp</label>
                        <select name="supplierID">
                            <option value="">-- Chọn nhà cung cấp --</option>
                            <% for (Supplier s : suppliers) { %>
                                <option value="<%= s.getSupplierID() %>"
                                    <%= (s.getSupplierID() == product.getSupplierID() ? "selected" : "") %>>
                                    <%= s.getSupplierName() %> (<%= s.getCountry() %>)
                                </option>
                            <% } %>
                        </select>
                    </div>
                    <div>
                        <label>Giá</label>
                        <input type="text" name="price" value="<%= product.getPrice() %>" required>
                    </div>
                    <div>
                        <label>Số lượng tồn kho</label>
                        <input type="number" name="stockQuantity" value="<%= product.getStockQuantity() %>">
                    </div>
                    <div>
                        <label>Giá cũ</label>
                        <input type="text" name="нице" value="<%= product.getOldPrice() != null ? product.getOldPrice() : "" %>">
                    </div>
                </div>

                <div class="full-width" style="margin-top:1rem;">
                    <label>Miêu tả ngắn</label>
                    <textarea name="description" rows="3"><%= product.getDescription() != null ? product.getDescription() : "" %></textarea>
                </div>

                <div class="full-width" style="margin-top:1rem;">
                    <label>Chi tiết nội dung (HTML)</label>
                    <textarea name="detailContent" rows="8"><%= product.getDetailContent() != null ? product.getDetailContent() : "" %></textarea>
                </div>

                <div style="margin-top:1.25rem; display:flex; gap:0.5rem;">
                    <button type="submit" class="btn btn--amber">Lưu thay đổi</button>
                    <button type="button" class="btn btn--red" onclick="window.location.href='QuanlyspAdmin.jsp'">Hủy</button>
                </div>
            </form>
        </section>
    </main>
</div>
</body>
</html>