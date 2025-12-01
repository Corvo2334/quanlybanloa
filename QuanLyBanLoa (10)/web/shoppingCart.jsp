<%-- shopingCart.jsp --%>
.
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Giỏ hàng</title>

        <!-- CSS chung sẵn có của bạn -->
        <link rel="stylesheet" href="Css/header.css">

        <!-- CSS riêng cho trang giỏ hàng -->
        <link rel="stylesheet" href="Css/ShoppingCart.css">

        <!-- Script chung sẵn có của bạn -->
        <!--    <script src="Script/return-to-top.js" defer></script>-->
        <script src="Script/menu.js" defer></script>
        <script src="Script/showmore.js" defer></script>

        <!-- Script riêng cho trang giỏ hàng -->
        <script src="Script/ShoppingCart.js" defer></script>
        <style>
            .shipping-form {
                background: #fff;
                border-radius: 12px;
                padding: 25px;
                box-shadow: 0 4px 15px rgba(0,0,0,0.08);
                max-width: 600px;
                margin: 20px auto;
                font-family: 'Segoe UI', sans-serif;
            }

            .shipping-form h3 {
                margin-bottom: 20px;
                color: #333;
                text-align: center;
                font-weight: 600;
            }

            .form-group {
                margin-bottom: 18px;
            }

            label {
                display: block;
                margin-bottom: 6px;
                color: #555;
                font-weight: 500;
            }

            .form-select, input[type="text"] {
                width: 100%;
                padding: 10px 12px;
                border: 1px solid #ccc;
                border-radius: 8px;
                font-size: 15px;
                transition: 0.2s;
            }

            .form-select:focus, input[type="text"]:focus {
                border-color: #007bff;
                box-shadow: 0 0 4px rgba(0,123,255,0.3);
                outline: none;
            }
            .payment-options {
                display: flex;
                flex-direction: column;
                gap: 12px;
                margin: 15px 0;
            }
            .payment-option {
                display: flex;
                align-items: center;
                padding: 14px;
                border: 2px solid #e0e0e0;
                border-radius: 12px;
                cursor: pointer;
                transition: all 0.3s;
            }
            .payment-option:hover {
                border-color: #007bff;
                background: #f8fbff;
            }
            .payment-option input[type="radio"] {
                margin-right: 12px;
                transform: scale(1.2);
            }
            .payment-option input[type="radio"]:checked + .payment-content {
                font-weight: bold;
            }
            .cod-option input:checked + .payment-content {
                color: #28a745;
            }
            .online-option input:checked + .payment-content {
                color: #007bff;
            }
            .icon {
                font-size: 28px;
                margin-right: 12px;
            }
        </style>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>QNTT Audio - Thiết Bị Âm Thanh</title>

        <link rel="stylesheet" href="Css/header.css">
        <link rel="stylesheet" href="Css/header_1.css">
        <script src="Script/return-to-top.js" defer></script>
        <script src="Script/menu.js" defer></script>
        <script src="Script/showmore.js" defer></script>
    </head>

    <body>

        <header>
            <div class="head">
                <div class="logo">
                    <a href="Home">
                        <span class="icontt-logo"></span>
                    </a>
                </div>
                <div class="address">
                    Địa chỉ showroom
                    <span id="showroom-location">Hà Nội</span>
                    <div class="location">
                        <p>Địa chỉ 1: Tòa nhà QNTT, Đường Lĩnh Nam</p>
                        <p>Điện thoại: 0342.906.663</p>
                    </div>
                </div>
                <div id="search">
                    <form action="${pageContext.request.contextPath}/CategoryServlet" method="get"
                          style="display:flex; align-items:center; gap:8px; margin:0; padding:0;">
                        <input type="text" name="keyword" class="topinput"
                               placeholder="Bạn muốn tìm sản phẩm gì?" id="search-input"
                               style="flex:1; border:none; outline:none; padding:6px 10px;"
                               value="${param.keyword != null ? param.keyword : ''}">
                        <button type="submit" class="btntop"
                                style=" border:none; color:white; border-radius:50%; width:32px; height:32px; cursor:pointer;">
                            <span class="icontt-topsearch"></span>
                        </button>
                    </form>
                </div>
                <a href="sendForm.jsp" class="switchboard">
                    <span class="hknh">📞 0353214715</span>
                    <span>LIÊN HỆ & GÓP Ý</span>
                </a>
                <a href="shoppingCart.jsp" class="cart-link">
                    <span class="icontt-cart"></span>0
                    Giỏ hàng (0)
                </a>

                <c:choose>
                    <c:when test="${empty sessionScope.user}">
                        <a href="Login.jsp" class="account-link" style="color: white; text-decoration: none;">
                            <img src="icon/taikhoan.jpg" alt="Tài khoản" width="24" height="24" style="vertical-align: middle;">
                            <span>Đăng nhập</span>
                        </a>
                    </c:when>

                    <c:otherwise>
                        <div class="user-menu" style="position: relative; display: inline-block;">
                            <a href="UserInformation.jsp" class="account-link" id="accountLink" 
                               style="color: white; text-decoration: none;">
                                <img src="icon/taikhoan.jpg" alt="User" width="24" height="24" style="vertical-align: middle;">
                                <span>${sessionScope.user.fullName}</span>
                            </a>

                            <div class="dropdown" id="userDropdown"
                                 style="display:none; position:absolute; background:#fff; color:#333;
                                 border-radius:6px; padding:10px; top:30px; left:0;
                                 box-shadow:0 4px 10px rgba(0,0,0,0.15);
                                 z-index:9999; min-width:180px;">
                                <a href="UserDashboard">Thông tin cá nhân</a><br>
                                <a href="Logout" style="color:red;">Đăng xuất</a>
                            </div>
                        </div>

                        <script>
                            document.querySelector('.user-menu').addEventListener('mouseenter', e => {
                                e.currentTarget.querySelector('.dropdown').style.display = 'block';
                            });
                            document.querySelector('.user-menu').addEventListener('mouseleave', e => {
                                e.currentTarget.querySelector('.dropdown').style.display = 'none';
                            });
                        </script>
                    </c:otherwise>
                </c:choose>
            </div>

            <div class="main_menu">
                <nav class="head_menu">
                    <ul class="ent_menu">
                        <li><a href="#"><span class="icontt-loa"></span><b>Âm thanh karaoke</b></a>
                            <ul>
                                <li><a href="http://localhost:8080/QuanLyBanLoa/CategoryServlet?keyword=Dàn+Karaoke"><img src="images/filter/ig_dankaraoke.webp" alt="Dàn Karaoke"><span>Dàn Karaoke</span></a></li>
                                <li><a href="http://localhost:8080/QuanLyBanLoa/CategoryServlet?keyword=Loa+Karaoke"><img src="images/filter/LoaKaraoke.webp" alt="Loa Karaoke"><span>Loa Karaoke</span></a></li>
                                <li><a href="http://localhost:8080/QuanLyBanLoa/CategoryServlet?keyword=Loa+Sub"><img src="images/filter/ig_Loasub.webp" alt="Loa Sub"><span>Loa Sub</span></a></li>
                                <li><a href="http://localhost:8080/QuanLyBanLoa/CategoryServlet?keyword=Ampli"><img src="images/filter/ig_AmplyKaraoke.webp" alt="Amply Karaoke"><span>Amply Karaoke</span></a></li>
                                <li><a href="http://localhost:8080/QuanLyBanLoa/CategoryServlet?keyword=Micro+Không+Dây"><img src="images/filter/ig_MicroKhongDay.webp" alt="Micro Không Dây"><span>Micro Không Dây</span></a></li>
                            </ul>
                        </li>
                        <li><a href="#"><span class="icontt-dan"></span><b>Âm thanh sân khấu</b></a>
                            <ul>
                                <li><a href="http://localhost:8080/QuanLyBanLoa/CategoryServlet?keyword=Dàn+loa+hội+trường"><img src="images/filter/ig_Danloahautruong.webp" alt="Dàn loa hội trường"><span>Dàn loa hội trường</span></a></li>
                                <li><a href="http://localhost:8080/QuanLyBanLoa/CategoryServlet?keyword=Loa+Hội+Trường"><img src="images/filter/ig_Loahoitruong.webp" alt="Loa Hội Trường"><span>Loa Hội Trường</span></a></li>

                            </ul>
                        </li>
                        <li><a href="#"><span class="icontt-cucday"></span><b>Âm thanh nghe nhạc</b></a>
                            <ul>
                                <li><a href="http://localhost:8080/QuanLyBanLoa/CategoryServlet?keyword=Dàn+nghe+nhạc"><img src="images/filter/ig_Dannghenhac.webp" alt="Dàn nghe nhạc"><span>Dàn nghe nhạc</span></a></li>
                                <li><a href="http://localhost:8080/QuanLyBanLoa/CategoryServlet?keyword=Loa+bluetooth"><img src="images/filter/ig_Loanghenhac.webp" alt="Loa nghe nhạc"><span>Loa nghe nhạc</span></a></li>
                                <li><a href="http://localhost:8080/QuanLyBanLoa/CategoryServlet?keyword=Ampli"><img src="images/filter/ig_Amplynghenhac.webp" alt="Amply nghe nhạc"><span>Amply nghe nhạc</span></a></li>

                            </ul></li>
                        <li><a href="#"><span class="icontt-vangso"></span><b>Loa</b></a>
                            <ul>
                                <li><a href="http://localhost:8080/QuanLyBanLoa/CategoryServlet?keyword=Loa+Karaoke"><img src="images/filter/LoaKaraoke.webp" alt="Loa Karaoke"><span>Loa Karaoke</span></a></li>
                                <li><a href="http://localhost:8080/QuanLyBanLoa/CategoryServlet?keyword=Loa+nghe+nhạc"><img src="images/filter/ig_Loanghenhac.webp" alt="Loa nghe nhạc"><span>Loa nghe nhạc</span></a></li>
                                <li><a href="http://localhost:8080/QuanLyBanLoa/CategoryServlet?keyword=Loa+kéo"><img src="images/filter/ig_Loakeo.webp" alt="Loa kéo"><span>Loa kéo</span></a></li>
                                <li><a href="http://localhost:8080/QuanLyBanLoa/CategoryServlet?keyword=Loa+bluetooth"><img src="images/filter/ig_Loabluetooth.webp" alt="Loa bluetooth"><span>Loa bluetooth</span></a></li>
                                <li><a href="http://localhost:8080/QuanLyBanLoa/CategoryServlet?keyword=Loa+sub"><img src="images/filter/ig_Loasub.webp" alt="Loa sub"><span>Loa sub</span></a></li>
                                <li><a href="http://localhost:8080/QuanLyBanLoa/CategoryServlet?keyword=Loa+thông+báo"><img src="images/filter/ig_Loathongbao.webp" alt="Loa thông báo"><span>Loa thông báo</span></a></li>
                                <li><a href="http://localhost:8080/QuanLyBanLoa/CategoryServlet?keyword=Loa+treo+tường"><img src="images/filter/ig_Loatreotuong.webp" alt="Loa treo tường"><span>Loa treo tường</span></a></li>
                            </ul>
                        </li>
                        <li><a href="#"><span class="icontt-amply"></span><b>Bộ dàn âm thanh</b></a>
                            <ul>
                                <li><a href="http://localhost:8080/QuanLyBanLoa/CategoryServlet?keyword=Dàn+Karaoke"><img src="images/filter/ig_dankaraoke.webp" alt="Dàn Karaoke"><span>Dàn Karaoke</span></a></li>
                                <li><a href="http://localhost:8080/QuanLyBanLoa/CategoryServlet?keyword=Dàn+âm+thanh+hội+trường"><img src="images/filter/ig_Danloahautruong.webp" alt="Dàn âm thanh hội trường"><span>Dàn âm thanh hội trường</span></a></li>
                                <li><a href="http://localhost:8080/QuanLyBanLoa/CategoryServlet?keyword=Dàn+nghe+nhạc"><img src="images/filter/ig_Dannghenhac.webp" alt="Dàn nghe nhạc"><span>Dàn nghe nhạc</span></a></li>

                            </ul></li>
                        <li><a href="#"><span class="icontt-micro"></span><b>Công suất</b></a>
                            <ul>
                                <li><a href="http://localhost:8080/QuanLyBanLoa/CategoryServlet?keyword=Cục+đẩy+công+suất"><img src="images/filter/ig_dandaycongxuat.webp" alt="Cục đẩy công xuất"><span>Cục đẩy công xuất</span></a></li>
                                <li><a href="http://localhost:8080/QuanLyBanLoa/CategoryServlet?keyword=Ampli"><img src="images/filter/ig_AmplyKaraoke.webp" alt="Amply karaoke"><span>Amply karaoke</span></a></li>
                                <li><a href="http://localhost:8080/QuanLyBanLoa/CategoryServlet?keyword=Ampli"><img src="images/filter/ig_Amplynghenhac.webp" alt="Amply nghe nhạc"><span>Amply nghe nhạc</span></a></li>

                            </ul></li>
                        <li><a href="#"><span class="icontt-phukien"></span><b>Phụ kiện</b></a>
                            <ul>
                                <li><a href="http://localhost:8080/QuanLyBanLoa/CategoryServlet?keyword=Chân+Nguồn"><img src="images/filter/ig_quanlychannguon.webp" alt="Quản lý chân nguồn"><span>Quản lý chân nguồn</span></a></li>
                                <li><a href="http://localhost:8080/QuanLyBanLoa/CategoryServlet?keyword=Chân+Loa"><img src="images/filter/ig_chanloa.webp" alt="Chân loa"><span>Chân loa</span></a></li>
                                <li><a href="http://localhost:8080/QuanLyBanLoa/CategoryServlet?keyword=Linh+Kiện"><img src="images/filter/ig_linhkienlaprap.webp" alt="Linh kiện lắp ráp"><span>Linh kiện lắp ráp</span></a></li>

                            </ul></li>

                    </ul>
                </nav>
            </div>
        </header>

        <!-- ==== MAIN: Giỏ hàng (dùng đúng đoạn bạn gửi) ==== -->
        <main class="cart-container">
            <h1 class="cart-title">🛒 Giỏ hàng của bạn</h1>

            <form action="OrderServlet" method="POST" id="form_tt_kh">
                <div class="detail_cart">
                    <!-- DIV CHỨA DANH SÁCH SẢN PHẨM -->
                    <ul class="listorder" id="cart-items"></ul>

                    <!-- TỔNG TIỀN -->
                    <div class="area_total">
                        <div>
                            <div>
                                <span>Tổng tiền:</span>
                                <span id="total-price">0₫</span>
                            </div>
                            <div>
                                <span>Giảm:</span>
                                <span id="total-sale">0₫</span>
                            </div>
                            <div class="shipping_home">
                                <div class="total" data-value="">
                                    <b>Cần thanh toán:</b>
                                    <strong id="total-pay">0₫</strong>
                                </div>
                            </div>

                            <!-- HIDDEN INPUTS ĐỂ GỬI LÊN SERVER -->
                            <input type="hidden" name="total_price" id="hidden-total-price" value="0">
                            <input type="hidden" name="total_sale" id="hidden-total-sale" value="0">
                            <input type="hidden" name="total_pay" id="hidden-total-pay" value="0">
                            <input type="hidden" name="cart_data_json" id="hidden-cart-data">

                        </div>
                    </div>
                </div>

                <div class="infouser ">
                    <div class="malefemale">
                        <input type="radio" id="radio-2-1" name="radio-2-set" value="1" checked>
                        <label class="click_male" for="radio-2-1"></label>
                        <label class="male_kh" for="radio-2-1">Anh</label>

                        <input type="radio" id="radio-2-2" name="radio-2-set" value="2">
                        <label class="click_male" for="radio-2-2"></label>
                        <label class="male_kh" for="radio-2-2">Chị</label>

                        <input type="hidden" name="igender" value="1">
                    </div>


                    <div class="areainfo">
                        <div class="left">
                            <input type="text" class="saveinfo" name="billing_fullname" placeholder="Họ và tên" maxlength="50" value="">
                        </div>
                        <div class="right">
                            <input type="tel" class="saveinfo" name="billing_phonenumber" placeholder="Số điện thoại" maxlength="10" value="">
                        </div>
                        <input type="text" class="saveinfo" id="billing_note" name="billing_note" placeholder="Yêu cầu khác (không bắt buộc)" maxlength="300">
                    </div>
                </div>

                <div class="area_other">
                    <div class="textnote"><b>Để được phục vụ nhanh hơn,</b> hãy chọn thêm địa chỉ giao hàng:</div>
                    <div class="address"></div>

                    <div class="area_address show ">
                        <div class="overlay">
                            <span class="cswrap">
                                <span class="csdot"></span>
                                <span class="csdot"></span>
                                <span class="csdot"></span>
                            </span>
                        </div>

                        <div class="firstaddress ">
                            <div class="shipping-form">
                                <h3>Thông tin nhận hàng</h3>

                                <div class="form-group">
                                    <label for="city">Tỉnh / Thành phố</label>
                                    <select id="city" name="city_choose" class="form-select">
                                        <option value="">-- Chọn Tỉnh / Thành phố --</option>
                                        <option value="79">TP. Hồ Chí Minh</option>
                                        <option value="01">Hà Nội</option>
                                        <option value="48">Đà Nẵng</option>
                                        <!-- Bố thêm danh sách tỉnh khác nếu cần -->
                                    </select>
                                </div>

                                <div class="form-group">
                                    <label for="district">Quận / Huyện</label>
                                    <select id="district" name="dist_choose" class="form-select" disabled>
                                        <option value="">-- Chọn Quận / Huyện --</option>
                                    </select>
                                </div>

                                <div class="form-group">
                                    <label for="ward">Phường / Xã</label>
                                    <select id="ward" name="ward_choose" class="form-select" disabled>
                                        <option value="">-- Chọn Phường / Xã --</option>
                                    </select>
                                </div>

                                <div class="form-group">
                                    <label for="home_address">Số nhà, tên đường</label>
                                    <input type="text" id="home_address" name="home_address" maxlength="200" placeholder="Ví dụ: 441 Lĩnh Nam, Q.Hoàng Mai" required>
                                </div>
                                <div class="choosepayment">
                                    <div class="payment-title"><b>Chọn phương thức thanh toán:</b></div>

                                    <div class="payment-options">
                                        <!-- COD -->
                                        <label class="payment-option cod-option">
                                            <input type="radio" name="payment_method" value="COD" checked>
                                            <div class="payment-content">
                                                <span class="icon">Cash</span>
                                                <div>
                                                    <div class="method-name">Thanh toán khi nhận hàng (COD)</div>
                                                    <div class="method-desc">Trả tiền mặt khi nhận hàng</div>
                                                </div>
                                            </div>
                                        </label>

                                        <!-- Online -->
                                        <label class="payment-option online-option">
                                            <input type="radio" name="payment_method" value="Online">
                                            <div class="payment-content">
                                                <span class="icon">Credit Card</span>
                                                <div>
                                                    <div class="method-name">Thanh toán Online</div>
                                                    <div class="method-desc">Chuyển khoản, Momo, VNPay, ZaloPay</div>
                                                </div>
                                            </div>
                                        </label>
                                    </div>
                                </div>
                            </div>

                            <div class="clr"></div>
                        </div>            

                        <input type="hidden" class="ktgh_tt" name="ktgh_tt" value="0">
                        <input type="hidden" class="cathe_tt" name="quyetthe_tt" value="0">
                        <input type="hidden" class="hdct_tt" name="hdct_tt" value="0">
                        <input type="hidden" class="user_id_tt" name="user_id_tt" value="0eee7e825455c0aef3f8792a1b7a0be4">
                        <input type="hidden" class="magt" name="magt" value="">
                    </div>

                </div>


                <div class="choosepayment">
                    <button type="submit" name="save" class="payoffline" onclick="handleOrderClick(event)">
                        Đặt hàng<span></span>
                    </button>

                    <div class="payonline">
                        <div>Thanh toán online<span>Bằng thẻ ATM, Visa, Master</span></div>
                    </div>
                </div>


                <div class="data_affter"></div>
            </form>
        </main>
        <footer>
                                                        <section class="infofooter">
                                                            <div class="colfooter col1">
                                                                <h4>Thành viên nhóm thực hiện</h4>
                                                                <ul>
                                                                    <li>Nguyễn Ngọc Quyết - 13/01/2004</li>
                                                                    <li>Vũ Thị Hồng Nhung - 12/01/2004</li>
                                                                    <li>Nguyễn Quang Trung - 17/09/2004</li>
                                                                    <li>Nguyễn Hoàng Trung - 23/03/2004</li>
                                                                </ul>
                                                            </div>

                                                            <div class="colfooter col2">
                                                                <h4>Bài tập lớn môn học</h4>
                                                                <ul>
                                                                    <li><a href="#">Thực tập thiết kế và phát triển ứng dụng web</a></li>
                                                                    <li><a href="#">Lớp: Công nghệ thông tin K16</a></li>
                                                                    <li><a href="#">Năm học: 2022-2026</a></li>
                                                                </ul>
                                                            </div>

                                                            <div class="colfooter col3">
                                                                <h4>Lời cảm ơn</h4>
                                                                <ul>
                                                                    <li><p>Xin chân thành cảm ơn thầy/cô</p></li>
                                                                    <li><p>và các bạn trong lớp đã hỗ trợ</p></li>
                                                                    <li><p>để nhóm hoàn thành đồ án này</p></li>
                                                                </ul>
                                                            </div>

                                                            <div class="colfooter col4">
                                                                <h4>Kết nối với chúng tôi</h4>
                                                                <div class="social">
                                                                    <a href="https://www.facebook.com/nqt.pinos"><span class="icontt-fb"></span></a>
                                                                    <a href="https://www.youtube.com/"><span class="icontt-yt"></span></a>
                                                                </div>
                                                            </div>
                                                        </section>

                                                        <div class="copyright">
                                                            <p>Copyright © 2025 Nhóm QNTT - All Rights Reserved</p>
                                                        </div>
                                                    </footer>
        <script>
            // Gán biến JS từ session trong JSP
            const isLoggedIn = ${not empty sessionScope.user ? 'true' : 'false'};

            // Khi nhấn nút đặt hàng
            function handleOrderClick(event) {
                if (!isLoggedIn) {
                    event.preventDefault(); // Ngăn submit form
                    alert("Vui lòng đăng nhập trước khi đặt hàng!");
                    window.location.href = "Login.jsp"; // Chuyển hướng đến trang đăng nhập
                }
            }
        </script>
        <script>
            const districts = {
                "79": ["Quận 1", "Quận 3", "Quận 5", "Bình Thạnh", "Tân Bình"],
                "01": ["Ba Đình", "Hoàn Kiếm", "Hai Bà Trưng", "Cầu Giấy", "Đống Đa"]
            };

            const wards = {
                "Quận 1": ["Bến Nghé", "Bến Thành", "Nguyễn Thái Bình", "Đa Kao"],
                "Ba Đình": ["Phúc Xá", "Ngọc Hà", "Giảng Võ", "Kim Mã"]
            };

            const citySelect = document.getElementById('city');
            const districtSelect = document.getElementById('district');
            const wardSelect = document.getElementById('ward');

            citySelect.addEventListener('change', () => {
                const cityCode = citySelect.value;
                districtSelect.innerHTML = '<option value="">-- Chọn Quận / Huyện --</option>';
                wardSelect.innerHTML = '<option value="">-- Chọn Phường / Xã --</option>';
                wardSelect.disabled = true;

                if (districts[cityCode]) {
                    districts[cityCode].forEach(d => {
                        const opt = document.createElement('option');
                        opt.textContent = d;
                        opt.value = d;
                        districtSelect.appendChild(opt);
                    });
                    districtSelect.disabled = false;
                } else {
                    districtSelect.disabled = true;
                }
            });

            districtSelect.addEventListener('change', () => {
                const dist = districtSelect.value;
                wardSelect.innerHTML = '<option value="">-- Chọn Phường / Xã --</option>';

                if (wards[dist]) {
                    wards[dist].forEach(w => {
                        const opt = document.createElement('option');
                        opt.textContent = w;
                        opt.value = w;
                        wardSelect.appendChild(opt);
                    });
                    wardSelect.disabled = false;
                } else {
                    wardSelect.disabled = true;
                }
            });
        </script>

    </body>
</html>
