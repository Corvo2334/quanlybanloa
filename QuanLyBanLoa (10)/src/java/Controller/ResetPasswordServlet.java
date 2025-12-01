package Controller;

//import jakarta.servlet.*;
//import jakarta.servlet.annotation.WebServlet;
//import jakarta.servlet.http.*;
import java.io.IOException;
import Dao.UserDAO;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/ResetPassword")
public class ResetPasswordServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String password = request.getParameter("password");
        String confirm = request.getParameter("confirm");

        HttpSession session = request.getSession();
        String email = (String) session.getAttribute("email");

        if (!password.equals(confirm)) {
            request.setAttribute("error", "Mật khẩu nhập lại không khớp!");
            request.getRequestDispatcher("ResetPassword.jsp").forward(request, response);
            return;
        }

        if (email == null) {
            response.sendRedirect("ForgotPassword.jsp");
            return;
        }

        UserDAO dao = new UserDAO();
        boolean updated = dao.updatePassword(email, password, confirm);

        if (updated) {
            session.removeAttribute("otp");
            session.removeAttribute("email");
            response.sendRedirect("Login.jsp"); // quay lại trang đăng nhập
        } else {
            request.setAttribute("error", "Không thể cập nhật mật khẩu. Vui lòng thử lại.");
            request.getRequestDispatcher("ResetPassword.jsp").forward(request, response);
        }
    }
}
