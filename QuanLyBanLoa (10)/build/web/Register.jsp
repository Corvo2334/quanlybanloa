<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Đăng ký tài khoản - Hệ thống Bán Loa</title>
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
        <style>
            /* Dùng chung CSS từ trang login, chỉ thêm form đăng ký */
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }
            body {
                font-family: 'Poppins', sans-serif;
                min-height: 100vh;
                background: linear-gradient(-45deg, #1a1a1a, #000000, #0f0f0f, #1a1a1a);
                background-size: 400% 400%;
                animation: g 15s ease infinite;
                color: #fff;
                display: flex;
                align-items: center;
                justify-content: center;
                position: relative;
                overflow: hidden;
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

            .bg-image {
                position: fixed;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                background: url('images/your-background.jpg') center/cover no-repeat;
                filter: brightness(0.3) blur(2px);
                z-index: 1;
            }
            .bg-overlay {
                position: fixed;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                background: inherit;
                opacity: 0.85;
                z-index: 2;
            }

            .register-container {
                position: relative;
                z-index: 10;
                width: 90%;
                max-width: 480px;
                background: rgba(20,20,20,0.95);
                padding: 45px;
                border-radius: 20px;
                box-shadow: 0 20px 60px rgba(0,0,0,0.7);
                backdrop-filter: blur(15px);
                border: 1px solid rgba(255,215,0,0.3);
                text-align: center;
                animation: fadeInUp 0.8s ease-out;
            }
            @keyframes fadeInUp {
                from {
                    transform: translateY(40px);
                    opacity: 0;
                }
                to {
                    transform: translateY(0);
                    opacity: 1;
                }
            }

            .register-container h2 {
                color: #FFD700;
                margin-bottom: 10px;
                font-size: 1.8rem;
            }
            .register-container p {
                color: #ccc;
                margin-bottom: 30px;
                font-size: 0.95rem;
            }

            .form-group {
                position: relative;
                margin-bottom: 20px;
                text-align: left;
            }
            .form-group i {
                position: absolute;
                left: 14px;
                top: 50%;
                transform: translateY(-50%);
                color: #aaa;
                font-size: 1.1rem;
                transition: color 0.3s;
            }
            .form-group input {
                width: 100%;
                padding: 14px 14px 14px 44px;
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

            .btn-register {
                width: 100%;
                padding: 16px;
                background: linear-gradient(135deg, #FFD700, #e6c200);
                color: #000;
                border: none;
                border-radius: 12px;
                font-weight: 600;
                font-size: 1.15rem;
                cursor: pointer;
                text-transform: uppercase;
                letter-spacing: 1px;
                box-shadow: 0 5px 18px rgba(255,215,0,0.4);
                transition: all 0.3s;
            }
            .btn-register:hover {
                transform: translateY(-2px);
                box-shadow: 0 8px 25px rgba(255,215,0,0.5);
            }

            .back-login {
                margin-top: 25px;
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
            .toggle-password {
                position: absolute;
                top: 50%;
                right: 16px;           /* cách mép phải 16px */
                transform: translateY(-50%);
                cursor: pointer;
                color: #888;
                font-size: 19px;
                user-select: none;
                z-index: 10;
                padding: 4px;          /* tăng vùng click */
                border-radius: 50%;
                transition: all 0.2s;
            }

            .toggle-password:hover {
                color: #007bff;
                background-color: rgba(0,123,255,0.05);
            }

            /* Đảm bảo con mắt không bị che bởi nội dung input */
            .form-group input::placeholder {
                color: #aaa;
            }

        </style>
    </head>
    <body>

        <div class="bg-image"></div>
        <div class="bg-overlay"></div>

        <div class="register-container">
            <h2>Đăng Ký Tài Khoản</h2>
            <p>Tạo tài khoản để mua sắm và nhận ưu đãi đặc biệt!</p>

            <!-- (Trong file register.html, thay phần <form> ... </form> bằng đoạn sau) -->
            <form id="registerForm" action="Register" method="post">
                <div class="form-group">
                    <input type="text" name="fullname" placeholder="Họ và tên" required>
                    <i class="fas fa-user"></i>
                </div>
                <div class="form-group">
                    <input type="email" name="email" placeholder="Email" required>
                    <i class="fas fa-envelope"></i>
                </div>
                <div class="form-group">
                    <input type="tel" name="phone" placeholder="Số điện thoại" required>
                    <i class="fas fa-phone"></i>
                </div>
                <div class="form-group">
                    <input type="password" name="password" placeholder="Mật khẩu" required id="password">
                    <i class="fas fa-eye toggle-password" data-target="password"></i>
                </div>

                <div class="form-group">
                    <input type="password" name="confirm" placeholder="Nhập lại mật khẩu" required id="confirm">
                    <i class="fas fa-eye toggle-password" data-target="confirm"></i>
                </div>


                <button type="submit" class="btn-register" id="btnRegister">Đăng Ký Ngay</button>

            </form>

            <script>
                document.getElementById('registerForm').addEventListener('submit', async function (e) {
                    e.preventDefault();
                    const btn = document.getElementById('btnRegister');
                    btn.disabled = true;
                    btn.textContent = 'Đang xử lý...';

                    // Lấy dữ liệu từ form
                    const formData = new URLSearchParams();
                    formData.append("fullname", this.fullname.value);
                    formData.append("email", this.email.value);
                    formData.append("phone", this.phone.value);
                    formData.append("password", this.password.value);
                    formData.append("confirm", this.confirm.value);

                    try {
                        const res = await fetch('${pageContext.request.contextPath}/Register', {
                            method: 'POST',
                            headers: {'Content-Type': 'application/x-www-form-urlencoded'},
                            body: formData.toString()
                        });

                        const text = (await res.text()).trim();
                        console.log('Server response:', text);

                        if (text === 'success') {
                            alert('Đăng ký thành công! Mời đăng nhập.');
                            window.location.href = 'Login.jsp';
                        } else {
                            alert(text);
                        }
                    } catch (err) {
                        console.error(err);
                        alert('Có lỗi mạng, thử lại sau.');
                    } finally {
                        btn.disabled = false;
                        btn.textContent = 'Đăng Ký Ngay';
                    }
                });
                document.querySelectorAll('.toggle-password').forEach(icon => {
                    icon.addEventListener('click', function () {
                        const targetId = this.getAttribute('data-target');
                        const input = document.getElementById(targetId);

                        if (input.type === 'password') {
                            input.type = 'text';
                            this.classList.remove('fa-eye');
                            this.classList.add('fa-eye-slash');
                        } else {
                            input.type = 'password';
                            this.classList.remove('fa-eye-slash');
                            this.classList.add('fa-eye');
                        }
                    });
                });

            </script>


            <div class="back-login">
                Đã có tài khoản? <a href="Login.jsp">Đăng nhập</a>
            </div>
        </div>

    </body>
</html>