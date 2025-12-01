<%-- 
    Document   : Admin
    Created on : 12 Nov 2025, 08:29:53
    Author     : Admin
--%>
<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="DaoAdmin.ProductDAO"%>
<%@page import="ModelAdmin.Product"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
        <title>Hệ Thống Quản Lý — Danh Sách Sản Phẩm</title>

        <link rel="stylesheet" href="${pageContext.request.contextPath}/Css/admin.css"/>

        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
        
        <style>
            /* Định dạng chung cho phần lọc */
            .filter-section {
                margin-bottom: 20px;
                padding: 20px;
                background-color:slategrey; 
                border-radius: 8px;
                box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05);
            }
            
            /* Sử dụng Grid để căn chỉnh các ô input và nút */
            .filter-form-grid {
                display: grid;
                /* Chia thành 6 cột (5 ô input + 1 nhóm nút hành động) */
                grid-template-columns: repeat(5, 1fr) auto; 
                gap: 15px;
                align-items: end; /* Căn nút xuống dưới */
            }
            
            /* Kiểu dáng cơ bản cho input lọc */
            .filter-input-style {
                width: 100%;
                padding: 8px 12px;
                border: 1px solid #ddd;
                border-radius: 4px;
                font-size: 14px;
                box-sizing: border-box; 
                transition: border-color 0.2s;
            }
            
            .filter-input-style:focus {
                border-color: #4CAF50; /* Màu xanh lá khi focus */
                outline: none;
            }
            
            /* Nhóm nút Lọc và Reset */
            .filter-actions {
                display: flex;
                gap: 10px;
            }
            
            /* Tùy chỉnh nút */
            .filter-actions .btn {
                padding: 8px 15px;
                cursor: pointer;
                border: none;
                border-radius: 4px;
                font-weight: 600;
                white-space: nowrap; 
                height: 36px; /* Cân bằng chiều cao với ô input */
            }

            /* Tùy chỉnh màu sắc nút nếu chưa có trong admin.css */
            .filter-actions .btn--green {
                background-color: #4CAF50;
                color: #f8f9fa;
            }
            .filter-actions .btn--gray {
                background-color: #6c757d;
                color: white;
            }

            /* Responsive: Dưới 992px, xếp chồng các ô lọc */
            @media (max-width: 992px) {
                .filter-form-grid {
                    grid-template-columns: repeat(2, 1fr);
                }
                .filter-actions {
                    grid-column: span 2;
                    justify-content: start;
                }
            }
        </style>
    </head>
    <body>
        <%
    ProductDAO dao = new ProductDAO();

    // Lấy giá trị từ form lọc
    String productID = request.getParameter("productID");
    String productName = request.getParameter("productName");
    String categoryID = request.getParameter("categoryID");
    String supplierID = request.getParameter("supplierID");
    String price = request.getParameter("price");

    List<Product> list = dao.filterProducts(productID, productName, categoryID, supplierID, price);
    request.setAttribute("productList", list);
%>

        <div class="app">

            <div class="app">
                <aside class="sidebar">
                    <div class="sidebar__brand">
                        <span class="brand__icon">⚙️</span>
                        <span class="brand__text">Hệ Thống Quản Lý</span>
                    </div>

                    <nav class="sidebar__nav">
                        <h4 class="nav__title">Danh Mục Quản Lý</h4>

                        <a class="nav__item" href="QuanlyspAdmin.jsp"><span class="nav__icon">📦</span><span class="nav__text">Quản lý Sản Phẩm</span></a>
                        <a class="nav__item" href="qldhAdmin.jsp"><span class="nav__icon">🧾</span><span class="nav__text">Quản lý đơn hàng</span></a>
                        <a class="nav__item" href="qlkhAdmin.jsp"><span class="nav__icon">👥</span><span class="nav__text">Quản lý khách hàng</span></a>
                        <a class="nav__item" href="qlnvAdmin.jsp"><span class="nav__icon">🧑‍💼</span><span class="nav__text">Quản lý nhân viên</span></a>
                        <a class="nav__item" href="qlnvAdmin.jsp"><span class="nav__icon">🧑‍💼</span><span class="nav__text">Quản lý nhân viên</span></a>


                    </nav>

                    <div class="sidebar__footer">
                        <div class="sidebar__footer">
    <a class="nav__item" href="${pageContext.request.contextPath}/Login.jsp"><span class="nav__icon">🔐</span><span class="nav__text"> Đăng Xuất</span></a>
