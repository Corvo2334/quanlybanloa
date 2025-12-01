<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Đăng nhập - QNTT Audio</title>
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
        <style>
            /* (Toàn bộ CSS giữ nguyên, chỉ rút gọn đoạn ở cuối) */
            *, *::before, *::after {
                margin:0;
                padding:0;
                box-sizing:border-box;
            }
            html, body {
                height:100%;
                width:100%;
                font-family:'Poppins',sans-serif;
                overflow:hidden;
            }
            body {
                display:flex;
                align-items:center;
                justify-content:center;
                color:#fff;
                position:relative;
                background:#000;
            }
            .bg-image {
                position:fixed;
                top:0;
                left:0;
                width:100%;
                height:100%;
                background:url('images/your-background.jpg') center/cover no-repeat;
                filter:brightness(0.28) blur(3px);
                z-index:1;
                transform:scale(1.05);
            }
            .bg-overlay {
                position:fixed;
                top:0;
                left:0;
                width:100%;
                height:100%;
                background:linear-gradient(-45deg,#1a1a1a,#000,#0f0f0f,#1a1a1a);
                background-size:400% 400%;
                animation:gradientShift 18s ease infinite;
                opacity:0.88;
                z-index:2;
            }
            @keyframes gradientShift{
                0%{
                    background-position:0% 50%;
                }
                50%{
                    background-position:100% 50%;
                }
                100%{
                    background-position:0% 50%;
                }
            }
            .container {
                position:relative;
                z-index:10;
                width:95%;
                max-width:1300px;
                height:85vh;
                max-height:700px;
                background:rgba(15,15,15,0.94);
                border-radius:24px;
                overflow:hidden;
                box-shadow:0 25px 80px rgba(0,0,0,0.8),0 0 120px rgba(255,215,0,0.2);
                display:flex;
                animation:fadeInUp 1s ease-out;
            }
            @keyframes fadeInUp{
                from{
                    transform:translateY(60px);
                    opacity:0;
                }
                to{
                    transform:translateY(0);
                    opacity:1;
                }
            }
            .banner{
                flex:1.2;
                padding:50px;
                background:linear-gradient(135deg,#000,#1a1a1a);
                display:flex;
                flex-direction:column;
                justify-content:center;
                color:#FFD700;
                position:relative;
                overflow:hidden;
            }
            .banner::before{
                content:'';
                position:absolute;
                top:0;
                left:0;
                width:100%;
                height:100%;
                background:linear-gradient(45deg,transparent,rgba(255,215,0,0.06));
            }
            .logo{
                width:78px;
                height:78px;
                border-radius:16px;
                background:#FFD700;
                display:flex;
                align-items:center;
                justify-content:center;
                font-size:2.1rem;
                color:#000;
                margin-bottom:22px;
                box-shadow:0 6px 25px rgba(255,215,0,0.55);
            }
            .banner h1{
                font-size:2.4rem;
                margin-bottom:14px;
                color:#FFD700;
                text-shadow:0 3px 10px rgba(0,0,0,0.7);
            }
            .banner p{
                font-size:1rem;
                line-height:1.7;
                color:#eaeaea;
                margin-bottom:28px;
            }
            .illustration img{
                width:100%;
                max-height:220px;
                object-fit:cover;
                border-radius:16px;
                box-shadow:0 15px 40px rgba(0,0,0,0.65);
            }
            .form-section{
                flex:1;
                padding:50px 60px;
                background:#fff;
                color:#000;
                display:flex;
                flex-direction:column;
                justify-content:center;
                gap:18px;
            }
            .form-section h3{
                margin:0 0 22px;
                color:#000;
                font-size:1.35rem;
                font-weight:600;
                position:relative;
                padding-bottom:10px;
            }
            .form-section h3::after{
                content:'';
                position:absolute;
                bottom:0;
                left:0;
                width:50px;
                height:3.5px;
                background:#FFD700;
                border-radius:3px;
            }
            .form-group{
                position:relative;
            }
            .form-group i{
                position:absolute;
                left:16px;
                top:50%;
                transform:translateY(-50%);
                color:#bbb;
                font-size:1.15rem;
            }
            .form-group input{
                width:100%;
                padding:14px 14px 14px 48px;
                border:2px solid #eee;
                border-radius:12px;
                font-size:1.05rem;
            }
            .form-group input:focus{
                outline:none;
                border-color:#FFD700;
                background:#fff;
                box-shadow:0 0 0 4px rgba(255,215,0,0.2);
            }
            .form-group input:focus+i{
                color:#FFD700;
            }
            .btn-login{
                background:linear-gradient(135deg,#FFD700,#e6c200);
                color:#000;
                border:none;
                padding:16px;
                font-size:1.2rem;
                font-weight:600;
                border-radius:14px;
                cursor:pointer;
                margin-top:10px;
                text-transform:uppercase;
                letter-spacing:1.2px;
                box-shadow:0 6px 20px rgba(255,215,0,0.45);
                width:100%;
                display:block;
            }
            .btn-login:hover{
                transform:translateY(-3px);
                box-shadow:0 10px 30px rgba(255,215,0,0.6);
            }
            .copyright{
                text-align:center;
                margin-top:22px;
                color:#aaa;
                font-size:0.85rem;
            }
        </style>
    </head>
    <body>

        <!-- Background -->
        <div class="bg-image"></div>
        <div class="bg-overlay"></div>

        <!-- Main Container -->
        <div class="container">
            <!-- Left banner -->
            <div class="banner">
                <div class="logo">
                    <i class="fas fa-volume-up"></i>
                </div>
                <h1>Hệ thống Bán Loa & Thiết Bị Âm Thanh</h1>
                <p>
                    Khám phá hàng ngàn sản phẩm chính hãng: <strong>loa karaoke, âm ly, micro, tai nghe Hi-Res, subwoofer</strong>. 
                    Giao hàng toàn quốc • Bảo hành dài hạn • Tư vấn 24/7.
                </p>
                <div class="illustration">
                    <img src="https://images.unsplash.com/photo-1614149162883-504ce4d13909?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80" 
                         alt="Loa âm thanh cao cấp">
                </div>
            </div>

            <!-- Right: Form -->
            <div class="form-section">
                <h3>THÔNG TIN TÀI KHOẢN</h3>



                <form action="Login" method="post">
                    <div class="form-group">
                        <input type="text" name="email" placeholder="Email đăng nhập" required>
                        <i class="fas fa-user"></i>
                    </div>
                    <div class="form-group">
                        <input type="password" name="password" placeholder="Mật khẩu" required>
                        <i class="fas fa-lock"></i>
                    </div>
                    <button type="submit" class="btn-login">Đăng nhập</button>
                </form>
                <%-- HIỂN THỊ THÔNG BÁO LỖI (NẾU CÓ) --%>
                <%
                    String error = (String) request.getAttribute("errorMessage");
                    if (error != null) {
                %>
                <div style="color: red; font-weight: bold; margin-bottom: 10px;"><%= error%></div>
                <%
                    }
                %>
                <!-- Links -->
                <div class="register-link" style="text-align:center;margin-top:18px;">
                    <span style="color:#777;font-size:0.92rem;">Chưa có tài khoản? </span>
                    <a href="Register.jsp" style="color:#FFD700;font-weight:600;text-decoration:none;border-bottom:1px dashed #FFD700;">
                        Đăng ký ngay
                    </a>
                </div>

                <div class="forgot-link" style="text-align:center;margin-top:12px;">
                    <a href="ForgotPassword.jsp" class="text-link" style="color:#999;font-size:0.9rem;">
                        Quên mật khẩu?
                    </a>
                </div>

                <p class="copyright">Copyright © 2023 QNTT-DHTI16A3. All rights reserved</p>
            </div>
        </div>

    </body>
</html>
