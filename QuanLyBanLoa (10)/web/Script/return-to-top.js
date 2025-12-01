/* 
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/JavaScript.js to edit this template
 */
// Kiểm tra và hiển thị nút "Trở về đầu trang"
window.onscroll = function () {
    const btn = document.getElementById("backToTop");
    if (btn) {
        if (document.body.scrollTop > 300 || document.documentElement.scrollTop > 300) {
            btn.style.display = "block";
        } else {
            btn.style.display = "none";
        }
    }
};
document.getElementById("backToTop")?.addEventListener("click", () => {
    window.scrollTo({top: 0, behavior: 'smooth'});
});
function scrollFunction() {
    var returnToTop = document.getElementById("return-to-top");
    if (document.body.scrollTop > 100 || document.documentElement.scrollTop > 100) {
        returnToTop.style.display = "block";
    } else {
        returnToTop.style.display = "none";
    }
}

// Chức năng cuộn lên đầu trang
document.getElementById("return-to-top").addEventListener("click", function () {
    window.scroll({
        top: 0,
        behavior: 'smooth'
    });
});

