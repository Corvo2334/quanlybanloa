package Controller;

import Dao.ProductDAO;
import Model.Product;
//import jakarta.servlet.*;
//import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/Home")
public class ProductListServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        ProductDAO dao = new ProductDAO();
        List<Product> list = dao.getAllProducts();

        for (Product p : list) {
            double avg = dao.getAverageRating(p.getId());
            p.setAverageRating(Math.round(avg)); // làm tròn ở đây
            p.setReviewCount(dao.getReviewCount(p.getId()));
        }
        request.setAttribute("products", list);
        request.getRequestDispatcher("Home.jsp").forward(request, response);
    }
}
