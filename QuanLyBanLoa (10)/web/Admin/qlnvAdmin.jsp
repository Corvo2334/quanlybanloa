<%-- 
    Document   : Admin
    Created on : 12 Nov 2025, 08:29:53
    Author     : Admin
--%>
<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="DaoAdmin.AdminDAO"%>
<%@page import="ModelAdmin.Admin"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>   
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
        <title>Hệ Thống Quản Lý — Danh Sách Nhân Viên</title>

        <!-- CSS tách riêng -->
        <link rel="stylesheet" href="${pageContext.request.contextPath}/Css/admin.css"/>

        <!-- Font -->
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    </head>
    <body>
        <%
      AdminDAO dao = new AdminDAO();
      List<Admin> list = dao.getAllAdmins();
      request.setAttribute("listAdmin", list);
  %>
        <div class="app">
            <!-- SIDEBAR -->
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

<!--                    <a class="nav__item" href="qltkAdmin.jsp"><span class="nav__icon">🗂</span><span class="nav__text">Quản lý tài khoản</span></a>-->
                </nav>

                 <div class="sidebar__footer">
                        <div class="sidebar__footer">
    <a class="nav__item" href="${pageContext.request.contextPath}/Login.jsp"><span class="nav__icon">🔐</span><span class="nav__text"> Đăng Xuất</span></a>
</div>
                    </div>
            </aside>

            <!-- MAIN -->
            <main class="main">
                <header class="topbar">
                    <div class="topbar__left">
                        <button class="hamburger" aria-label="Mở/đóng menu"><span></span><span></span><span></span></button>
                        <h1 class="page-title">Danh Sách Nhân Viên</h1>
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

                    <td class="actions">
                        <section class ="card1">
                                <td class="actions">
                                    <!-- MỞ TRANG FORM THÊM MỚI -->
                                    <button class="btn btn--amber" onclick="window.location.href = 'addAdmin.jsp'">
                                        Thêm mới nhân viên
                                    </button>


                                </td>



                            </section>
                    </td>
                </section>

                <section class="card">
                    <div class="card__body">
                        <div class="table-wrapper">
                            <table class="table">
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Mã Nhân Viên</th>
                                        <th>Họ Và Tên</th>
                                        <th>Giới Tính</th>
                                        <th>Ngày Sinh</th>
                                        <th>Địa Chỉ</th>
                                        <th>Email</th>
                                        <th>Số Điện Thoại</th>
                                        <th>Chức Vụ</th>

                                    </tr>
                                </thead>
                                <tbody>
                                <c:forEach var="p" items="${listAdmin}">  <!-- Đổi thành listAdmin -->
                                    <tr>
                                        <!-- SỬA TẤT CẢ THÀNH CHỮ THƯỜNG ĐẦU -->
                                        <td>${p.adminID}</td>
                                        <td>${p.employeeID}</td>
                                        <td>${p.fullName}</td>
                                        <td>${p.gender}</td>
                                        <td>
                                            <fmt:formatDate value="${p.dateOfBirth}" pattern="dd/MM/yyyy"/>
                                        </td>
                                        <td>${p.address}</td>
                                        <td>${p.email}</td>
                                        <td>${p.phone}</td>
                                        <td>${p.role}</td>
                                        <td>
                                                    <button type="button" class="btn btn--red"
                                                            onclick="if (confirm('Xóa nhân viên ID ${p.adminID}?'))
                            window.location.href = 'deleteAdmin.jsp?adminID=${p.adminID}'">
                                                        Xóa
                                                    </button>
                                                    <button type="button" class="btn btn--blue"
                                                            onclick="if (confirm('Sửa nhân viên ID ${p.adminID}?'))
                            window.location.href = 'editAdmin.jsp?adminID=${p.adminID}'">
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
