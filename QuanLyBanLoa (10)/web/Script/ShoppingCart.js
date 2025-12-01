// Script/ShoppingCart.js
document.addEventListener("DOMContentLoaded", () => {
    const CART_KEY = 'tta_cart';

    const listContainer = document.getElementById('cart-items');
    const totalPriceEl = document.getElementById('total-price');
    const totalSaleEl = document.getElementById('total-sale');
    const totalPayEl = document.getElementById('total-pay');

    const hiddenTotalPrice = document.getElementById('hidden-total-price');
    const hiddenTotalSale = document.getElementById('hidden-total-sale');
    const hiddenTotalPay   = document.getElementById('hidden-total-pay');
    const hiddenCartData   = document.getElementById('hidden-cart-data');

if (!listContainer) {
    console.warn("Cart page: #cart-items not found");
}

    /* ================= UTIL ================= */

    const formatMoney = (num) =>
        (Number(num) || 0).toLocaleString('vi-VN') + '₫';

    const parseMoney = (val) =>
        Number(String(val).replace(/[^\d.]/g, '')) || 0;

    const getCart = () => {
        try {
            return JSON.parse(localStorage.getItem(CART_KEY) || '[]');
        } catch {
            return [];
        }
    };

    const saveCart = (cart) =>
        localStorage.setItem(CART_KEY, JSON.stringify(cart));

    /* ================= RENDER ================= */

    const render = () => {
        const cart = getCart();

        // header count
        const headerCount = document.querySelector('.cart-count');
        const totalQty = cart.reduce((s, i) => s + (i.quantity || 0), 0);
        if (headerCount) headerCount.textContent = `(${totalQty})`;

        if (!cart.length) {
            listContainer.innerHTML =
                '<p style="text-align:center;padding:60px 0;color:#999;font-size:18px;">🛍 Giỏ hàng trống!</p>';

            if (totalPriceEl) totalPriceEl.textContent = '0₫';
            if (totalSaleEl) totalSaleEl.textContent = '0₫';
            if (totalPayEl)   totalPayEl.textContent = '0₫';

            if (hiddenTotalPrice) hiddenTotalPrice.value = 0;
            if (hiddenTotalSale)  hiddenTotalSale.value = 0;
            if (hiddenTotalPay)   hiddenTotalPay.value = 0;

            // ✅ cực kỳ quan trọng
            if (hiddenCartData) hiddenCartData.value = '';

            return;
        }

        let totalPrice = 0;
        let totalSave  = 0;

        listContainer.innerHTML = cart.map(item => {
            const price = parseMoney(item.price);
            const sale  = item.sale_price !== undefined
                ? parseMoney(item.sale_price)
                : price;

            const qty = Number(item.quantity) || 1;

            totalPrice += price * qty;
            totalSave  += (price - sale) * qty;

            let img = item.img;
            if (!img || img === 'null') img = 'images/no-image.jpg';

            return `
            <li class="list_item" data-id="${item.id}">
                <div class="colimg">
                    <a href="ProductDetailServlet?id=${item.id}">
                        <img src="${img}" width="80" height="80"
                             onerror="this.onerror=null;this.src='images/no-image.jpg';">
                    </a>
                    <a href="#" onclick="removeItem('${item.id}');return false;" class="delete">Xóa</a>
                </div>
                <div class="colinfo">
                    <strong>${formatMoney(sale)}</strong>
                    <a href="ProductDetailServlet?id=${item.id}">${item.name || ''}</a>
                    <div>
                        Giá gốc: <del>${formatMoney(price)}</del>
                        | Tiết kiệm: <strong>${formatMoney(price - sale)}</strong>
                    </div>
                    <div class="choosenumber">
                        <button onclick="changeQty('${item.id}',-1)">−</button>
                        <input type="text" value="${qty}" readonly>
                        <button onclick="changeQty('${item.id}',1)">+</button>
                    </div>
                </div>
            </li>`;
        }).join('');

        if (totalPriceEl) totalPriceEl.textContent = formatMoney(totalPrice);
        if (totalSaleEl)  totalSaleEl.textContent  = '-' + formatMoney(totalSave);
        if (totalPayEl)   totalPayEl.textContent   = formatMoney(totalPrice - totalSave);

        if (hiddenTotalPrice) hiddenTotalPrice.value = totalPrice;
        if (hiddenTotalSale)  hiddenTotalSale.value  = totalSave;
        if (hiddenTotalPay)   hiddenTotalPay.value   = totalPrice - totalSave;

        // ✅✅✅ FIX QUYẾT ĐỊNH
        if (hiddenCartData) {
            hiddenCartData.value = JSON.stringify(cart);
        }
    };

    /* ================= ACTION ================= */

    window.changeQty = (id, delta) => {
        const cart = getCart();
        const idx = cart.findIndex(i => String(i.id) === String(id));
        if (idx === -1) return;
        cart[idx].quantity = Math.max(1, cart[idx].quantity + delta);
        saveCart(cart);
        render();
    };

    window.removeItem = (id) => {
        if (!confirm("🗑 Bạn có chắc muốn xóa sản phẩm?")) return;
        saveCart(getCart().filter(i => String(i.id) !== String(id)));
        render();
    };

    render();

    /* ================= SUBMIT ================= */

    const form = document.getElementById('form_tt_kh');
    if (!form) return;

    form.addEventListener('submit', (e) => {
        const cart = getCart();
        if (!cart.length) {
            e.preventDefault();
            alert("Giỏ hàng trống!");
        }
        // KHÔNG CẦN làm gì thêm – render() đã gán cart_data_json
    });
});
