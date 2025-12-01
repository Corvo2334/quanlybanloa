package Controller;

import Dao.OrderDAO;
import Dao.OrderDetailDAO;
import Model.Order;
import Model.OrderDetail;
import Model.User;
import Utils.DBConnection;

import com.google.gson.Gson;
import com.google.gson.reflect.TypeToken;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.lang.reflect.Type;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/OrderServlet")
public class OrderServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        // ✅ 1. Check login
        if (user == null) {
            response.getWriter().println(
                "<script>alert('Vui lòng đăng nhập trước khi đặt hàng!'); window.location='Login.jsp';</script>"
            );
            return;
        }

        // ✅ 2. Lấy thông tin người nhận
        String deliAddress = request.getParameter("home_address");
        String fullName = request.getParameter("billing_fullname");
        String phone = request.getParameter("billing_phonenumber");
        String note = request.getParameter("billing_note");
        String city = request.getParameter("city_choose");
        String district = request.getParameter("dist_choose");
        String ward = request.getParameter("ward_choose");

        String fullAddress = fullName + " | " + phone + " | " + deliAddress
                + " | " + ward + ", " + district + ", " + city
                + (note != null && !note.isEmpty() ? " | Ghi chú: " + note : "");

        // ✅ 3. LẤY GIỎ HÀNG TỪ INPUT ẨN (QUAN TRỌNG NHẤT)
        String cartJson = request.getParameter("cart_data_json");

        if (cartJson == null || cartJson.trim().isEmpty()) {
            response.getWriter().println(
                "<script>alert('Giỏ hàng trống!'); window.location='shoppingCart.jsp';</script>"
            );
            return;
        }

        // ✅ 4. Parse JSON → List<CartItem>
        Gson gson = new Gson();
        Type listType = new TypeToken<List<CartItem>>() {}.getType();
        List<CartItem> cartItems = gson.fromJson(cartJson, listType);

        if (cartItems == null || cartItems.isEmpty()) {
            response.getWriter().println(
                "<script>alert('Giỏ hàng trống!'); window.location='shoppingCart.jsp';</script>"
            );
            return;
        }

        Connection conn = null;

        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false); // ✅ TRANSACTION

            // ✅ 5. Tính tổng tiền (CHỐNG SỬA GIÁ)
            double totalAmount = 0;
            for (CartItem item : cartItems) {
                totalAmount += item.getSale_price() * item.getQuantity();
            }

            // ✅ 6. Payment
            String paymentMethod = request.getParameter("payment_method");
            if (paymentMethod == null || paymentMethod.isEmpty()) {
                paymentMethod = "COD";
            }

            // ✅ 7. Tạo Order
            Order order = new Order(user.getUserID(), fullAddress, totalAmount, "Đang xử lý");
            order.setAddressID(user.getUserID());
            order.setPaymentMethod(paymentMethod);

            OrderDAO orderDAO = new OrderDAO();
            int orderID = orderDAO.insertOrder(order, conn);

            if (orderID <= 0) {
                throw new Exception("Không thể tạo đơn hàng!");
            }

            // ✅ 8. OrderDetail
            List<OrderDetail> details = new ArrayList<>();
            for (CartItem item : cartItems) {
                details.add(new OrderDetail(
                        orderID,
                        item.getId(),
                        item.getQuantity(),
                        item.getSale_price()
                ));
            }

            OrderDetailDAO detailDAO = new OrderDetailDAO();
            detailDAO.insertOrderDetails(details, conn);

            conn.commit(); // ✅ THÀNH CÔNG

            // ✅ 9. Xóa giỏ
            session.removeAttribute("tta_cart");
            session.setAttribute("orderSuccess",
                    "Đặt hàng thành công! Mã đơn hàng: #" + orderID);

            response.sendRedirect("Home");
            return;

        } catch (Exception e) {
            try {
                if (conn != null) conn.rollback();
            } catch (Exception ex) {}

            e.printStackTrace();
            session.setAttribute("orderError", "Đặt hàng thất bại!");
            response.sendRedirect("shoppingCart.jsp");

        } finally {
            try {
                if (conn != null) {
                    conn.setAutoCommit(true);
                    conn.close();
                }
            } catch (Exception e) {}
        }
    }

    // ✅ CLASS MAP JSON CART (PHẢI GIỐNG JS)
    private static class CartItem {
        private int id;
        private String name;
        private double sale_price;
        private int quantity;

        public int getId() { return id; }
        public String getName() { return name; }
        public double getSale_price() { return sale_price; }
        public int getQuantity() { return quantity; }
    }
}
