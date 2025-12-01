package Controller;

import Dao.UserDAO;
import Model.User;
import Utils.HashUtil;
import java.io.IOException;
import java.io.PrintWriter;
import java.time.LocalDateTime;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/Register")
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/plain;charset=UTF-8"); // trả plain text cho fetch()

        String fullname = request.getParameter("fullname");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String password = request.getParameter("password");
        String confirm = request.getParameter("confirm");

        

        PrintWriter out = response.getWriter();

        if (fullname == null || email == null || phone == null || password == null || confirm == null) {
            out.print("Thiếu thông tin!");
            return;
        }

        if (!password.equals(confirm)) {
            out.print("Mật khẩu xác nhận không khớp!");
            return;
        }

        UserDAO dao = new UserDAO();

        if (dao.isEmailExists(email)) {
            out.print("Email đã được sử dụng!");
            return;
        }
        String hashedPassword = HashUtil.hashPassword(password);
        String hashedConfirm = HashUtil.hashPassword(confirm);
        
        User newUser = new User();
        newUser.setFullName(fullname);
        newUser.setEmail(email);
        newUser.setPhone(phone);
        newUser.setPasswordHash(hashedPassword);        // dùng giá trị hash
        newUser.setConfirmPasswordHash(hashedConfirm);
        newUser.setCreatedAt(LocalDateTime.now());

        boolean success = dao.insertUser(newUser);

        if (success) {
            out.print("success");
        } else {
            out.print("Đăng ký thất bại, vui lòng thử lại!");
        }
    }
}
