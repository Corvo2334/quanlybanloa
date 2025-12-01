<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="DaoAdmin.AdminDAO"%>
<%@page import="ModelAdmin.Admin"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.util.Date"%>
<%@page import="java.util.List"%>

<%
    request.setCharacterEncoding("UTF-8");

    String adminIdStr = request.getParameter("adminID");
    AdminDAO dao = new AdminDAO();
    Admin admin = null;
    String errorMessage = null; // Để lưu thông báo lỗi

    // Bước 1: LẤY THÔNG TIN NHÂN VIÊN CẦN SỬA (Sử dụng List<Admin> theo yêu cầu)
    if (adminIdStr != null && !adminIdStr.trim().isEmpty()) {
        try {
            int aid = Integer.parseInt(adminIdStr.trim());
            
            // GIỮ NGUYÊN LOGIC LẤY TẤT CẢ VÀ LẶP QUA
            List<Admin> all = dao.getAllAdmins(); 
            for (Admin a : all) { 
                if (a.getAdminID() == aid) {
                    admin = a;
                    break;
                }
            }
            // KẾT THÚC LOGIC LẤY DỮ LIỆU
            
        } catch (NumberFormatException e) {
            errorMessage = "ID nhân viên không hợp lệ.";
        } catch (Exception e) {
            errorMessage = "Lỗi khi truy vấn thông tin nhân viên: " + e.getMessage();
        }
    }

    // Bước 2: XỬ LÝ POST KHI SUBMIT FORM
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        try {
            int aid = Integer.parseInt(request.getParameter("adminID"));
            String employeeID = request.getParameter("employeeID");
            String fullName = request.getParameter("fullName");
            String gender = request.getParameter("gender");
            String dateOfBirthStr = request.getParameter("dateOfBirth");
            String address = request.getParameter("address");
            String email = request.getParameter("email");
            String phone = request.getParameter("phone");
            String role = request.getParameter("role");

            Admin aUpdate = new Admin();
            aUpdate.setAdminID(aid);
            aUpdate.setEmployeeID(employeeID);
            aUpdate.setFullName(fullName);
            aUpdate.setGender(gender);
            aUpdate.setAddress(address);
            aUpdate.setEmail(email);
            aUpdate.setPhone(phone);
            aUpdate.setRole(role);

            // Chuyển String -> Date
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            Date dob = sdf.parse(dateOfBirthStr);
            aUpdate.setDateOfBirth(dob);

            // Gọi DAO để update
            dao.updateAdmin(aUpdate); 

            // Chuyển hướng thành công
            response.sendRedirect("qlnvAdmin.jsp"); 
            return;
        } catch (Exception ex) {
            errorMessage = "Lỗi khi cập nhật nhân viên: " + ex.getMessage();
            ex.printStackTrace();
            
            // Nếu POST lỗi, ta phải lấy lại admin ban đầu để form vẫn hiển thị dữ liệu cũ
            try {
                int aid = Integer.parseInt(request.getParameter("adminID"));
                
                // GIỮ NGUYÊN LOGIC LẤY TẤT CẢ VÀ LẶP QUA
                List<Admin> all = dao.getAllAdmins(); 
                for (Admin a : all) { 
                    if (a.getAdminID() == aid) {
                        admin = a;
                        break;
                    }
                }
                // KẾT THÚC LOGIC LẤY DỮ LIỆU
                
            } catch (Exception e) { /* Không làm gì, để admin = null */ }
        }
    }
    
    // THOÁT SỚM: Kiểm tra nếu admin là null (không tìm thấy) thì hiển thị thông báo và thoát
    // *Khối này đã được sửa lỗi cú pháp JSP*
    if (admin == null && !"POST".equalsIgnoreCase(request.getMethod())) {
%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Sửa thông tin Nhân viên</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/Css/admin.css"/>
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
            <h2 style="margin-bottom: 1rem;">Không tìm thấy nhân viên cần sửa.</h2>
            <button class="btn btn--amber" onclick="window.location.href='qlnvAdmin.jsp'">
                Quay lại danh sách
            </button>
        </section>
    </main>
</div>
</body>
</html>
<%
    // KẾT THÚC KHỐI IF VÀ THOÁT KHỎI JSP NẾU ADMIN NULL
    return;
    }
%>

<!-- ========================================================= -->
<!-- Bắt đầu phần hiển thị form chính (Chỉ chạy khi admin != null) -->
<!-- ========================================================= -->

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Sửa thông tin Nhân viên</title>
    <link rel="stylesheet" href="Css/admin.css"/>
    <style>
        .edit-card {
            max-width: 600px;
            padding: 20px;
            margin: 2rem auto;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.3);
            background-color: #1f1f2e;
            color: #fff;
        }
        .edit-card input, .edit-card select {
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
            // Hiển thị thông báo lỗi nếu có (chỉ hiển thị khi admin != null)
            if (errorMessage != null) { 
        %>
            <section class="edit-card" style="max-width: 800px;">
                <div class="error-message">
                    <h3>❌ Lỗi xảy ra:</h3>
                    <p><%= errorMessage %></p>
                </div>
            </section>
        <%
            }
        %>
        
        <section class="edit-card">
            <h2 style="margin-bottom: 1rem;">Sửa thông tin Nhân viên (ID: <%= admin.getAdminID() %>)</h2>

            <form action="editAdmin.jsp" method="post">
                <input type="hidden" name="adminID" value="<%= admin.getAdminID() %>"/>

                <div class="form-grid">
                    <div>
                        <label>Mã Nhân viên</label>
                        <input type="text" name="employeeID" value="<%= admin.getEmployeeID() %>" required>
                    </div>

                    <div>
                        <label>Họ và Tên</label>
                        <input type="text" name="fullName" value="<%= admin.getFullName() %>" required>
                    </div>

                    <div>
                        <label>Giới Tính</label>
                        <select name="gender" required>
                            <option value="Nam" <%= "Nam".equals(admin.getGender()) ? "selected" : "" %>>Nam</option>
                            <option value="Nữ" <%= "Nữ".equals(admin.getGender()) ? "selected" : "" %>>Nữ</option>
                            <option value="Khác" <%= "Khác".equals(admin.getGender()) ? "selected" : "" %>>Khác</option>
                        </select>
                    </div>

                    <div>
                        <label>Ngày Sinh</label>
                        <% 
                            String dobFormatted = "";
                            if (admin.getDateOfBirth() != null) {
                                dobFormatted = new SimpleDateFormat("yyyy-MM-dd").format(admin.getDateOfBirth());
                            }
                        %>
                        <input type="date" name="dateOfBirth" value="<%= dobFormatted %>" required>
                    </div>

                    <div class="full-width">
                        <label>Địa chỉ</label>
                        <input type="text" name="address" value="<%= admin.getAddress() %>">
                    </div>

                    <div>
                        <label>Email</label>
                        <input type="email" name="email" value="<%= admin.getEmail() %>">
                    </div>

                    <div>
                        <label>Số Điện Thoại</label>
                        <input type="text" name="phone" value="<%= admin.getPhone() %>">
                    </div>
                    
                    <div class="full-width">
                        <label>Chức Vụ (Role)</label>
                        <input type="text" name="role" value="<%= admin.getRole() %>" required>
                    </div>
                </div>

                <div style="margin-top:1.25rem; display:flex; gap:0.5rem;">
                    <button type="submit" class="btn btn--amber">Lưu thay đổi</button>
                    <button type="button" class="btn btn--red" onclick="window.location.href='qlnvAdmin.jsp'">Hủy</button>
                </div>
            </form>
        </section>
    </main>
</div>
</body>
</html>