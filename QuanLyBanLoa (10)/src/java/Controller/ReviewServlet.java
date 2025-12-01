package Controller;

import Dao.ReviewDAO;
import Model.Review;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/ReviewServlet")
public class ReviewServlet extends HttpServlet {

@Override
protected void doPost(HttpServletRequest request,
                      HttpServletResponse response)
        throws ServletException, IOException {

    request.setCharacterEncoding("UTF-8");
    response.setContentType("text/html;charset=UTF-8");

    HttpSession session = request.getSession();
    Model.User user = (Model.User) session.getAttribute("user");

    // BƯỚC QUAN TRỌNG: Không lấy userID từ parameter nữa!
    if (user == null) {
        session.setAttribute("orderError", "Vui lòng đăng nhập lại!");
        response.sendRedirect("Login.jsp");
        return;
    }

    try {
        int productID = Integer.parseInt(request.getParameter("productID"));
        int userID = user.getUserID(); // Lấy trực tiếp từ session (an toàn 100%)
        int rating = Integer.parseInt(request.getParameter("rating"));
        String comment = request.getParameter("comment").trim();

        if (comment.isEmpty()) {
            session.setAttribute("orderError", "Vui lòng nhập nhận xét!");
            response.sendRedirect("UserDashboard");
            return;
        }

        // Kiểm tra đã đánh giá chưa
        if (ReviewDAO.isReviewed(productID, userID)) {
            session.setAttribute("orderError", "Bạn đã đánh giá sản phẩm này rồi!");
            response.sendRedirect("UserDashboard");
            return;
        }

        Review review = new Review(productID, userID, rating, comment);
        if (ReviewDAO.insertReview(review)) {
            session.setAttribute("orderSuccess", "Cảm ơn bạn đã đánh giá!");
        } else {
            session.setAttribute("orderError", "Đánh giá thất bại, vui lòng thử lại!");
        }

    } catch (NumberFormatException e) {
        e.printStackTrace();
        session.setAttribute("orderError", "Dữ liệu không hợp lệ!");
    } catch (Exception e) {
        e.printStackTrace();
        session.setAttribute("orderError", "Có lỗi hệ thống: " + e.getMessage());
    }

    response.sendRedirect("UserDashboard");
}
   // =====================================================
    // LẤY PRODUCTID DỰA VÀO ORDERID
    // =====================================================
    private int getProductIDByOrder(int orderID) {
        /*
         * Nếu 1 đơn hàng có nhiều sản phẩm:
         * 👉 Có thể tách riêng từng sản phẩm để đánh giá
         * 👉 Hiện tại: lấy sản phẩm đầu tiên
         */
        return Dao.OrderDetailDAO.getFirstProductID(orderID);
    }
}
