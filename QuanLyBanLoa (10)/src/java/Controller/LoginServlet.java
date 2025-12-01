package Controller;

import Dao.UserDAO;
import DaoAdmin.AdminDAO;
import Model.User;
import ModelAdmin.Admin;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/Login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        HttpSession session = request.getSession();

        /* ========= 1️⃣ CHECK ADMIN TRƯỚC ========= */
        AdminDAO adminDAO = new AdminDAO();
        Admin admin = adminDAO.checkLogin(email, password);

        if (admin != null) {
            session.setAttribute("admin", admin);
            session.setAttribute("role", admin.getRole()); // VD: ADMIN / STAFF
            response.sendRedirect("Admin/QuanlyspAdmin.jsp");
            return;
        }

        /* ========= 2️⃣ CHECK USER ========= */
        UserDAO userDAO = new UserDAO();
        User user = userDAO.checkLogin(email, password);

        if (user != null) {
            session.setAttribute("user", user);
            session.setAttribute("role", "USER");
            response.sendRedirect("Home");
            return;
        }

        /* ========= 3️⃣ SAI HẾT ========= */
        request.setAttribute("errorMessage", "Sai email hoặc mật khẩu!");
        request.getRequestDispatcher("Login.jsp").forward(request, response);
    }
}
