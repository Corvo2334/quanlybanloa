<%@ page contentType="text/html;charset=UTF-8" language="java" %>
.
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%-- Đặt ở đầu Home.jsp hoặc file riêng --%>
<c:if test="${not empty sessionScope.orderSuccess}">
    <script>alert("${sessionScope.orderSuccess}");</script>
    <% session.removeAttribute("orderSuccess"); %>
</c:if>
<c:if test="${not empty sessionScope.orderError}">
    <script>alert("${sessionScope.orderError}");</script>
    <% session.removeAttribute("orderError");%>
</c:if>

<!DOCTYPE html>
<html lang="vi">
    <head>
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
                                <a href="Login.jsp" style="color:red;">Đăng xuất</a>
                            </div>
                        </div>

                        <script>
        document.addEventListener('DOMContentLoaded', function () {
            const accountLink = document.getElementById('accountLink');
            const userDropdown = document.getElementById('userDropdown');
            const userMenu = document.querySelector('.user-menu');

            // Hàm xử lý sự kiện click vào nút tài khoản
            accountLink.addEventListener('click', function (e) {
                e.preventDefault(); // Ngăn chặn chuyển trang khi click vào link

                // Đảo ngược trạng thái hiển thị (Toggle display)
                if (userDropdown.style.display === 'none') {
                    userDropdown.style.display = 'block';
                } else {
                    userDropdown.style.display = 'none';
                }
            });

            // Ẩn dropdown khi click ra ngoài vùng user-menu
            document.addEventListener('click', function (e) {
                // Nếu click KHÔNG nằm trong vùng user-menu
                if (!userMenu.contains(e.target)) {
                    userDropdown.style.display = 'none';
                }
            });

            // Ngăn chặn sự kiện click bên trong dropdown làm ẩn nó ngay lập tức
            userDropdown.addEventListener('click', function (e) {
                e.stopPropagation();
            });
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


                        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
                        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/OwlCarousel2/2.3.4/assets/owl.carousel.min.css">
                        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/OwlCarousel2/2.3.4/assets/owl.theme.default.min.css">
                        <link rel="stylesheet" href="Css/banner.css">

                        <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
                        <script src="https://cdnjs.cloudflare.com/ajax/libs/OwlCarousel2/2.3.4/owl.carousel.min.js"></script>
                    </ul>

                </nav>
            </div>
        </header>

        <script>
        $(document).ready(function () {
            $(".slider-banner").owlCarousel({
                items: 1,
                loop: true,
                autoplay: true,
                autoplayTimeout: 3000,
                autoplayHoverPause: true,
                nav: true,
                dots: false,
                navText: [
                    '<i class="fa fa-chevron-left"></i>',
                    '<i class="fa fa-chevron-right"></i>'
                ]
            });
        });
        </script>

        <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <main style="padding: 20px; max-width: 1000px; margin: 0 auto;">

            <h2>Quản Lý Tài Khoản</h2>

            <div class="tabs-nav" style="margin-bottom: 20px; border-bottom: 2px solid #eee;">
                <button class="tab-button active" onclick="openTab(event, 'UserInfo')"
                        style="padding: 10px 15px; border: none; background: transparent; cursor: pointer; border-bottom: 3px solid #f7941d;">
                    Thông tin Cá nhân
                </button>
                <button class="tab-button" onclick="openTab(event, 'OrderHistory')"
                        style="padding: 10px 15px; border: none; background: transparent; cursor: pointer;">
                    Đơn hàng Đã mua
                </button>
            </div>

            <div id="UserInfo" class="tab-content" style="display: block;">
                <h3>Thông tin Cá nhân</h3>
                <div class="user-info-container" style="border: 1px solid #ccc; padding: 20px; border-radius: 8px;">

                    <table class="user-details-table" style="width: 100%; border-collapse: collapse;">
                        <tr>
                            <td style="padding: 10px; border-bottom: 1px solid #eee; width: 30%; font-weight: bold;">Mã User (UserID):</td>
                            <td style="padding: 10px; border-bottom: 1px solid #eee;">${sessionScope.user.userID}</td>
                        </tr>
                        <tr>
                            <td style="padding: 10px; border-bottom: 1px solid #eee; font-weight: bold;">Họ và Tên (FullName):</td>
                            <td style="padding: 10px; border-bottom: 1px solid #eee;">${sessionScope.user.fullName}</td>
                        </tr>
                        <tr>
                            <td style="padding: 10px; border-bottom: 1px solid #eee; font-weight: bold;">Email:</td>
                            <td style="padding: 10px; border-bottom: 1px solid #eee;">${sessionScope.user.email}</td>
                        </tr>
                        <tr>
                            <td style="padding: 10px; border-bottom: 1px solid #eee; font-weight: bold;">Số Điện Thoại (Phone):</td>
                            <td style="padding: 10px; border-bottom: 1px solid #eee;">${sessionScope.user.phone}</td>
                        </tr>
                    </table>

                    <div style="margin-top: 20px; text-align: right;">
                        <button onclick="openEditUserPopup()" 
                                style="padding: 10px 15px; background-color: #f7941d; color: white; border-radius: 4px; border:none; cursor:pointer;">
                            Chỉnh sửa thông tin
                        </button>
                    </div>

                </div>
            </div>

            <div id="OrderHistory" class="tab-content" style="display: none;">
                <h3>Lịch sử Đơn hàng đã mua</h3>

                <c:choose>
                    <c:when test="${empty requestScope.orderList}">
                        <p style="text-align: center; padding: 50px; color: #999; border: 1px solid #eee;">Bạn chưa có đơn hàng nào.</p>
                    </c:when>
                    <c:otherwise>
                        <div class="order-list">
                            <c:forEach var="order" items="${requestScope.orderList}" varStatus="loop">
                                <div class="order-item" style="border: 1px solid #ccc; margin-bottom: 15px; padding: 15px; border-radius: 6px;">

                                    <div class="order-header" style="background-color: #f8f8f8; padding: 10px; margin: -15px -15px 15px -15px; border-bottom: 1px solid #eee;">
                                        <strong style="color: #f7941d;">Mã Đơn hàng: ${order.orderID}</strong>
                                        <span style="float: right;">Ngày đặt: ${order.orderDate}</span>
                                    </div>

                                    <table style="width: 100%; margin-bottom: 10px;">
                                        <tr>
                                            <td style="width: 25%;">Trạng thái: <strong style="color: #007bff;">${order.status}</strong></td>
                                            <td style="width: 25%;">Thanh toán: ${order.paymentMethod}</td>
                                            <td style="width: 30%;">Tổng tiền: 
                                                <strong style="color: red;">
                                                    <fmt:formatNumber value="${order.totalAmount}" type="number" groupingUsed="true" /> VNĐ
                                                </strong>
                                            </td>
                                            <td style="width: 20%; text-align: right;">
                                                <a href="OrderDetailServlet?orderId=${order.orderID}" style="color: #f7941d; text-decoration: none;">Xem chi tiết &raquo;</a>
                                                &nbsp;|&nbsp;

                                                <a href="javascript:void(0)"
                                                   onclick="openReviewPopup(${orderDetail.productID})"
                                                   style="color:#28a745; text-decoration:none;">
                                                    Đánh giá⭐
                                                </a>

                                            </td>
                                        </tr>
                                    </table>
                                </div>
                            </c:forEach>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </main>

        <script>
            function openTab(evt, tabName) {
                let i, tabcontent, tablinks;

                // Ẩn tất cả nội dung tab
                tabcontent = document.getElementsByClassName("tab-content");
                for (i = 0; i < tabcontent.length; i++) {
                    tabcontent[i].style.display = "none";
                }

                // Loại bỏ class 'active' khỏi tất cả các nút
                tablinks = document.getElementsByClassName("tab-button");
                for (i = 0; i < tablinks.length; i++) {
                    tablinks[i].style.borderBottom = "3px solid transparent"; // Đặt lại màu viền
                    tablinks[i].style.fontWeight = "normal";
                }

                // Hiển thị nội dung tab hiện tại và đánh dấu nút
                document.getElementById(tabName).style.display = "block";
                evt.currentTarget.style.borderBottom = "3px solid #f7941d"; // Đánh dấu tab đang active
                evt.currentTarget.style.fontWeight = "bold";
            }

            // Đảm bảo tab "Thông tin Cá nhân" luôn được hiển thị khi tải trang
            document.addEventListener('DOMContentLoaded', function () {
                // Tùy chọn: gọi hàm openTab cho tab mặc định nếu cần
                // openTab({currentTarget: document.querySelector('.tab-button.active')}, 'UserInfo');
            });
        </script>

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

        <a href="javascript:void(0)" id="return-to-top" style="display: none;">↑</a>

        <!-- Review Popup -->
        <div id="reviewModal" style="
             display:none;
             position:fixed;
             inset:0;
             background:rgba(0,0,0,0.5);
             z-index:9999;">

            <div style="
                 background:#fff;
                 width:400px;
                 margin:120px auto;
                 padding:20px;
                 border-radius:8px;
                 position:relative;">

                <h3 style="margin-top:0">Đánh giá sản phẩm</h3>

                <form action="ReviewServlet" method="post">
                    <input type="hidden" id="reviewProductID" name="productID">
                    <input type="hidden" name="userID" value="${sessionScope.user.userID}">


                    <label>Số sao:</label>
                    <select name="rating" required style="width:100%; padding:6px">
                        <option value="">-- Chọn --</option>
                        <option value="5">⭐⭐⭐⭐⭐</option>
                        <option value="4">⭐⭐⭐⭐</option>
                        <option value="3">⭐⭐⭐</option>
                        <option value="2">⭐⭐</option>
                        <option value="1">⭐</option>
                    </select>

                    <br><br>

                    <label>Nhận xét:</label>
                    <textarea name="comment" rows="4"
                              style="width:100%; padding:6px"
                              placeholder="Nhận xét của bạn..."
                              required></textarea>

                    <br><br>

                    <div style="text-align:right">
                        <button type="button" onclick="closeReviewPopup()">
                            Hủy
                        </button>
                        <button type="submit"
                                style="background:#f7941d;color:#fff;border:none;padding:6px 12px;">
                            Gửi đánh giá
                        </button>
                    </div>
                </form>

                <span onclick="closeReviewPopup()"
                      style="position:absolute;top:10px;right:14px;cursor:pointer;font-size:20px;">
                    ×
                </span>
            </div>
        </div>
        <!-- Edit User Info Popup -->
        <div id="editUserModal" style="
             display:none;
             position:fixed;
             inset:0;
             background:rgba(0,0,0,0.5);
             z-index:9999;">

            <div style="
                 background:#fff;
                 width:400px;
                 margin:120px auto;
                 padding:20px;
                 border-radius:8px;
                 position:relative;">

                <h3 style="margin-top:0">Chỉnh sửa thông tin</h3>

                <form action="UpdateUserServlet" method="post">
                    <input type="hidden" name="userID" value="${sessionScope.user.userID}">

                    <label>Họ và Tên:</label>
                    <input type="text" name="fullName" required style="width:100%; padding:6px" value="${sessionScope.user.fullName}">
                    <br><br>

                    <label>Email:</label>
                    <input type="email" name="email" required style="width:100%; padding:6px" value="${sessionScope.user.email}">
                    <br><br>

                    <label>Số điện thoại:</label>
                    <input type="text" name="phone" required style="width:100%; padding:6px" value="${sessionScope.user.phone}">
                    <br><br>

                    <div style="text-align:right">
                        <button type="button" onclick="closeEditUserPopup()" style="margin-right:5px;">
                            Hủy
                        </button>
                        <button type="submit" style="background:#f7941d;color:#fff;border:none;padding:6px 12px;">
                            Lưu thay đổi
                        </button>
                    </div>
                </form>

                <span onclick="closeEditUserPopup()" 
                      style="position:absolute;top:10px;right:14px;cursor:pointer;font-size:20px;">
                    ×
                </span>
            </div>
        </div>

    </body>
    <script>
        document.addEventListener("DOMContentLoaded", () => {
            const countEl = document.querySelector('.cart-count');
            if (countEl) {
                const cart = JSON.parse(localStorage.getItem('tta_cart') || '[]');
                const total = cart.reduce((sum, item) => sum + (item.quantity || 0), 0);
                countEl.textContent = `(${total})`;
            }
        });
    </script>
    <script>
        function openReviewPopup(productID) {
            document.getElementById("reviewProductID").value = productID;
            document.getElementById("reviewModal").style.display = "block";
        }

        function closeReviewPopup() {
            document.getElementById("reviewModal").style.display = "none";
        }
    </script>
    <script>
        function openEditUserPopup() {
            document.getElementById("editUserModal").style.display = "block";
        }

        function closeEditUserPopup() {
            document.getElementById("editUserModal").style.display = "none";
        }
    </script>

</html>
