<%-- 
    Document : Admin
    Created on : 12 Nov 2025, 08:29:53
    Author : Admin
--%>
<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="DaoAdmin.UserDAO"%>
<%@page import="ModelAdmin.User"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
        <title>Hệ Thống Quản Lý — Danh Sách Khách Hàng</title>

        <link rel="stylesheet" href="${pageContext.request.contextPath}/Css/admin.css"/>

        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
        
        <style>
            /* Định dạng chung cho phần lọc */
            .filter-section {
                margin-bottom: 20px;
                padding: 20px;
                background-color: slategrey; 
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
            UserDAO dao = new UserDAO();
            
            // Lấy giá trị từ form lọc
            String userID = request.getParameter("userID");
            String fullName = request.getParameter("fullName");
            String email = request.getParameter("email");
            String phone = request.getParameter("phone");
            String createdAt = request.getParameter("createdAt"); 
            
            List<User> list;
            
            // Kiểm tra nếu có bất kỳ tham số lọc nào được gửi lên
            if ((userID != null && !userID.isEmpty()) ||
                (fullName != null && !fullName.isEmpty()) ||
                (email != null && !email.isEmpty()) ||
                (phone != null && !phone.isEmpty()) ||
                (createdAt != null && !createdAt.isEmpty())) {
                
                // GỌI HÀM LỌC
                // LƯU Ý: Bạn cần đảm bảo UserDAO có hàm filterUsers với các tham số này
                list = dao.filterUsers(userID, fullName, email, phone, createdAt);
            } else {
                // Lần load đầu tiên hoặc khi ấn Reset: hiển thị tất cả
                list = dao.getAllUsers();
            }
            
            request.setAttribute("userList", list);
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
                        <h1 class="page-title">Danh Sách Khách Hàng</h1>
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
                    <form method="get" action="qlkhAdmin.jsp">
                        <div class="filter-form-grid">
                            <div class="filter-group">
                                <input type="text" name="userID" placeholder="ID Người Dùng" value="${param.userID}" class="filter-input-style">
                            </div>
                            <div class="filter-group">
                                <input type="text" name="fullName" placeholder="Họ Và Tên" value="${param.fullName}" class="filter-input-style">
                            </div>
                            <div class="filter-group">
                                <input type="text" name="email" placeholder="Email" value="${param.email}" class="filter-input-style">
                            </div>
                            <div class="filter-group">
                                <input type="text" name="phone" placeholder="Số Điện Thoại" value="${param.phone}" class="filter-input-style">
                            </div>
                            <div class="filter-group">
                                <input type="date" name="createdAt" placeholder="Ngày Tạo Tài Khoản" value="${param.createdAt}" class="filter-input-style">
                            </div>
                            <div class="filter-actions">
                                <button type="submit" class="btn btn--green">Lọc</button>
                                <button type="button" class="btn btn--gray" onclick="window.location.href='qlkhAdmin.jsp'">Reset</button>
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
                                        <th>ID Người Dùng</th>
                                        <th>Họ Và Tên</th>
                                        <th>Email</th>
                                        <th>Số Điện Thoại</th>
                                        <th>Ngày Tạo Tài Khoản</th>
                                        <th>Lần Đăng Nhập Cuối</th>
                                        
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="p" items="${userList}">
                                        <tr>
                                            <td>${p.userID}</td>
                                            <td>${p.fullName}</td>
                                            <td>${p.email}</td>
                                            <td>${p.phone}</td>
                                            <td>${p.createdAt}</td>
                                            <td>${p.lastLogin}</td>
                                            <td>
                                                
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