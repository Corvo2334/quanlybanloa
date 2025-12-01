<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="DaoAdmin.ProductDAO"%>
<%@page import="ModelAdmin.Product"%>
<%@page import="java.math.BigDecimal"%>
<%@page import="DaoAdmin.CategoryDAO"%>
<%@page import="ModelAdmin.Category"%>
<%@page import="DaoAdmin.SupplierDAO"%>
<%@page import="ModelAdmin.Supplier"%>
<%@page import="java.util.List"%>
<%
    SupplierDAO sdao = new SupplierDAO();
    List<Supplier> suppliers = sdao.getAllSuppliers();
   
    CategoryDAO cdao = new CategoryDAO();
    List<Category> categories = cdao.getAllCategories();

    request.setCharacterEncoding("UTF-8");

//    if ("POST".equalsIgnoreCase(request.getMethod())) {
//        String name = request.getParameter("productName");
//        String categoryIdStr = request.getParameter("categoryID");
//        String supplierIdStr = request.getParameter("supplierID");
//        String priceStr = request.getParameter("price");
//        String stockStr = request.getParameter("stockQuantity");
//        String desc = request.getParameter("description");
//        String oldPriceStr = request.getParameter("oldPrice");
//        String detail = request.getParameter("detailContent");
//
//        Product p = new Product();
//        p.setProductName(name);
//        if (categoryIdStr != null && !categoryIdStr.trim().isEmpty()) {
//            p.setCategoryID(Integer.parseInt(categoryIdStr.trim()));
//        }
//        if (supplierIdStr != null && !supplierIdStr.trim().isEmpty()) {
//            p.setSupplierID(Integer.parseInt(supplierIdStr.trim()));
//        }
//        if (priceStr != null && !priceStr.trim().isEmpty()) {
//            p.setPrice(new BigDecimal(priceStr.trim()));
//        }
//        if (stockStr != null && !stockStr.trim().isEmpty()) {
//            p.setStockQuantity(Integer.parseInt(stockStr.trim()));
//        } else {
//            p.setStockQuantity(0);
//        }
//        p.setDescription(desc);
//        if (oldPriceStr != null && !oldPriceStr.trim().isEmpty()) {
//            p.setOldPrice(new BigDecimal(oldPriceStr.trim()));
//        }
//        p.setDetailContent(detail);
//
//        ProductDAO dao = new ProductDAO();
//        dao.insertProduct(p);
//
//        response.sendRedirect("QuanlyspAdmin.jsp");
//        return;
//    }
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Thêm sản phẩm mới</title>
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
    </style>
</head>
<body>
<div class="app">
    <main class="main">
        <section class="edit-card">
            <h2 style="margin-bottom: 1rem; text-align:center; color:#00d4ff;">
                Thêm sản phẩm mới
            </h2>

<form action="${pageContext.request.contextPath}/Admin/AddProductServlet" 
      method="post" 
      enctype="multipart/form-data">
                <div class="form-grid">
                    <div>
                        <label>Tên sản phẩm <span style="color:red">*</span></label>
                        <input type="text" name="productName" required>
                    </div>
                    <div>
                        <label>Danh mục <span style="color:red">*</span></label>
                        <select name="categoryID" required>
                            <option value="">-- Chọn danh mục --</option>
                            <% for (Category c : categories) { %>
                                <option value="<%= c.getCategoryID() %>"><%= c.getCategoryName() %></option>
                            <% } %>
                        </select>
                    </div>
                    <div>
                        <label>Nhà cung cấp <span style="color:red">*</span></label>
                        <select name="supplierID" required>
                            <option value="">-- Chọn nhà cung cấp --</option>
                            <% for (Supplier s : suppliers) { %>
                                <option value="<%= s.getSupplierID() %>">
                                    <%= s.getSupplierName() %> (<%= s.getCountry() %>)
                                </option>
                            <% } %>
                        </select>
                    </div>
                    <div>
                        <label>Giá <span style="color:red">*</span></label>
                        <input type="text" name="price" placeholder="Ví dụ: 1299000" required>
                    </div>
                    <div>
                        <label>Số lượng tồn kho</label>
                        <input type="number" name="stockQuantity" value="0" min="0">
                    </div>
                    <div>
                        <label>Giá cũ (khuyến mãi)</label>
                        <input type="text" name="oldPrice" placeholder="Để trống nếu không giảm giá">
                    </div>
                        <div>
                            <label>Ảnh sản phẩm <span style="color:red">*</span></label>
                            <input type="file" name="productImage" accept="image/*" required>
                        </div>

                </div>
                        

                <div class="full-width" style="margin-top:1rem;">
                    <label>Miêu tả ngắn</label>
                    <textarea name="description" rows="3" placeholder="Mô tả ngắn gọn về sản phẩm..."></textarea>
                </div>

                <div class="full-width" style="margin-top:1rem;">
                    <label>Chi tiết nội dung (HTML)</label>
                    <textarea name="detailContent" rows="10" placeholder="Nhập nội dung chi tiết, có thể dùng thẻ HTML..."></textarea>
                </div>

                <div style="margin-top:1.5rem; display:flex; gap:0.5rem; justify-content:center;">
                    <button type="submit" class="btn--amber">Thêm sản phẩm</button>
                    <button type="button" class="btn--red" 
                            onclick="window.location.href='QuanlyspAdmin.jsp'">Hủy</button>
                </div>
            </form>
        </section>
    </main>
</div>
</body>
</html>