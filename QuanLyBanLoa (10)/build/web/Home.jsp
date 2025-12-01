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
        <script src="Script/showmore.js" defer></script>\
        <style>
            footer .infofooter .colfooter ul li {
                white-space: nowrap !important;
            }
        </style>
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

        <main>
            <section class="section-top">
                <div class="main-content">
                    <div class="home-slider big-campaign">
                        <div class="slider-banner owl-carousel">
                            <a href="#"><img src="images/filter/posterchinh2.png" alt="Slide 1"></a>
                            <a href="#"><img src="images/filter/p2.png" alt="Slide 2"></a>
                            <a href="#"><img src="images/filter/p3.png" alt="Slide 3"></a>
                        </div>
                    </div>

                    <div class="righthome">
                        <div class="item_nbt">
                            <a href="#">
                                <img src="images/filter/poster01chinh.webp" alt="Banner Khuyến mãi 1">
                            </a>
                        </div>
                        <div class="item_nbt">
                            <a href="#">
                                <img src="images/filter/posterphu02.png" alt="Banner Khuyến mãi 2">
                            </a>
                        </div>
                    </div>
                </div>
            </section>

            <section class="cate_home">
                <a href="http://localhost:8080/QuanLyBanLoa/CategoryServlet?keyword=Karaoke">
                    <img src="images/filter/LoaKaraoke.webp" alt="Icon Dàn Karaoke">
                    <span> Karaoke</span>
                </a>
                <a href="http://localhost:8080/QuanLyBanLoa/CategoryServlet?keyword=Loa">
                    <img src="images/filter/ig_Loahoitruong.webp" alt="Icon Loa">
                    <span>Loa các loại</span>
                </a>
                <a href="http://localhost:8080/QuanLyBanLoa/CategoryServlet?keyword=Micro">
                    <img src="images/filter/ig_MicroKhongDay.webp" alt="Icon Micro">
                    <span>Micro không dây</span>
                </a>
                <a href="http://localhost:8080/QuanLyBanLoa/CategoryServlet?keyword=Ampli">
                    <img src="images/filter/ig_AmplyKaraoke.webp" alt="Icon Amply">
                    <span>Amply</span>
                </a>
                <a href="#">
                    <img src="images/filter/ig_CucDay.webp" alt="Icon Cục Đẩy">
                    <span>Cục Đẩy</span>
                </a>
                <a href="http://localhost:8080/QuanLyBanLoa/CategoryServlet?keyword=Vang+Số">
                    <img src="images/filter/ig_Vangso.webp" alt="Icon Vang Số">
                    <span>Vang Số</span>
                </a>
                <a href="http://localhost:8080/QuanLyBanLoa/CategoryServlet?keyword=Phụ+Kiện">
                    <img src="images/filter/ig_phukien.webp" alt="Icon Phụ Kiện">
                    <span>Phụ Kiện</span>
                </a>

            </section>
            <section class="home-section-product">
                <div class="navigat">
                    <h2><a href="#">Sản Phẩm Nổi Bật</a></h2>
                    <div>
                        <a href="#">Dàn Karaoke</a>
                        <a href="#">Loa</a>
                        <a href="#">Amply</a>
                    </div>
                </div>                

                <div class="homeproduct" id="productList">
                    <c:forEach var="p" items="${products}">
                        <div class="itemproduct">
                            <picture>
                                <a href="${pageContext.request.contextPath}/ProductDetailServlet?id=${p.id}">

                                    <img src="images/${p.id}.jpg" alt="${p.name}">
                                    </picture>

                                    <div class="destk">
                                        <h3><a href="#">${p.name}</a></h3>

                                        <p class="ratingresult">
                                            <c:choose>
                                                <c:when test="${p.reviewCount > 0}">
                                                    <!-- Vẽ sao vàng tương ứng trung bình rating -->
                                                    <c:set var="roundedRating" value="${p.averageRating}" />
                                                    <c:forEach begin="1" end="5" var="i">
                                                        <c:choose>
                                                            <c:when test="${i <= roundedRating}">
                                                                <span class="ent-icontt-ystar">★</span>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <span class="ent-icontt-gstar">☆</span>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </c:forEach>
                                                    (${p.reviewCount} đánh giá)
                                                </c:when>
                                                <c:otherwise>
                                                    <span>Chưa có đánh giá</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </p>

                                        <div class="price">
                                            <strong>
                                                <fmt:formatNumber value="${p.price}" type="number" groupingUsed="true" /> VNĐ
                                            </strong>
                                            <c:if test="${p.oldPrice > 0}">
                                                <span class="oldprice">
                                                    <fmt:formatNumber value="${p.oldPrice}" type="number" groupingUsed="true" /> VNĐ
                                                </span>
                                            </c:if>
                                        </div>
                                    </div>
                                    </div>
                                </c:forEach>
                                </div>



                                <div class="showmore-wrap">
                                    <button id="showMoreBtn" class="btn-showmore">Xem tất cả sản phẩm</button>
                                </div>
                                </section>

                                <section class="home-section-product">
                                    <div class="navigat">
                                        <h2><a href="#"> ĐẠI HẠ GIÁ </a></h2>
                                        <div>

                                        </div>
                                    </div>

                                    <div class="homeproduct" id="productList">
                                        <c:forEach var="p" items="${products}">
                                            <div class="itemproduct">
                                                <span class="otpion_5">🔥 HOT</span>
                                                <span class="otpion_1">-15%</span>  
                                                <picture>
                                                    <a href="${pageContext.request.contextPath}/ProductDetailServlet?id=${p.id}">
                                                        <img src="images/${p.id}.jpg" alt="${p.name}">
                                                        </picture>

                                                        <div class="destk">
                                                            <h3><a href="#">${p.name}</a></h3>

                                                            <p class="ratingresult">
                                                                <c:choose>
                                                                    <c:when test="${p.reviewCount > 0}">
                                                                        <!-- Vẽ sao vàng tương ứng trung bình rating -->
                                                                        <c:set var="roundedRating" value="${p.averageRating}" />
                                                                        <c:forEach begin="1" end="5" var="i">
                                                                            <c:choose>
                                                                                <c:when test="${i <= roundedRating}">
                                                                                    <span class="ent-icontt-ystar">★</span>
                                                                                </c:when>
                                                                                <c:otherwise>
                                                                                    <span class="ent-icontt-gstar">☆</span>
                                                                                </c:otherwise>
                                                                            </c:choose>
                                                                        </c:forEach>
                                                                        (${p.reviewCount} đánh giá)
                                                                    </c:when>
                                                                    <c:otherwise>
                                                                        <span>Chưa có đánh giá</span>
                                                                    </c:otherwise>
                                                                </c:choose>
                                                            </p>

                                                            <div class="price">
                                                                <strong>
                                                                    <fmt:formatNumber value="${p.price}" type="number" groupingUsed="true" /> VNĐ
                                                                </strong>
                                                                <c:if test="${p.oldPrice > 0}">
                                                                    <span class="oldprice">
                                                                        <fmt:formatNumber value="${p.oldPrice}" type="number" groupingUsed="true" /> VNĐ
                                                                    </span>
                                                                </c:if>
                                                            </div>
                                                        </div>
                                                        </div>
                                                    </c:forEach>
                                                    </div>



                                                    </section>





                                                    <section class="homenews-section">
                                                        <div class="navigat" style="margin-top: 20px; border-radius: 12px 12px 0 0;">
                                                            <h2><a href="#">Tin Tức & Kinh Nghiệm Hay</a></h2>
                                                            <a href="#">Xem tất cả</a>
                                                        </div>

                                                        <!-- THAY block tt-flex bằng block dưới (đã thêm 2 bài + set grid 2 cột) -->
                                                        <div class="tt-flex"
                                                             style="max-width:1200px;margin:0 auto 15px;padding:20px;background:#fff;
                                                             border-radius:0 0 12px 12px;border:1px solid #eee;
                                                             display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:16px;">

                                                            <!-- Bài 1 -->
                                                            <div class="article-more" style="display:flex;gap:12px;padding:12px;border:1px solid #f0f0f0;border-radius:10px;">
                                                                <div class="leftcat" style="flex:0 0 120px;height:90px;overflow:hidden;border-radius:8px;">
                                                                    <img src="images/news-1.jpg" alt="Bài viết 1" style="width:100%;height:100%;object-fit:cover;">
                                                                </div>
                                                                <div class="rightcat">
                                                                    <p class="df" style="margin:0 0 6px;font-weight:700;">
                                                                        <a href="https://vintechvietnam.com/lua-chon-amply-phu-hop-cho-loa-am-tran/" 
                                                                           target="_blank" 
                                                                           style="text-decoration:none; color:#000;">
                                                                            Cách chọn Amply cho Loa Karaoke chuẩn nhất
                                                                        </a>
                                                                    </p>
                                                                    <p class="mtf" style="margin:0;color:#555;">
                                                                        Nếu bạn đang băn khoăn về cách phối ghép Amply và Loa sao cho phù hợp...
                                                                    </p>
                                                                </div>

                                                            </div>

                                                            <!-- Bài 2 -->
                                                            <div class="article-more" style="display:flex;gap:12px;padding:12px;border:1px solid #f0f0f0;border-radius:10px;">
                                                                <div class="leftcat" style="flex:0 0 120px;height:90px;overflow:hidden;border-radius:8px;">
                                                                    <img src="images/news-2.jpg" alt="Bài viết 2" style="width:100%;height:100%;object-fit:cover;">
                                                                </div>
                                                                <div class="rightcat">
                                                                    <p class="df" style="margin:0 0 6px;font-weight:700;">
                                                                        <a href="https://namlongtelecom.vn/top-5-micro-mo-rong-dang-mua-nhat/"
                                                                           target="_blank"
                                                                           style="text-decoration:none; color:#000;">
                                                                            Top 5 Micro không dây đáng mua nhất 2025
                                                                        </a>
                                                                    </p>
                                                                    <p class="mtf" style="margin:0;color:#555;">
                                                                        Đánh giá chi tiết các dòng micro không dây được ưa chuộng hiện nay...
                                                                    </p>
                                                                </div>
                                                            </div>

                                                            <!-- Bài 3 (thêm) -->
                                                            <div class="article-more" style="display:flex;gap:12px;padding:12px;border:1px solid #f0f0f0;border-radius:10px;">
                                                                <div class="leftcat" style="flex:0 0 120px;height:90px;overflow:hidden;border-radius:8px;">
                                                                    <img src="images/news-3.jpg" alt="Bài viết 3" style="width:100%;height:100%;object-fit:cover;">
                                                                </div>
                                                                <div class="rightcat">
                                                                    <p class="df" style="margin:0 0 6px;font-weight:700;">
                                                                        <a href="https://thienvu.com.vn/top-20-mau-thiet-ke-phong-karaoke-gia-dinh-ma-ban-can-biet"
                                                                           target="_blank"
                                                                           style="text-decoration:none; color:#000;">
                                                                            Mẹo set up phòng karaoke gia đình
                                                                        </a>
                                                                    </p>
                                                                    <p class="mtf" style="margin:0;color:#555;">
                                                                        Một vài tip tối ưu âm học và thẩm mỹ phòng karaoke tại nhà...
                                                                    </p>
                                                                </div>
                                                            </div>

                                                            <!-- Bài 4 (thêm) -->
                                                            <div class="article-more" style="display:flex;gap:12px;padding:12px;border:1px solid #f0f0f0;border-radius:10px;">
                                                                <div class="leftcat" style="flex:0 0 120px;height:90px;overflow:hidden;border-radius:8px;">
                                                                    <img src="images/news-4.jpg" alt="Bài viết 4" style="width:100%;height:100%;object-fit:cover;">
                                                                </div>
                                                                <div class="rightcat">
                                                                    <p class="df" style="margin:0 0 6px;font-weight:700;">
                                                                        <a href="https://baochauelec.com/nen-dung-vang-so-hay-ban-mixer-cho-dan-karaoke"
                                                                           target="_blank"
                                                                           style="text-decoration:none; color:#000;">
                                                                            Có nên dùng mixer cho dàn karaoke?
                                                                        </a>
                                                                    </p>
                                                                    <p class="mtf" style="margin:0;color:#555;">
                                                                        Mixer mang lại điều gì và khi nào bạn thực sự cần đến nó?
                                                                    </p>
                                                                </div>
                                                            </div>

                                                        </div>
                                                    </section>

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

                                                    <a href="javascript:void(0)" id="return-to-top" style="display: none;">↑</a>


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

                                                    </html>
