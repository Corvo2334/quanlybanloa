/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

package Controller;

import Dao.UserDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author QUANG TRUNG
 */
@WebServlet("/UpdateUserServlet")
public class UpdateUserServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int userID = Integer.parseInt(request.getParameter("userID"));
        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");

        // Cập nhật vào database
        UserDAO dao = new UserDAO();
        boolean success = dao.updateUser(userID, fullName, email, phone);

        if(success){
            request.getSession().setAttribute("user", dao.getUserByID(userID)); // cập nhật session
            request.getSession().setAttribute("orderSuccess", "Cập nhật thông tin thành công!");
        } else {
            request.getSession().setAttribute("orderError", "Cập nhật thông tin thất bại!");
        }

        response.sendRedirect("Home.jsp"); // quay lại trang Home
    }
}
