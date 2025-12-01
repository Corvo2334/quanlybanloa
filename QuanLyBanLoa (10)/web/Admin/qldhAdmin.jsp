<%-- 
    Document : Admin
    Created on : 12 Nov 2025, 08:29:53
    Author : Admin
--%>
<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="DaoAdmin.OrderDAO"%>
<%@page import="ModelAdmin.Order"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
        <title>Hệ Thống Quản Lý — Danh Sách Đơn Hàng</title>

        <link rel="stylesheet" href="${pageContext.request.contextPath}/Css/admin.css"/>

        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
        
        <style>
            /* Định dạng chung cho phần lọc */
            .filter-section {
                margin-bottom: 20px;
                padding: 20px;
                background-color: slategrey; /* Màu nền xám đá theo yêu cầu */
                border-radius: 8px;
                box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05);
            }
            
            /* Sử dụng Grid để căn chỉnh các ô input và nút */
            .filter-form-grid {
                display: grid;
                /* Chia thành 7 cột (6 ô input + 1 nhóm nút hành động) */
                grid-template-columns: repeat(6, 1fr) auto; 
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

            /* Tùy chỉnh màu sắc nút */
            .btn--green {
                background-color: #4CAF50;
                color: #f8f9fa;
            }
            .btn--gray {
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
    request.setCharacterEncoding("UTF-8");
    OrderDAO dao = new OrderDAO();

    String orderID   = request.getParameter("orderID");
    String userID    = request.getParameter("userID");
    String addressID = request.getParameter("addressID");
    String orderDate = request.getParameter("orderDate"); 
    String totalMin  = request.getParameter("totalMin");
    String totalMax  = request.getParameter("totalMax");
    String status    = request.getParameter("status"); // <--- THÊM DÒNG NÀY

    List<Order> list;

    // Cập nhật điều kiện kiểm tra
    if ((orderID != null && !orderID.isEmpty()) ||
        (userID != null && !userID.isEmpty()) ||
        (addressID != null && !addressID.isEmpty()) ||
        (orderDate != null && !orderDate.isEmpty()) ||
        (totalMin != null && !totalMin.isEmpty()) ||
        (totalMax != null && !totalMax.isEmpty()) ||
        (status != null && !status.isEmpty())) { // <--- THÊM ĐIỀU KIỆN MỚI

        // Cập nhật việc gọi hàm filterOrders để truyền thêm tham số status
        // LƯU Ý: Bạn cần chỉnh sửa hàm filterOrders trong OrderDAO để chấp nhận tham số status
        list = dao.filterOrders(orderID, userID, addressID, orderDate, totalMin, totalMax, status); 

    } else {
        list = dao.getAllOrders();
    }

    request.setAttribute("orderList", list);
%>

        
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
                        <h1 class="page-title">Danh Sách Đơn Hàng</h1>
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
                
                <section class="card filter-section">
    <form method="get" action="qldhAdmin.jsp">
        <div class="filter-form-grid" style="grid-template-columns: repeat(7, 1fr) auto;"> 
            <div class="filter-group">
                <input type="text" name="orderID" placeholder="ID Đơn Hàng" value="${param.orderID}" class="filter-input-style">
            </div>
            <div class="filter-group">
                <input type="text" name="userID" placeholder="ID Người Dùng" value="${param.userID}" class="filter-input-style">
            </div>
            <div class="filter-group">
                <input type="text" name="addressID" placeholder="ID Địa Chỉ" value="${param.addressID}" class="filter-input-style">
            </div>
            
            <div class="filter-group">
                <input type="date" name="orderDate" placeholder="Ngày Mua" value="${param.orderDate}" class="filter-input-style">
            </div>
            
            <div class="filter-group">
                <select name="status" class="filter-input-style">
                    <option value="">-- Trạng Thái --</option>
                    <option value="Đang xử lý" ${param.status == 'Đang xử lý' ? 'selected' : ''}>Đang xử lý</option>
                    <option value="Đang giao hàng" ${param.status == 'Đang giao hàng' ? 'selected' : ''}>Đang giao hàng</option>
                    <option value="Đã giao hàng" ${param.status == 'Đã giao hàng' ? 'selected' : ''}>Đã giao hàng</option>
                    <option value="Đã hủy" ${param.status == 'Đã hủy' ? 'selected' : ''}>Đã hủy</option>
                    </select>
            </div>
            
            <div class="filter-group">
                <input type="number" name="totalMin" placeholder="Giá trị từ" value="${param.totalMin}" class="filter-input-style" min="0" step="1000">
            </div>
            <div class="filter-group">
                <input type="number" name="totalMax" placeholder="Đến" value="${param.totalMax}" class="filter-input-style" min="0" step="1000">
            </div>
            
            <div class="filter-actions">
                <button type="submit" class="btn btn--green">Lọc</button>
                <button type="button" class="btn btn--gray" onclick="window.location.href='qldhAdmin.jsp'">Reset</button>
            </div>
        </div>
    </form>
</section>
                
                <section class ="card1">
                    <td class="actions">
                        <section class ="card1">
                            <td class="actions">
                                </td>
                        </section>
                </section>

                <section class="card">
                    <div class="card__body">
                        <div class="table-wrapper">
                            <table class="table">
                                <thead>
                                    <tr>
                                        <th>ID Đơn Hàng</th>
                                        <th>ID Người Dùng</th>
                                        <th>ID Địa Chỉ</th>
                                        <th>Ngày Mua</th>
                                        <th>Giá Trị Đơn Hàng</th>
                                        <th>Địa Chỉ Nhận Hàng</th>
                                        <th>Trạng Thái</th>
                                        <th>Phương Thức Thanh Toán</th>
                                        <th>Hành Động</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="p" items="${orderList}">
                                        <tr>
                                            <td>${p.orderID}</td>
                                            <td>${p.userID}</td>
                                            <td>${p.addressID}</td>
                                            <td>${p.orderDate}</td>
                                            <td>${p.totalAmount}</td>
                                            <td>${p.deliAddress}</td> 
                                            <td>${p.status}</td>
                                            <td>${p.paymentMethod}</td>
                                            <td>
                                                <button type="button" class="btn btn--blue"
                                                        onclick="if (confirm('Sửa đơn hàng ID ${p.orderID}?'))
                                                window.location.href = 'editOrder.jsp?orderID=${p.orderID}'">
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