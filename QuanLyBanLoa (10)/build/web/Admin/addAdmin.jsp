<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="DaoAdmin.AdminDAO"%>
<%@page import="ModelAdmin.Admin"%>
<%@page import="java.util.Date"%>
<%@page import="java.text.SimpleDateFormat"%>
<%
    request.setCharacterEncoding("UTF-8");

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        Admin a = new Admin();

        a.setEmployeeID(request.getParameter("employeeID"));
        a.setFullName(request.getParameter("fullName"));
        a.setGender(request.getParameter("gender"));
        a.setAddress(request.getParameter("address"));
        a.setRole(request.getParameter("role"));
        a.setEmail(request.getParameter("email"));
        a.setPhone(request.getParameter("phone"));
        a.setPassWord(request.getParameter("password"));

        // Xử lý ngày sinh
        String dobStr = request.getParameter("dateOfBirth");
        if (dobStr != null && !dobStr.trim().isEmpty()) {
            try {
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                Date dob = sdf.parse(dobStr);
                a.setDateOfBirth(dob);
            } catch (Exception e) {
                // Bỏ qua nếu parse lỗi
            }
        }

        AdminDAO dao = new AdminDAO();
        boolean ok = dao.insertAdmin(a);

        if (!ok) {
            out.println("<script>alert('Email đã tồn tại!'); history.back();</script>");
            return;
        } else {
            out.println("<script>alert('Thêm thành công!'); window.location='qlnvAdmin.jsp';</script>");
            return;
        }
    }
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Thêm tài khoản Admin mới</title>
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
                Thêm tài khoản Admin mới
            </h2>

            <form action="addAdmin.jsp" method="post">
                <div class="form-grid">
                    <div>
                        <label>Mã nhân viên <span style="color:red">*</span></label>
                        <input type="text" name="employeeID" required>
                    </div>
                    <div>
                        <label>Họ và tên <span style="color:red">*</span></label>
                        <input type="text" name="fullName" required>
                    </div>
                    <div>
                        <label>Giới tính</label>
                        <select name="gender">
                            <option value="Nam">Nam</option>
                            <option value="Nữ">Nữ</option>
                            <option value="Khác">Khác</option>
                        </select>
                    </div>
                    <div>
                        <label>Ngày sinh</label>
                        <input type="date" name="dateOfBirth">
                    </div>
                    <div>
                        <label>Email <span style="color:red">*</span></label>
                        <input type="email" name="email" required>
                    </div>
                    <div>
                        <label>Số điện thoại</label>
                        <input type="text" name="phone">
                    </div>
                    <div>
                        <label>Mật khẩu <span style="color:red">*</span></label>
                        <input type="password" name="password" required>
                    </div>
                    <div>
                        <label>Vai trò</label>
                        <input type="text" name="role" value="Admin">
                    </div>
                </div>

                <div class="full-width" style="margin-top:1rem;">
                    <label>Địa chỉ</label>
                    <textarea name="address" rows="2"></textarea>
                </div>

                <div style="margin-top:1.5rem; display:flex; gap:0.5rem; justify-content:center;">
                    <button type="submit" class="btn--amber">Lưu tài khoản</button>
                    <button type="button" class="btn--red" 
                            onclick="window.location.href='qlnvAdmin.jsp'">Hủy</button>
                </div>
            </form>
        </section>
    </main>
</div>
</body>
</html>