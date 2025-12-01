<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String email = (String) session.getAttribute("email");
%>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <title>Đặt lại mật khẩu - Hệ thống Bán Loa</title>
        <style>
            body {
                background: #000;
                color: #fff;
                font-family: 'Poppins', sans-serif;
                display: flex;
                justify-content: center;
                align-items: center;
                min-height: 100vh;
            }

            .container {
                background: rgba(20, 20, 20, 0.95);
                padding: 40px;
                border-radius: 16px;
                box-shadow: 0 0 30px rgba(255,215,0,0.3);
                text-align: center;
                width: 90%;
                max-width: 400px;
            }

            h2 {
                color: #FFD700;
                margin-bottom: 10px;
            }

            p {
                color: #ccc;
                font-size: 0.95rem;
                margin-bottom: 20px;
            }

            input[type="password"] {
                width: 100%;
                padding: 14px;
                border-radius: 12px;
                border: 2px solid #333;
                background: #111;
                color: #fff;
                font-size: 1rem;
                margin-bottom: 15px;
                text-align: center;
                box-sizing: border-box;
                transition: all 0.3s ease;
            }

            input[type="password"]:focus {
                border-color: #FFD700;
                outline: none;
                box-shadow: 0 0 0 3px rgba(255,215,0,0.2);
            }

            .btn-recover {
                width: 100%;
                padding: 14px;
                margin-top: 10px;
                background: linear-gradient(135deg, #FFD700, #e6c200);
                color: #000;
                border: none;
                border-radius: 12px;
                font-weight: 600;
                font-size: 1rem;
                cursor: pointer;
                text-transform: uppercase;
                letter-spacing: 1px;
                box-shadow: 0 6px 20px rgba(255,215,0,0.45);
                transition: all 0.3s ease;
            }

            .btn-recover:hover {
                transform: translateY(-3px);
                box-shadow: 0 10px 30px rgba(255,215,0,0.6);
            }

            .error {
                color: #ff4444;
                margin-top: 15px;
                font-size: 0.9rem;
            }
        </style>
    </head>
    <body>

        <div class="container">
            <h2>Đặt lại mật khẩu</h2>
            <p>
                Đặt lại mật khẩu cho tài khoản 
                <span style="color:#FFD700; font-weight:bold;">
                    <%= email != null ? email : ""%>
                </span>.
            </p>

            <form action="ResetPassword" method="post">
                <input type="password" name="password" placeholder="Mật khẩu mới" required>
                <input type="password" name="confirm" placeholder="Nhập lại mật khẩu" required>
                <button type="submit" class="btn-recover">Xác nhận</button>
            </form>

            <% if (request.getAttribute("error") != null) {%>
            <p class="error"><%= request.getAttribute("error")%></p>
            <% }%>
        </div>

    </body>
</html>
