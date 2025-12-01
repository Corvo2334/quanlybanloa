<%-- 
    Document   : CategoryPage
    Created on : 10 Nov 2025, 10:00:05
    Author     : Admin
--%>
.
<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>QNTT Audio - Thiết Bị Âm Thanh</title>

        <link rel="stylesheet" href="${pageContext.request.contextPath}/Css/CategoryPage.css">

        <script src="Script/return-to-top.js" defer></script>
        <script src="Script/menu.js" defer></script>
        <script src="Script/showmore.js" defer></script>
    </head>
    <body>
        <!-- ===== HEADER ===== -->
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
                            <a href="UserInformation.jsp" class="account-link" style="color: white; text-decoration: none;">
                                <img src="icon/taikhoan.jpg" alt="User" width="24" height="24" style="vertical-align: middle;">
                                <span>${sessionScope.user.fullName}</span>
                            </a>
                            <div class="dropdown"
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

        <!-- ===== CATEGORY CONTENT (đã chèn) ===== -->
        <main>
            <section id="categoryPage" data-id="15" data-name="Dàn Karaoke">


                <div class="clr"></div>

                <!-- Owl carousel -->
                <div id="owl-cate" class="owl-cate owl-carousel owl-theme owl-loaded owl-drag">
                    <div class="owl-stage-outer">
                        <div class="owl-stage" style="transform: translate3d(0px, 0px, 0px); transition: all; width: 1203px;">
                            <div class="owl-item active" style="width: 390.667px; margin-right: 10px;">
                                <a href="https://truongthanhaudio.com/dan-karaoke-dt">
                                    <picture>
                                        <source srcset="https://truongthanhaudio.com/upload/image/sale-dan-karaoke-thang-7-19725-452208970-452208970.webp" type="image/webp">
                                        <img src="https://truongthanhaudio.com/upload/original-image/sale-dan-karaoke-thang-7-19725-452208970-452208970.jpg" alt="" width="640" height="280">
                                    </picture>
                                </a>
                            </div>

                            <div class="owl-item active" style="width: 390.667px; margin-right: 10px;">
                                <a href="https://truongthanhaudio.com/dan-karaoke/dt-3alpha12-t900-v8pro-2dks1004new-sigma218-p9luxury-plus4tb-22inch">
                                    <picture>
                                        <source srcset="https://truongthanhaudio.com/upload/image/dt-3alpha12-t900-v8pro-2dks1004new-sigma218-p9luxury-plus4tb-22inch-1410.webp" type="image/webp">
                                        <img src="https://truongthanhaudio.com/upload/original-image/dt-3alpha12-t900-v8pro-2dks1004new-sigma218-p9luxury-plus4tb-22inch-1410.jpg" alt="Bộ dàn Karaoke Biệt Thự Vip DT TT357 thiết kế sang trọng" width="640" height="280">
                                    </picture>
                                </a>
                            </div>

                            <div class="owl-item active" style="width: 390.667px; margin-right: 10px;">
                                <a href="https://truongthanhaudio.com/dan-karaoke/sasion-s600-t10-v8pro-dks1004new-p9limited">
                                    <picture>
                                        <source srcset="https://truongthanhaudio.com/upload/image/sasion-s600-t10-v8pro-dks1004new-p9limited-1410.webp" type="image/webp">
                                        <img src="https://truongthanhaudio.com/upload/original-image/sasion-s600-t10-v8pro-dks1004new-p9limited-1410.jpg" alt="Dàn Karaoke Sasion TT423 phù hợp mọi không gian nội thất" width="640" height="280">
                                    </picture>
                                </a>
                            </div>
                        </div>
                    </div>

                </div>

                <c:if test="${not empty param.keyword}">
                    <p style="margin-top:10px; font-weight:bold;">
                        Kết quả tìm kiếm cho "<c:out value='${param.keyword}'/>":
                    </p>
                </c:if>
                <!-- FILTERS (khối đầu) -->
                <div class="ttaudio-filter dfffx">
                    <div class="filter20">
                        <button class="filter_total">Lọc</button>
                        <div class="container-filter20" style="display: none;">
                            <!-- Hãng -->
                            <div class="filter-item-tt">
                                <div class="filter-item__title_tt jsTitle-tt"><span>Hãng</span></div>
                                <div class="filtershowtt filtershowtt-grid">
                                    <!-- ... (giữ nguyên toàn bộ danh sách logo/brand như bạn gửi) -->
                                    <a href="https://truongthanhaudio.com/dan-karaoke-dt" class="cbtnbox-a cbtnbox-logo">
                                        <picture>
                                            <source srcset="https://truongthanhaudio.com/upload/image/dt-germany-logo-160-40.webp" type="image/webp">
                                            <img class="lazy" src="https://truongthanhaudio.com/upload/original-image/dt-germany-logo-160-40.png" alt="DT-Germany" loading="lazy" width="63" height="25">
                                        </picture>
                                    </a>
                                    <a href="https://truongthanhaudio.com/dan-karaoke-jbl" class="cbtnbox-a cbtnbox-logo">
                                        <picture>
                                            <source srcset="https://truongthanhaudio.com/upload/image/jbl-2-logo-transparent-160-40.webp" type="image/webp">
                                            <img class="lazy" src="https://truongthanhaudio.com/upload/original-image/jbl-2-logo-transparent-160-40.png" alt="JBL" loading="lazy" width="63" height="25">
                                        </picture>
                                    </a>
                                    <!-- (Các brand còn lại giữ nguyên, bỏ qua để rút gọn hiển thị trong câu trả lời) -->
                                </div>
                            </div>

                            <!-- Giá -->
                            <div class="filter-item-tt">
                                <div class="filter-item__title_tt jsTitle-tt"><span>Giá</span></div>
                                <div class="filtershowtt">
                                    <button data-code="price" data-name="Dưới 10 triệu" data-id="20" class="cbtnbox cbtnboxx-p20">Dưới 10 triệu</button>
                                    <button data-code="price" data-name="Từ 10 - 20 triệu" data-id="21" class="cbtnbox cbtnboxx-p21">Từ 10 - 20 triệu</button>
                                    <button data-code="price" data-name="Từ 20 - 30 triệu" data-id="22" class="cbtnbox cbtnboxx-p22">Từ 20 - 30 triệu</button>
                                    <button data-code="price" data-name="Từ 30 - 40 triệu" data-id="23" class="cbtnbox cbtnboxx-p23">Từ 30 - 40 triệu</button>
                                    <button data-code="price" data-name="Từ 40 - 50 triệu" data-id="24" class="cbtnbox cbtnboxx-p24">Từ 40 - 50 triệu</button>
                                    <button data-code="price" data-name="Từ 50 - 60 triệu" data-id="25" class="cbtnbox cbtnboxx-p25">Từ 50 - 60 triệu</button>
                                    <button data-code="price" data-name="Từ 60 - 70 triệu" data-id="26" class="cbtnbox cbtnboxx-p26">Từ 60 - 70 triệu</button>
                                    <button data-code="price" data-name="Trên 70 triệu" data-id="27" class="cbtnbox cbtnboxx-p27">Trên 70 triệu</button>
                                </div>
                            </div>

                        </div>
                    </div>
                </div>




                <!-- SORT -->
                <div class="box-sort">

                    <div class="box-checkbox">
                        <button class="c-checkitem giamgia" data-check="giamgia"><i class="icontt-checkbox"></i>Giảm giá</button>
                        <button class="c-checkitem tragop" data-check="tragop"><i class="icontt-checkbox"></i>Góp 0%</button>
                        <a href="https://truongthanhaudio.com/blogs/thanh-ly-dan-karaoke-gia-dinh-gia-cuc-re" class="c-checkitem1"><i class="icontt-checkbox"></i>Bộ dàn Thanh lý</a>
                    </div>
                    <div class="fr sort">
                        <span class="criteria">Xếp theo: Bán chạy</span>
                        <div>
                            <button class="banchay active_ex" data-p="">Bán chạy</button>
                            <button class="asc" data-p="asc">Giá từ thấp đến cao</button>
                            <button class="desc" data-p="desc">Giá từ cao đến thấp</button>
                        </div>
                    </div>
                </div>


                <!-- PRODUCT GRID -->
                <div class="homeproduct" >
                    <c:forEach var="p" items="${products}">
                        <div class="itemproduct">
                            <a href="${pageContext.request.contextPath}/ProductDetailServlet?id=${p.id}">
                                <picture>
                                    <img src="images/${p.id}.jpg" alt="${p.name}">
                                </picture>
                            </a>

                            <div class="destk">
                                <h3>
                                    <a href="${pageContext.request.contextPath}/ProductDetailServlet?id=${p.id}">
                                        ${p.name}
                                    </a>
                                </h3>

                                <p class="ratingresult">
                                    <c:choose>
                                        <c:when test="${p.reviewCount > 0}">
                                            <%-- BƯỚC 1: LÀM TRÒN SỐ SAO GẦN NHẤT (Khắc phục lỗi JSTL cũ) --%>
                                            <c:set var="roundedRating" value="${p.averageRating + 0.5}"/> 
                                            <fmt:formatNumber 
                                                value="${roundedRating}" 
                                                maxFractionDigits="0" 
                                                var="roundedRating" 
                                                type="number" 
                                                />

                                            <%-- BƯỚC 2: VẼ SAO VÀ TÍCH HỢP INLINE CSS --%>
                                            <c:forEach begin="1" end="5" var="i">
                                                <c:choose>
                                                    <c:when test="${i <= roundedRating}">
                                                        <span style="font-size: 20px; color: #FFC107; font-weight: bold;">★</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span style="font-size: 20px; color: #ccc; font-weight: bold;">☆</span>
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



                <!-- WATCHED -->






                <!-- BREADCRUMB JSON-LD -->
                <script type="application/ld+json">
                    {
                    "@context": "https://schema.org",
                    "@type": "BreadcrumbList",
                    "itemListElement": [{
                    "@type": "ListItem",
                    "position": 1,
                    "name": "Âm thanh karaoke",
                    "item": "https://truongthanhaudio.com/am-thanh-karaoke"
                    },{
                    "@type": "ListItem",
                    "position": 2,
                    "name": "Dàn Karaoke",
                    "item": "https://truongthanhaudio.com/dan-karaoke"
                    }]
                    }
                </script>
            </section>
        </main>

        <!-- ===== FOOTER ===== -->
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
</html>
