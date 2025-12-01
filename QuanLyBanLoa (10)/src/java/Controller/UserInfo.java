package Controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import Dao.OrderDetailDAO;
import Model.OrderDetail;
import java.util.Map;
import java.util.HashMap;

import Model.User; 
import Model.Order; 
import Dao.OrderDAO; 

// Ánh xạ đến đường dẫn mà menu sẽ gọi
@WebServlet("/UserDashboard")
public class UserInfo extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Kiểm tra đăng nhập
        User currentUser = (User) request.getSession().getAttribute("user");
        if (currentUser == null) {
            response.sendRedirect("Login.jsp");
            return;
        }

        int userId = currentUser.getUserID();

        List<Order> orderList = new ArrayList<>();
        Map<Integer, List<OrderDetail>> orderDetailsMap = new HashMap<>();

        try {
            OrderDAO orderDAO = new OrderDAO();
            OrderDetailDAO detailDAO = new OrderDetailDAO();

            // 2. Lấy đơn hàng
            orderList = orderDAO.getOrdersByUserId(userId);

            // 3. Lấy chi tiết cho từng đơn
            for (Order order : orderList) {
                List<OrderDetail> details
                        = detailDAO.getOrderDetailsByOrderID(order.getOrderID());
                orderDetailsMap.put(order.getOrderID(), details);
//                order.setOrderDetails(details); // thêm setter trong class Order
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("orderList", orderList);
        request.setAttribute("orderDetailsMap", orderDetailsMap);

        request.getRequestDispatcher("UserInfo.jsp").forward(request, response);
    }
}
