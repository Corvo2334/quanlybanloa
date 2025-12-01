<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="DaoAdmin.AdminDAO"%>

<%
    request.setCharacterEncoding("UTF-8");

    String idStr = request.getParameter("adminID");

    if (idStr == null) {
        response.sendRedirect("qlnvAdmin.jsp");
        return;
    }

    try {
        int adminID = Integer.parseInt(idStr);

        AdminDAO dao = new AdminDAO();
        boolean ok = dao.deleteAdmin(adminID);

        if (!ok) {
            out.println("<script>alert('Không thể xóa Admin!'); history.back();</script>");
            return;
        }

        response.sendRedirect("qlnvAdmin.jsp");
        return;

    } catch (NumberFormatException e) {
        response.sendRedirect("qlnvAdmin.jsp");
    }
%>
