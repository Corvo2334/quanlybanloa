<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String email = (String) session.getAttribute("email");
%>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <title>Xác minh OTP - Hệ thống Bán Loa</title>
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
        <style>
            body {
                font-family: 'Poppins', sans-serif;
                background: #000;
                color: #fff;
                display: flex;
                justify-content: center;
                align-items: center;
                min-height: 100vh;
            }

            .container {
                background: rgba(20, 20, 20, 0.95);
                padding: 40px;
                border-radius: 16px;
                text-align: center;
                box-shadow: 0 0 30px rgba(255,215,0,0.3);
                width: 90%;
                max-width: 400px;
            }

            h2 {
                color: #FFD700;
                margin-bottom: 10px;
            }

            p {
                color: #ccc;
                margin-bottom: 20px;
                font-size: 0.95rem;
            }

            input[type="text"] {
                width: 100%;
                padding: 14px;
                border-radius: 12px;
                border: 2px solid #333;
                background: #111;
                color: #fff;
                font-size: 1rem;
                text-align: center;
                transition: all 0.3s ease;
                box-sizing: border-box;
            }

            input[type="text"]:focus {
                border-color: #FFD700;
                outline: none;
                box-shadow: 0 0 0 3px rgba(255,215,0,0.2);
            }

            .btn-recover {
                width: 100%;
                padding: 14px;
                margin-top: 15px;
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
                transition: all 0.3s;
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
            <h2>Nhập mã OTP</h2>
            <p>Vui lòng nhập mã xác nhận được gửi đến email 
                <span style="color:#FFD700; font-weight:bold;">
                    <%= email != null ? email : ""%>
                </span>.
            </p>

            <form action="VerifyOtp" method="post">
                <input type="text" name="otp" placeholder="Nhập mã OTP" required>
                <button type="submit" class="btn-recover">Xác nhận</button>
            </form>

            <% if (request.getAttribute("error") != null) {%>
            <p class="error"><%= request.getAttribute("error")%></p>
            <% }%>
        </div>

    </body>
</html>
