<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="DaoAdmin.ProductDAO"%>
<%@page import="ModelAdmin.Product"%>
<%@page import="java.util.List"%>

<%
    request.setCharacterEncoding("UTF-8");

    String productIdStr = request.getParameter("productID");

    // Nếu submit POST => xóa rồi quay về danh sách
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        if (productIdStr != null && !productIdStr.trim().isEmpty()) {
            try {
                int pid = Integer.parseInt(productIdStr.trim());
                ProductDAO dao = new ProductDAO();
                dao.deleteProduct(pid);
            } catch (NumberFormatException e) {
                // có thể log nếu cần
            }
        }
        response.sendRedirect("QuanlyspAdmin.jsp");
        return;
    }

    // Nếu là GET: lấy thông tin sản phẩm (để hiển thị xác nhận)
    Product product = null;
    if (productIdStr != null && !productIdStr.trim().isEmpty()) {
        try {
            int pid = Integer.parseInt(productIdStr.trim());
            ProductDAO dao = new ProductDAO();
            List<Product> all = dao.getAllProducts();
            for (Product p : all) {
                if (p.getProductID() == pid) {
                    product = p;
                    break;
                }
            }
        } catch (NumberFormatException e) {
            // product vẫn = null
        }
    }
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Xóa sản phẩm</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/Css/admin.css"/>
</head>
<body>
<div class="app">
    <main class="main">
        <section class="card">
            <div class="card__body">
                <h2 style="margin-bottom: 1rem;">Xóa sản phẩm</h2>

                <%
                    if (product == null) {
                %>
                    <p>Không tìm thấy sản phẩm hoặc mã sản phẩm không hợp lệ.</p>
                    <button class="btn btn--amber" onclick="window.location.href='QuanlyspAdmin.jsp'">
                        Quay lại danh sách
                    </button>
                <%
                    } else {
                %>
                    <p>Bạn có chắc chắn muốn xóa sản phẩm sau?</p>
                    <ul style="margin-bottom:1rem;">
                        <li><strong>ID:</strong> <%= product.getProductID() %></li>
                        <li><strong>Tên:</strong> <%= product.getProductName() %></li>
                        <li><strong>Giá:</strong> <%= product.getPrice() %></li>
                        <li><strong>Số lượng tồn:</strong> <%= product.getStockQuantity() %></li>
                    </ul>

                    <form action="deleteProduct.jsp" method="post" style="display:flex; gap:0.5rem;">
                        <input type="hidden" name="productID" value="<%= product.getProductID() %>"/>
                        <button type="submit" class="btn btn--red">Xóa</button>
                        <button type="button" class="btn btn--amber"
                                onclick="window.location.href='QuanlyspAdmin.jsp'">
                            Hủy
                        </button>
                    </form>
                <%
                    }
                %>
            </div>
        </section>
    </main>
</div>
</body>
</html>
