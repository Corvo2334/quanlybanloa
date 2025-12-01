package Controller;

//import jakarta.servlet.*;
//import jakarta.servlet.http.*;
import Dao.UserDAO;
import java.io.IOException;
import java.util.Random;
import Utils.EmailUtility;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/ForgotPassword")
public class ForgotPasswordServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String email = request.getParameter("email");

        UserDAO userDao = new UserDAO();
        boolean exists = userDao.isEmailExists(email);

        if (exists) {
            // Tạo mã OTP ngẫu nhiên 6 chữ số
            Random rand = new Random();
            int otp = 100000 + rand.nextInt(900000);

            // Gửi email
            String subject = "Mã OTP khôi phục mật khẩu";
            String message = "Xin chào,\n\nMã OTP của bạn là: " + otp +
                             "\nMã này có hiệu lực trong 5 phút.\n\nTrân trọng,\nHệ thống Bán Loa";

            boolean sent = EmailUtility.sendEmail(email, subject, message);

            if (sent) {
                // Lưu email và otp vào session để xác nhận sau
                HttpSession session = request.getSession();
                session.setAttribute("otp", otp);
                session.setAttribute("email", email);

                response.sendRedirect("VerifyOtp.jsp");
            } else {
                request.setAttribute("error", "Không thể gửi email. Vui lòng thử lại sau.");
                request.getRequestDispatcher("ForgotPassword.jsp").forward(request, response);
            }
        } else {
            request.setAttribute("error", "Email không tồn tại trong hệ thống!");
            request.getRequestDispatcher("ForgotPassword.jsp").forward(request, response);
        }
    }
}
