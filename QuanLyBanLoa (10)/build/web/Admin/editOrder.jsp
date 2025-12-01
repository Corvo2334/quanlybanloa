<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="DaoAdmin.OrderDAO"%>
<%@page import="ModelAdmin.Order"%>
<%@page import="java.util.List"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.util.Date"%>
<%
    request.setCharacterEncoding("UTF-8");
    String orderIdStr = request.getParameter("orderID");
    OrderDAO dao = new OrderDAO();
    Order order = null;
    String errorMessage = null;

    // Lấy đơn hàng cần sửa (giữ nguyên logic lặp qua List như bạn yêu cầu)
    if (orderIdStr != null && !orderIdStr.trim().isEmpty()) {
        try {
            int oid = Integer.parseInt(orderIdStr.trim());
            List<Order> all = dao.getAllOrders();
            for (Order o : all) {
                if (o.getOrderID() == oid) {
                    order = o;
                    break;
                }
            }
        } catch (NumberFormatException e) {
            errorMessage = "ID đơn hàng không hợp lệ.";
        } catch (Exception e) {
            errorMessage = "Lỗi khi truy vấn đơn hàng: " + e.getMessage();
        }
    }

    // Xử lý POST khi submit form
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        try {
            int oid = Integer.parseInt(request.getParameter("orderID"));
            int userID = Integer.parseInt(request.getParameter("userID"));
            int addressID = Integer.parseInt(request.getParameter("addressID"));
            String orderDateStr = request.getParameter("orderDate");
            String totalAmountStr = request.getParameter("totalAmount");
            String deliAddress = request.getParameter("deliAddress");
            String status = request.getParameter("status");
            String paymentMethod = request.getParameter("paymentMethod");

            Order oUpdate = new Order();
            oUpdate.setOrderID(oid);
            oUpdate.setUserID(userID);
            oUpdate.setAddressID(addressID);
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            Date od = sdf.parse(orderDateStr);
            oUpdate.setOrderDate(od);
            oUpdate.setTotalAmount(Double.parseDouble(totalAmountStr));
            oUpdate.setDeliAddress(deliAddress);
            oUpdate.setStatus(status);
            oUpdate.setPaymentMethod(paymentMethod);

            dao.updateOrder(oUpdate);
            response.sendRedirect("qldhAdmin.jsp");
            return;
        } catch (Exception ex) {
            errorMessage = "Lỗi khi cập nhật đơn hàng: " + ex.getMessage();
            ex.printStackTrace();

            // Nếu lỗi POST → vẫn giữ lại dữ liệu cũ để hiển thị form
            try {
                int oid = Integer.parseInt(request.getParameter("orderID"));
                List<Order> all = dao.getAllOrders();
                for (Order o : all) {
                    if (o.getOrderID() == oid) {
                        order = o;
                        break;
                    }
                }
            } catch (Exception e) {}
        }
    }

    // Nếu không tìm thấy đơn hàng → hiển thị thông báo (giống editAdmin)
    if (order == null && !"POST".equalsIgnoreCase(request.getMethod())) {
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Sửa đơn hàng</title>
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
            <h2 style="margin-bottom: 1rem;">Không tìm thấy đơn hàng cần sửa.</h2>
            <button class="btn btn--amber" onclick="window.location.href='qldhAdmin.jsp'">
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
    <title>Sửa đơn hàng #<%= order.getOrderID() %></title>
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
            <h2 style="margin-bottom: 1rem;">Sửa đơn hàng (ID: <%= order.getOrderID() %>)</h2>
            <form action="editOrder.jsp" method="post">
                <input type="hidden" name="orderID" value="<%= order.getOrderID() %>"/>

                <div class="form-grid">
                    <div>
                        <label>ID Người dùng</label>
                        <input type="number" name="userID" value="<%= order.getUserID() %>" required>
                    </div>
                    <div>
                        <label>ID Địa chỉ</label>
                        <input type="number" name="addressID" value="<%= order.getAddressID() %>" required>
                    </div>
                    <div>
                        <label>Ngày đặt hàng</label>
                        <input type="date" name="orderDate" 
                               value="<%= new SimpleDateFormat("yyyy-MM-dd").format(order.getOrderDate()) %>" required>
                    </div>
                    <div>
                        <label>Tổng tiền</label>
                        <input type="text" name="totalAmount" value="<%= order.getTotalAmount() %>" required>
                    </div>
                    <div>
                        <label>Trạng thái</label>
                        <select name="status">
                            <option value="Đang xử lý" <%= "Đang xử lý".equals(order.getStatus()) ? "selected" : "" %>>Đang xử lý</option>
                            <option value="Đã giao" <%= "Đã giao".equals(order.getStatus()) ? "selected" : "" %>>Đã giao</option>
                        </select>
                    </div>
                    <div>
                        <label>Phương thức thanh toán</label>
                        <input type="text" name="paymentMethod" value="<%= order.getPaymentMethod() != null ? order.getPaymentMethod() : "" %>">
                    </div>
                    <div class="full-width">
                        <label>Địa chỉ giao hàng</label>
                        <input type="text" name="deliAddress" value="<%= order.getDeliAddress() != null ? order.getDeliAddress() : "" %>">
                    </div>
                </div>

                <div style="margin-top:1.25rem; display:flex; gap:0.5rem;">
                    <button type="submit" class="btn btn--amber">Lưu thay đổi</button>
                    <button type="button" class="btn btn--red" onclick="window.location.href='qldhAdmin.jsp'">Hủy</button>
                </div>
            </form>
        </section>
    </main>
</div>
</body>
</html>