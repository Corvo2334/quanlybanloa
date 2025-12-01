<%-- 
    Document   : productInformation
    Created on : 3 Nov 2025, 08:20:27
    Author     : Admin
--%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="Model.Product,Dao.ProductDAO" %>
<%
    String idStr = request.getParameter("id");
    Product product = null;

    if (idStr != null) {
        try {
            int id = Integer.parseInt(idStr);
            ProductDAO dao = new ProductDAO();
            product = dao.getProductById(id);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
%>


<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Sản phẩm ${product.name}</title>

        <!-- CSS -->
        <link rel="stylesheet" href="Css/header.css">
        <link rel="stylesheet" href="Css/productInformation.css"><!-- CSS riêng cho trang sản phẩm -->

        <!-- JS -->
        <!--        <script src="Script/return-to-top.js" defer></script>-->
        <script src="Script/menu.js" defer></script>
        <script src="Script/showmore.js" defer></script>
        <!--        <script src="Script/productInformation.js" defer></script>-->

    </head>
    <body>
        <!-- ====== HEADER (giữ nguyên của bạn) ====== -->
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
                        <p>Địa chỉ 1: QNTT Building, Đường Lĩnh Nam</p>
                        <p>Điện thoại: 0123.456.789</p>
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
                <a href="shoppingCart.jsp" class="cart-link" aria-label="Giỏ hàng">
                    <span class="icontt-cart" aria-hidden="true"></span>
                    <span class="cart-text">Giỏ hàng</span>
                    <span class="cart-count">(0)</span>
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
                            <a href="#" class="account-link" style="color: white; text-decoration: none;">
                                <img src="icon/taikhoan.jpg" alt="User" width="24" height="24" style="vertical-align: middle;">
                                <span>${sessionScope.user.fullName}</span>
                            </a>
                            <div class="dropdown" style="display:none; position:absolute; background:#fff; color:#333; border-radius:6px; padding:10px; top:30px; left:0;">
                                <a href="UserInfo.jsp">Thông tin cá nhân</a><br>
                                <a href="OrderHistory.jsp">Đơn hàng đã mua</a><br>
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
                <nav class="head_menu" aria-label="Danh mục chính">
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
            <style>
                .media-main {
                    width: 100%;
                    max-width: 600px;
                    margin: 0 auto;
                }
                .slider-banner .owl-item {
                    display: flex;
                    justify-content: center;
                }
                .slider-banner img {
                    width: 100%;
                    height: auto;
                    border-radius: 10px;
                }
            </style>

        </header>

        <!-- ====== MAIN CONTENT ====== -->
        <main class="container product-page">
            <!-- Breadcrumb -->
            <nav class="breadcrumb" aria-label="breadcrumb">
                <a href="/">Thiết bị âm thanh</a> <span>›</span>
                <a href="/am-thanh-karaoke">Âm thanh karaoke</a> <span>›</span>
                <a href="/vang-so">Vang Số</a>
            </nav>

            <!-- Title -->
            <h2>Thông số kỹ thuật ${product.name}</h2>

            <!-- Grid -->
            <section class="product-grid">
                <!-- Left -->
                <div class="product-media">
                    <script>
                            $(document).ready(function () {
                                $(".slider-banner").owlCarousel({
                                    items: 1, // 🔥 chỉ hiển thị 1 ảnh/lần
                                    loop: true,
                                    autoplay: true,
                                    autoplayTimeout: 1500,
                                    autoplayHoverPause: true,
                                    nav: true,
                                    dots: true,
                                    margin: 0, // không chừa khoảng giữa
                                    center: false          // không căn giữa nhiều ảnh
                                });
                            });
                    </script>

                    <div class="media-main">
                        <div class="slider-banner owl-carousel">
                            <c:forEach var="i" begin="1" end="4">
                                <a href="#">
                                    <img src="${pageContext.request.contextPath}/images/spec/spec${product.id}_${i}.jpg" 
                                         alt="${product.name}"
                                         onerror="this.src='${pageContext.request.contextPath}/images/no-image.jpg'">
                                </a>
                            </c:forEach>
                        </div>
                    </div>


                    <!-- Bài viết đánh giá - ĐỘNG 100% -->
                    <article class="product-article">
                        <h2>Bài viết đánh giá ${product.name}</h2>

                        <c:if test="${not empty product.detailContent}">
                            ${product.detailContent}  <!-- IN NGUYÊN HTML TỪ DB RA -->
                        </c:if>

                        <c:if test="${empty product.detailContent}">
                            <p style="text-align:center; color:#999; padding:50px 0; font-style:italic;">
                                Chưa có bài viết chi tiết cho sản phẩm này.
                            </p>
                        </c:if>
                    </article>
                </div>

                <!-- Right -->
                <aside class="buy-box">
                    <div class="price-line">
                        <strong class="price-sale">
                            <fmt:formatNumber value="${product.price}" type="number" groupingUsed="true"/>₫
                        </strong>
                        <span class="price-origin">
                            <fmt:formatNumber value="${product.oldPrice}" type="number" groupingUsed="true"/>₫
                        </span>
                        <c:if test="${product.oldPrice > product.price}">
                            <c:set var="discount" value="${(product.oldPrice - product.price) / product.oldPrice * 100}" />
                            <span class="price-off">
                                -<fmt:formatNumber value="${discount}" maxFractionDigits="0"/>%
                            </span>
                        </c:if>
                    </div>

                    <p class="promo-note">Giá &amp; khuyến mãi dự kiến áp dụng đến <b>23:00 15/11</b></p>

                    <ul class="promo-list">
                        <li><b class="hl">Tặng 2 tỷ VNĐ</b> nếu phát hiện hàng giả/hàng nhái.</li>
                        <li><b>Bảo hành 2 năm</b>, <b>1 đổi 1</b> trong 30 ngày.</li>
                        <li>Giao hàng <b>miễn phí</b>, kiểm hàng trước khi thanh toán.</li>
                        <li>Hỗ trợ <b>trả góp 0%</b> – duyệt hồ sơ nhanh.</li>
                    </ul>

                    <form class="buy-form" onsubmit="return false;">
                        <input type="hidden" name="id" value="<%= product.getId()%>">
                        <input type="hidden" name="name" value="<%= product.getName()%>">

                        <!-- Giá gốc -->
                        <input type="hidden" name="price" value="<%= product.getOldPrice()%>">

                        <!-- Giá khuyến mãi -->
                        <input type="hidden" name="sale_price" value="<%= product.getPrice()%>">

                        <input type="hidden" name="img" value="${pageContext.request.contextPath}/images/spec<%= product.getId()%>.jpg">

                        <div class="qty-row">
                            <label for="qty">Số lượng:</label>
                            <div class="qty-wrap">
                                <button type="button" id="qty-minus" aria-label="Giảm">−</button>
                                <input id="qty" type="number" value="1" min="1">
                                <button type="button" id="qty-plus" aria-label="Tăng">+</button>
                            </div>
                        </div>

                        <div class="btn-group">
                            <button type="button" id="btn-add-to-cart" class="btn-addcart">
                                Thêm vào giỏ hàng
                            </button>
                            <button type="button" id="btn-buy-now" class="btn-buynow">
                                MUA NGAY
                            </button>
                        </div>
                    </form>


                    <p class="callorder">Gọi đặt mua
                        <a href="https://web.facebook.com/nqt.pinos">0342.906.663</a> – <a href="https://web.facebook.com/nguyen.trung.955226">0332.923.825</a> (08:00–19:00)
                    </p>
                </aside>

            </section>


            <!-- Thông số kỹ thuật - ĐỘNG 100% -->
            <section class="product-specs">
                <h2>Thông số kỹ thuật ${product.name}</h2>
                <div class="specs-wrap">
                    <table class="specs-table">
                        <tbody>
                            <c:forEach var="s" items="${specs}">
                                <tr>
                                    <td>${s.specName}</td>
                                    <td>${s.specValue}</td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </section>


            <!-- Hiển thị số sao trung bình + số lượng đánh giá -->
            <div class="rating-summary">
                <span class="avg-rating">
                    ${product.averageRating > 0 ? String.format("%.1f", product.averageRating) : '0.0'} ⭐
                </span>
                <span class="review-count">(${product.reviewCount} đánh giá)</span>
            </div>

            <!-- Danh sách đánh giá -->
            <section class="product-reviews">
                <h2>Đánh giá &amp; nhận xét</h2>
                <div class="reviews-grid">
                    <c:forEach var="rv" items="${reviews}">
                        <div class="review-card">
                            <!-- Dùng đúng tên getter của bố -->
                            <p class="rv-name">${rv.userID}</p>

                            <p class="rv-badge">
                                <!-- Bố dùng isIsPurchased() nên phải viết thế này -->
                                <c:if test="${rv.isPurchased}">Đã mua tại QNTT.com</c:if>
                                </p>

                                <p class="rv-star">
                                <c:forEach begin="1" end="${rv.rating}">⭐</c:forEach>
                                – ${rv.comment}
                            </p>

                            <small class="rv-date">${rv.reviewDate}</small>
                        </div>
                    </c:forEach>
                </div>

                <c:if test="${empty reviews}">
                    <p style="text-align:center; color:#999; padding:40px 0; font-size:15px;">
                        Chưa có đánh giá nào. Hãy là người đầu tiên nhận xét!
                    </p>
                </c:if>
            </section>

            <!-- Related -->
            <section class="product-related">
                <h2>Xem thêm sản phẩm khác</h2>
                <div class="related-grid">
                    <a href="/vang-so/jbl-vx9" class="rel-item">
                        <img src="https://truongthanhaudio.com/upload/image/vang-so-jbl-vx9-truong-thanh-audio-6325-1.webp" alt="Vang số JBL VX9">
                        <div class="rel-info">
                            <h3>Vang số JBL VX9</h3>
                            <div class="rel-price"><strong>11.920.000₫</strong> <span>14.900.000₫</span></div>
                        </div>
                    </a>
                    <a href="/vang-so/cavs-x900" class="rel-item">
                        <img src="https://truongthanhaudio.com/upload/image/vang-so-cavs-x900-truong-thanh-audio-13125.webp" alt="CAVS X900">
                        <div class="rel-info">
                            <h3>Vang số CAVS X900</h3>
                            <div class="rel-price"><strong>10.900.000₫</strong></div>
                        </div>
                    </a>
                    <a href="/vang-so/vatasa-v8-pro" class="rel-item">
                        <img src="https://truongthanhaudio.com/upload/image/1x1-vatasa-v8-pro-trUOng-thAnh-audio.webp" alt="Vatasa V8 Pro">
                        <div class="rel-info">
                            <h3>Vatasa V8 Pro</h3>
                            <div class="rel-price"><strong>10.450.000₫</strong> <span>13.000.000₫</span></div>
                        </div>
                    </a>
                    <a href="/vang-so/vatasa-kx300" class="rel-item">
                        <img src="https://truongthanhaudio.com/upload/image/vatasa-kx300-trUOng-thAnh-audio-191124.webp" alt="Vatasa KX300">
                        <div class="rel-info">
                            <h3>Vatasa KX300 (New 2024)</h3>
                            <div class="rel-price"><strong>6.050.000₫</strong> <span>8.500.000₫</span></div>
                        </div>
                    </a>
                    <a href="/vang-so/jbl-vx8" class="rel-item">
                        <img src="https://truongthanhaudio.com/upload/image/vang-so-jbl-vx8-36.webp" alt="JBL VX8 New 2024">
                        <div class="rel-info">
                            <h3>JBL VX8 (New 2024)</h3>
                            <div class="rel-price"><strong>10.800.000₫</strong> <span>12.000.000₫</span></div>
                        </div>
                    </a>
                </div>

                <div class="related-more">
                    <a href="/vang-so" class="btn-outline">Xem thêm Vang Số</a>
                </div>
            </section>
        </main>

        
        <button id="backToTop" style="display:none; position:fixed; bottom:20px; right:20px; z-index:999; background:#e67e22; color:white; border:none; width:50px; height:50px; border-radius:50%; font-size:24px; cursor:pointer;">↑</button>

        <script>
            document.addEventListener('DOMContentLoaded', () => {
                const qtyInput = document.getElementById('qty');
                const minusBtn = document.getElementById('qty-minus');
                const plusBtn = document.getElementById('qty-plus');
                const addBtn = document.getElementById('btn-add-to-cart');
                const buyBtn = document.getElementById('btn-buy-now');
                const form = document.querySelector('.buy-form');
                const CART_KEY = 'tta_cart';

                // Tăng giảm số lượng
                minusBtn.onclick = () => {
                    if (parseInt(qtyInput.value) > 1)
                        qtyInput.value = parseInt(qtyInput.value) - 1;
                };
                plusBtn.onclick = () => {
                    qtyInput.value = parseInt(qtyInput.value) + 1;
                };

                /* ================= GET PRODUCT & FIX IMAGE PATH ================= */

                // Hàm lấy thông tin sản phẩm và sửa lỗi đường dẫn ảnh
                const getProduct = () => {
                    let rawImg = form.querySelector('input[name="img"]').value || '';
                    let correctedImg = '/QuanLyBanLoa/images/no-image.jpg'; // Mặc định là ảnh no-image

                    // Chỉ xử lý nếu có đường dẫn ảnh từ form
                    if (rawImg && rawImg.includes('images/')) {
                        // 1. Loại bỏ phần thừa (ví dụ: ':1')
                        let baseFileName = rawImg.split(':')[0]; // Ví dụ: images/spec3.jpg

                        // 2. Thay thế tên file (ví dụ: spec3.jpg -> spec3_1.jpg)
                        let renamedFile = baseFileName.replace('.jpg', '_1.jpg'); // Ví dụ: images/spec3_1.jpg

                        // 3. Chuẩn hóa đường dẫn: Đảm bảo có 'spec/' sau 'images/'
                        // Dùng biểu thức chính quy để thêm 'spec/' vào giữa 'images/' và tên file.
                        // Output mong muốn: images/spec/spec3_1.jpg
                        correctedImg = renamedFile.replace(/images\//, 'images/spec/');

                        // Xử lý lại nếu đường dẫn gốc đã có 'spec/' nhưng bị lỗi định dạng
                        // Ví dụ: nếu nó đã là 'images/spec/spec3.jpg:1', thì kết quả là 'images/spec/spec/spec3_1.jpg'
                        correctedImg = correctedImg.replace(/images\/spec\/spec\//, 'images/spec/');
                    }

                    return {
                        id: form.querySelector('input[name="id"]').value,
                        name: form.querySelector('input[name="name"]').value,
                        price: Number(form.querySelector('input[name="price"]').value) || 0,
                        sale_price: Number(form.querySelector('input[name="sale_price"]').value) || 0,

                        // ✅ Gán đường dẫn đã được xử lý
                        img: correctedImg,

                        quantity: Number(qtyInput.value)
                    };
                };

                const saveCart = (cart) => localStorage.setItem(CART_KEY, JSON.stringify(cart));

                // Cập nhật số lượng hiển thị ở header
                const updateCartCount = () => {
                    const cart = JSON.parse(localStorage.getItem(CART_KEY) || '[]');
                    const total = cart.reduce((sum, item) => sum + (item.quantity || 0), 0);
                    const countEl = document.querySelector('.cart-count');
                    if (countEl)
                        countEl.textContent = `(${total})`;
                };

                /* ================= ACTION ================= */

                // Thêm vào giỏ
                addBtn.onclick = () => {
                    const product = getProduct();
                    let cart = JSON.parse(localStorage.getItem(CART_KEY) || '[]');
                    const existing = cart.find(item => item.id === product.id);
                    if (existing) {
                        existing.quantity += product.quantity;
                    } else {
                        cart.push(product);
                    }
                    saveCart(cart);
                    updateCartCount();
                    alert(`✅ Đã thêm "${product.name}" vào giỏ hàng!`);
                };

                // Mua ngay → thêm vào giỏ và chuyển đến trang giỏ
                buyBtn.onclick = () => {
                    addBtn.click();
                    window.location.href = 'shoppingCart.jsp';
                };

                // Khởi động
                updateCartCount();
            });
        </script>

    </body>
</html>

