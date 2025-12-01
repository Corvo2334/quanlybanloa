/* 
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/JavaScript.js to edit this template
 */

// Script/showmore.js
document.addEventListener('DOMContentLoaded', () => {
  const productList = document.getElementById('productList');
  const showMoreBtn = document.getElementById('showMoreBtn');

  if (!productList || !showMoreBtn) return;

  showMoreBtn.addEventListener('click', () => {
    const expanded = productList.classList.toggle('expand');
    showMoreBtn.textContent = expanded ? 'Thu gọn' : 'Xem tất cả sản phẩm';
  });
});

