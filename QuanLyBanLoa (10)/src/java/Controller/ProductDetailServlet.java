package Controller;

import Dao.ProductDAO;
import Dao.ReviewDAO;
import Model.Product;
import Model.Review;
import Model.Spec;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
@WebServlet("/ProductDetailServlet")

public class ProductDetailServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idStr = request.getParameter("id");

        // Nếu không có id → về trang chủ
        if (idStr == null || idStr.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/home.jsp");
            return;
        }

        try {
            int productId = Integer.parseInt(idStr);

            // 1. Lấy thông tin sản phẩm (đã có sẵn avgRating + reviewCount)
            ProductDAO productDAO = new ProductDAO();
            Product product = productDAO.getProductById(productId);

            // 2. Lấy danh sách đánh giá chi tiết
            ReviewDAO reviewDAO = new ReviewDAO();
            List<Review> reviews = reviewDAO.getReviewsByProductId(productId);
            // Sau 2 dòng lấy product + reviews
            List<Spec> specs = productDAO.getSpecsByProductId(productId);
            request.setAttribute("specs", specs);
            // 3. Đưa dữ liệu vào request
            request.setAttribute("product", product);
            request.setAttribute("reviews", reviews);

            // 4. Forward sang JSP (bố đổi tên file cho đúng nhé)
            request.getRequestDispatcher("/productInformation.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            // id không phải số
            System.out.println("ID không hợp lệ: " + idStr);
            response.sendRedirect(request.getContextPath() + "/Home.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/Home.jsp");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}