</div>
                    </div>
                </aside>

                <main class="main">
                    <header class="topbar">
                        <div class="topbar__left">
                            <button class="hamburger" aria-label="Mở/đóng menu"><span></span><span></span><span></span></button>
                            <h1 class="page-title">Danh Sách Sản Phẩm</h1>
                        </div>

                        <div class="topbar__right">
                            <div class="search">
                                <input type="text" placeholder="Tìm kiếm..." aria-label="Tìm kiếm"/>
                                <button class="btn btn--ghost" aria-label="Tìm">🔍</button>
                            </div>

                        <input class="date-input" type="date" aria-label="Chọn ngày" id="currentDate"/>

                            <div class="user">
                                <div class="user__avatar" title="Người dùng"></div>
                            </div>
                        </div>
                    </header>
                    

                    <section class ="card1">

                        <div class="actions">
                            <section class ="card1">
                                <div class="actions">
                                    <button class="btn btn--amber" onclick="window.location.href = 'addProduct.jsp'">
                                        Thêm mới sản phẩm
                                    </button>
                                </div>
                            </section>

                        </div>
                    </section>
                    
                    <section class="card filter-section">
                        <form method="get" action="QuanlyspAdmin.jsp">
                            <div class="filter-form-grid">
                                <div class="filter-group">
                                    <input type="text" name="productID" placeholder="ID Sản Phẩm" value="${param.productID}" class="filter-input-style">
                                </div>
                                <div class="filter-group">
                                    <input type="text" name="productName" placeholder="Tên Sản Phẩm" value="${param.productName}" class="filter-input-style">
                                </div>
                                <div class="filter-group">
                                    <input type="text" name="categoryID" placeholder="ID Danh Mục" value="${param.categoryID}" class="filter-input-style">
                                </div>
                                <div class="filter-group">
                                    <input type="text" name="supplierID" placeholder="ID Nhà Cung Cấp" value="${param.supplierID}" class="filter-input-style">
                                </div>
                                <div class="filter-group">
                                    <input type="text" name="price" placeholder="Giá" value="${param.price}" class="filter-input-style">
                                </div>
                                <div class="filter-actions">
                                    <button type="submit" class="btn btn--green">Lọc</button>
                                    <button type="button" class="btn btn--gray" onclick="window.location.href='QuanlyspAdmin.jsp'">Reset</button>
                                </div>
                            </div>
                        </form>
                    </section>
                    <section class="card">
                        <div class="card__body">
                            <div class="table-wrapper">
                                <table class="table">
                                    <thead>
                                        <tr>

                                            <th>ID Sản Phẩm</th>
                                            <th>Tên Sản Phẩm</th>
                                            <th>ID Danh Mục</th>
                                            <th>ID Nhà Cung Cấp</th>
                                            <th>Giá</th>
                                            <th>Số Lượng Tồn Kho</th>
                                            <th>Miêu Tả </th>
                                            <th>Giá Cũ </th>
                                            <th>Chi Tiết Nội Dung </th>
                                            <th>Hành Động</th> </tr>
                                    </thead>

                                    <tbody>
                                        <c:forEach var="p" items="${productList}">
                                            <tr>
                                                <td>${p.productID}</td>
                                                <td>${p.productName}</td>
                                                <td>${p.categoryID}</td>
                                                <td>${p.supplierID}</td>
                                                <td>${p.price}</td>
                                                <td>${p.stockQuantity}</td>
                                                <td>${p.description}</td>
                                                <td>${p.oldPrice}</td>
                                                <td>${p.detailContent}</td>
                                                <td>
                                                    <button type="button" class="btn btn--red"
                                                            onclick="if (confirm('Xóa sản phẩm ID ${p.productID}?'))
                                        window.location.href = 'deleteProduct.jsp?productID=${p.productID}'">
                                                        Xóa
                                                    </button>
                                                    <button type="button" class="btn btn--blue"
                                                            onclick="if (confirm('Sửa sản phẩm ID ${p.productID}?'))
                                        window.location.href = 'editProduct.jsp?productID=${p.productID}'">
                                                        Sửa
                                                    </button>
                                                </td>

                                            </tr>
                                        </c:forEach>
                                    </tbody>

                                </table>
                            </div>
                        </div>
                    </section>
                </main>
            </div>
            <script>
    // Tự động đặt giá trị là ngày hôm nay
    document.getElementById('currentDate').valueAsDate = new Date();
</script>
    </body>
</html>