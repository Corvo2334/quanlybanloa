<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Quên mật khẩu - Hệ thống Bán Loa</title>
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
        <style>
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }
            body {
                font-family: 'Poppins', sans-serif;
                min-height: 100vh;
                background: #000;
                color: #fff;
                display: flex;
                align-items: center;
                justify-content: center;
                position: relative;
                overflow: hidden;
            }
            .bg-image {
                position: fixed;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                background: url('images/your-background.jpg') center/cover no-repeat;
                filter: brightness(0.3) blur(3px);
                z-index: 1;
                transform: scale(1.05);
            }
            .bg-overlay {
                position: fixed;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                background: linear-gradient(-45deg, #1a1a1a, #000000, #0f0f0f, #1a1a1a);
                background-size: 400% 400%;
                animation: g 18s ease infinite;
                opacity: 0.88;
                z-index: 2;
            }
            @keyframes g {
                0%{
                    background-position:0% 50%
                }
                50%{
                    background-position:100% 50%
                }
                100%{
                    background-position:0% 50%
                }
            }

            .forgot-container {
                position: relative;
                z-index: 10;
                width: 90%;
                max-width: 460px;
                background: rgba(20,20,20,0.96);
                padding: 45px 40px;
                border-radius: 20px;
                box-shadow: 0 25px 70px rgba(0,0,0,0.7);
                backdrop-filter: blur(16px);
                border: 1.5px solid rgba(255,215,0,0.3);
                text-align: center;
                animation: fadeInUp 0.9s ease-out;
            }
            @keyframes fadeInUp {
                from {
                    transform: translateY(50px);
                    opacity: 0;
                }
                to {
                    transform: translateY(0);
                    opacity: 1;
                }
            }
            .forgot-container .logo {
                width: 70px;
                height: 70px;
                margin: 0 auto 20px;
                background: #FFD700;
                border-radius: 14px;
                display: flex;
                align-items: center;
                justify-content: center;
                font-size: 1.9rem;
                color: #000;
                box-shadow: 0 5px 20px rgba(255,215,0,0.5);
            }
            .forgot-container h2 {
                color: #FFD700;
                margin-bottom: 12px;
                font-size: 1.8rem;
            }
            .forgot-container p {
                color: #ccc;
                margin-bottom: 30px;
                font-size: 0.95rem;
                line-height: 1.6;
            }
            .form-group {
                position: relative;
                margin-bottom: 22px;
                text-align: left;
            }
            .form-group i {
                position: absolute;
                left: 15px;
                top: 50%;
                transform: translateY(-50%);
                color: #aaa;
                font-size: 1.1rem;
                transition: color 0.3s;
            }
            .form-group input {
                width: 100%;
                padding: 15px 15px 15px 48px;
                border: 2px solid #444;
                border-radius: 12px;
                background: #222;
                color: #fff;
                font-size: 1rem;
                transition: all 0.3s;
            }
            .form-group input:focus {
                outline: none;
                border-color: #FFD700;
                background: #2a2a2a;
                box-shadow: 0 0 0 3px rgba(255,215,0,0.2);
            }
            .form-group input:focus + i {
                color: #FFD700;
            }
            .btn-recover {
                width: 100%;
                padding: 16px;
                margin-top: 10px;
                background: linear-gradient(135deg, #FFD700, #e6c200);
                color: #000;
                border: none;
                border-radius: 14px;
                font-weight: 600;
                font-size: 1.15rem;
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
            .back-login {
                margin-top: 28px;
                font-size: 0.92rem;
            }
            .back-login a {
                color: #FFD700;
                text-decoration: none;
                font-weight: 600;
                border-bottom: 1px dashed #FFD700;
                transition: all 0.3s;
            }
            .back-login a:hover {
                color: #e6c200;
                border-bottom: 1px solid #e6c200;
            }
            .support {
                position: fixed;
                top: 25px;
                right: 25px;
                color: #FFD700;
                font-size: 0.92rem;
                background: rgba(0,0,0,0.4);
                padding: 8px 14px;
                border-radius: 30px;
                backdrop-filter: blur(8px);
                z-index: 20;
            }
            .support a {
                color: #FFD700;
                text-decoration: none;
                font-weight: bold;
            }
            .support a:hover {
                text-decoration: underline;
            }
        </style>
    </head>
    <body>

        <div class="bg-image"></div>
        <div class="bg-overlay"></div>

        <div class="support">
            <i class="fas fa-headset"></i> Hỗ trợ: <a href="https://www.facebook.com/nqt.pinos">0342906663</a>
        </div>

        <div class="forgot-container">
            <div class="logo"><i class="fas fa-volume-up"></i></div>
            <h2>Khôi phục mật khẩu</h2>
            <p>Nhập email đã đăng ký. Chúng tôi sẽ gửi mã xác nhận ngay lập tức.</p>

            <form action="ForgotPassword" method="post">
                <div class="form-group">
                    <input type="email" name="email" placeholder="Nhập email của bạn" required>
                    <i class="fas fa-envelope"></i>
                </div>

                <button type="submit" class="btn-recover">Gửi mã xác nhận</button>
            </form>

            <% if (request.getAttribute("message") != null) {%>
            <p style="color: #FFD700; margin-top: 15px;">
                <%= request.getAttribute("message")%>
            </p>
            <% } %>

            <% if (request.getAttribute("error") != null) {%>
            <p style="color: #ff4444; margin-top: 15px;">
                <%= request.getAttribute("error")%>
            </p>
            <% }%>

            <div class="back-login">
                <i class="fas fa-arrow-left"></i> <a href="Login.jsp">Quay lại đăng nhập</a>
            </div>
        </div>

    </body>
</html>
