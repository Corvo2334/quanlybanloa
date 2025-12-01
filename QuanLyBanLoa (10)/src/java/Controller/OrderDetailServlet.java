package Controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Dao.OrderDetailDAO;

@WebServlet("/OrderDetailServlet")
public class OrderDetailServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String orderIdParam = request.getParameter("orderId");
        if (orderIdParam == null || orderIdParam.isEmpty()) {
            response.sendRedirect("UserDashboard"); 
            return;
        }

        try {
            int orderId = Integer.parseInt(orderIdParam);
            OrderDetailDAO detailDAO = new OrderDetailDAO();

            // Lấy chi tiết đơn hàng (danh sách sản phẩm)
            request.setAttribute("orderDetailList", detailDAO.getOrderDetailsByOrderId(orderId));
            request.setAttribute("orderId", orderId); 
            
            // Chuyển tiếp sang trang hiển thị chi tiết
            request.getRequestDispatcher("OrderDetail.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Mã đơn hàng không hợp lệ.");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Lỗi khi tải chi tiết đơn hàng.");
        }
    }
}