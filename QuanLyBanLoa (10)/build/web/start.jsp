<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Khởi động hệ thống - QNTT Audio</title>
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@500;700&display=swap" rel="stylesheet">

        <style>
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }

            body {
                background: radial-gradient(circle at center, #000000 0%, #090909 50%, #111111 100%);
                font-family: 'Orbitron', sans-serif;
                height: 100vh;
                display: flex;
                flex-direction: column;
                justify-content: center;
                align-items: center;
                overflow: hidden;
                color: #FFD700;
            }

            /* Hiệu ứng ánh sáng nền xoay */
            .light-ring {
                position: absolute;
                width: 500px;
                height: 500px;
                border-radius: 50%;
                background: conic-gradient(from 0deg, #FFD700, transparent 70%);
                filter: blur(80px);
                opacity: 0.3;
                animation: spin 8s linear infinite;
                z-index: 0;
            }

            @keyframes spin {
                from {
                    transform: rotate(0deg);
                }
                to {
                    transform: rotate(360deg);
                }
            }

            .logo-container {
                position: relative;
                z-index: 2;
                animation: zoomIn 1.5s ease forwards;
            }

            .logo {
                font-size: 90px;
                color: #FFD700;
                text-shadow: 0 0 30px #FFD700, 0 0 60px #e6c200;
                animation: float 3s ease-in-out infinite, glow 2s alternate infinite;
            }

            @keyframes float {
                0%, 100% {
                    transform: translateY(0);
                }
                50% {
                    transform: translateY(-10px);
                }
            }

            @keyframes glow {
                from {
                    text-shadow: 0 0 15px #FFD700, 0 0 30px #FFD700;
                }
                to {
                    text-shadow: 0 0 40px #e6c200, 0 0 80px #FFD700;
                }
            }

            @keyframes zoomIn {
                from {
                    transform: scale(0.5);
                    opacity: 0;
                }
                to {
                    transform: scale(1);
                    opacity: 1;
                }
            }

            .title {
                margin-top: 20px;
                font-size: 2rem;
                text-transform: uppercase;
                color: #fff;
                letter-spacing: 2px;
                animation: fadeInUp 2s ease;
                text-shadow: 0 0 15px #FFD700;
                z-index: 2;
            }

            .subtitle {
                color: #e6c200;
                margin-top: 8px;
                font-size: 1.1rem;
                opacity: 0.9;
                animation: fadeInUp 2.5s ease;
                z-index: 2;
            }

            /* Loading vòng tròn ánh sáng */
            .circle-loader {
                margin-top: 40px;
                width: 90px;
                height: 90px;
                border-radius: 50%;
                border: 4px solid rgba(255,255,255,0.1);
                border-top: 4px solid #FFD700;
                animation: rotateLoader 1.8s linear infinite;
                z-index: 2;
                box-shadow: 0 0 25px rgba(255,215,0,0.5);
            }

            @keyframes rotateLoader {
                0% {
                    transform: rotate(0deg);
                }
                100% {
                    transform: rotate(360deg);
                }
            }

            @keyframes fadeInUp {
                from {
                    opacity: 0;
                    transform: translateY(30px);
                }
                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }

            /* Ánh sáng kim loại quét qua logo */
            .shine {
                position: absolute;
                top: 0;
                left: -100%;
                width: 60%;
                height: 100%;
                background: linear-gradient(120deg, transparent, rgba(255,255,255,0.3), transparent);
                transform: skewX(-25deg);
                animation: shine 3s infinite;
            }

            @keyframes shine {
                0% {
                    left: -100%;
                }
                60% {
                    left: 120%;
                }
                100% {
                    left: 120%;
                }
            }
        </style>

        <script>
            setTimeout(() => {
                document.body.style.transition = "opacity 1s ease";
                document.body.style.opacity = "0";
                setTimeout(() => window.location.href = "Home", 1000);
            }, 5000);

        </script>
    </head>

    <body>
        <div class="light-ring"></div>

        <div class="logo-container">
            <div class="logo">
                <i class="fas fa-volume-up"></i>
                <div class="shine"></div>
            </div>
        </div>

        <div class="title">Khởi động hệ thống Bán Loa</div>
        <div class="subtitle">Chuẩn bị cho trải nghiệm âm thanh đỉnh cao...</div>

        <div class="circle-loader"></div>
    </body>
</html>
