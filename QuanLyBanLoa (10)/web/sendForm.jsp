<%-- 
    Document   : sendForm
    Created on : 7 Nov 2025, 15:51:41
    Author     : Admin
--%>
<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <title>Liên hệ</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/Css/sendForm.css">
        <style>
            .is-invalid{
                border-color:#dc2626!important;
                box-shadow:0 0 0 3px rgba(220,38,38,.12)
            }
            .error-msg{
                display:none;
                margin-top:6px;
                font-size:12px;
                color:#dc2626
            }
        </style>
    </head>
    <body>
        <main class="container">
            <h1 class="title">Liên hệ</h1>

            <!-- LƯU Ý: đã thêm id="contactForm" -->
            <form id="contactForm" class="form" method="post"
                  action="${pageContext.request.contextPath}/contact"
                  enctype="multipart/form-data" novalidate>


                <div class="row">
                    <div class="field">
                        <label for="fullName">Họ và tên <span class="req">*</span></label>
                        <input id="fullName" name="fullName" type="text" required maxlength="120" autocomplete="name">
                    </div>
                    <div class="field">
                        <label for="email">Email <span class="req">*</span></label>
                        <input id="email" name="email" type="email" required maxlength="160" autocomplete="email">
                    </div>
                </div>

                <div class="row">
                    <div class="field">
                        <label for="phone">Số điện thoại</label>
                        <input id="phone" name="phone" type="tel" maxlength="20" autocomplete="tel">
                        <p class="hint">VD: 098xxxxxxx</p>
                    </div>
                    <div class="field">
                        <label for="topic">Chủ đề <span class="req">*</span></label>
                        <select id="topic" name="topic" required>
                            <option value="">— Chọn chủ đề —</option>
                            <option value="general">Góp ý chung</option>
                            <option value="support">Hỗ trợ kỹ thuật</option>
                            <option value="sales">Báo giá / Hợp tác</option>
                            <option value="other">Khác</option>
                        </select>
                    </div>
                </div>

                <div class="row">
                    <div class="field full">
                        <label for="subject">Tiêu đề <span class="req">*</span></label>
                        <input id="subject" name="subject" type="text" required maxlength="180">
                    </div>
                </div>

                <div class="row">
                    <div class="field full">
                        <label for="message">Nội dung <span class="req">*</span></label>
                        <textarea id="message" name="message" required maxlength="4000"></textarea>
                        <p class="hint">Tối đa 4000 ký tự.</p>
                    </div>
                </div>

                <div class="row">
                    <div class="field">
                        <label for="attachment">Đính kèm (PDF/JPG/PNG ≤ 5MB)</label>
                        <input id="attachment" name="attachment" type="file" accept=".pdf,.jpg,.jpeg,.png">
                    </div>
                    <div class="field">
                        <label for="priority">Mức độ</label>
                        <select id="priority" name="priority">
                            <option value="normal" selected>Bình thường</option>
                            <option value="high">Khẩn</option>
                            <option value="low">Thấp</option>
                        </select>
                    </div>
                </div>

                <div class="row">
                    <label class="consent">
                        <input type="checkbox" id="consent" name="consent" required>
                        Tôi đồng ý cho website lưu và xử lý thông tin theo
                        <a href="${pageContext.request.contextPath}/privacy" target="_blank">Chính sách bảo mật</a>.
                    </label>
                </div>

                <!-- Honeypot chống bot -->
                <div class="hp" aria-hidden="true">
                    <label for="website">Website</label>
                    <input id="website" name="website" type="text" tabindex="-1" autocomplete="off">
                </div>

                <div class="actions">
                    <button class="btn btn-primary" type="submit" id="submitBtn">Gửi</button>
                    <button class="btn" type="reset" id="resetBtn">Nhập lại</button>
                    <a href="#" id="submitLink" class="hint">nhấn vào đây để gửi</a>
                    <span class="hint">* Trường bắt buộc</span>
                </div>
            </form>
        </main>

        <script>
            (function () {
                const form = document.getElementById('contactForm');
                if (!form)
                    return;

                const emailRe = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
                const phoneRe = /^[0-9+()\-\s]{8,20}$/;

                const rules = {
                    fullName: v => v.trim() ? (v.trim().length <= 120 ? "" : "Họ tên tối đa 120 ký tự.") : "Vui lòng nhập họ và tên.",
                    email: v => v.trim() ? (emailRe.test(v.trim()) ? "" : "Email không hợp lệ.") : "Vui lòng nhập email.",
                    topic: v => v ? "" : "Vui lòng chọn chủ đề.",
                    subject: v => v.trim() ? (v.trim().length <= 180 ? "" : "Tiêu đề tối đa 180 ký tự.") : "Vui lòng nhập tiêu đề.",
                    message: v => v.trim() ? "" : "Vui lòng nhập nội dung.",
                    phone: v => v ? (phoneRe.test(v.trim()) ? "" : "Số điện thoại không hợp lệ.") : "",
                    consent: (_, el) => el.checked ? "" : "Bạn cần đồng ý với chính sách."
                };

                function setError(field, message) {
                    let msg = field.parentElement.querySelector('.error-msg');
                    if (!msg) {
                        msg = document.createElement('div');
                        msg.className = 'error-msg';
                        field.parentElement.appendChild(msg);
                    }
                    if (message) {
                        field.classList.add('is-invalid');
                        msg.textContent = message;
                        msg.style.display = 'block';
                    } else {
                        field.classList.remove('is-invalid');
                        msg.textContent = '';
                        msg.style.display = 'none';
                    }
                }

                function validateField(name) {
                    const el = form.elements[name];
                    if (!el)
                        return true;
                    const val = el.type === 'checkbox' ? (el.checked ? 'on' : '') : el.value;
                    const rule = rules[name];
                    const message = rule ? rule(val, el) : '';
                    setError(el, message);
                    return !message;
                }

                function validateAll() {
                    const order = ['fullName', 'email', 'topic', 'subject', 'message', 'phone', 'consent'];
                    let firstInvalid = null, ok = true;
                    order.forEach(n => {
                        const valid = validateField(n);
                        if (!valid && !firstInvalid)
                            firstInvalid = form.elements[n];
                        ok = ok && valid;
                    });
                    if (!ok && firstInvalid) {
                        firstInvalid.focus({preventScroll: true});
                        firstInvalid.scrollIntoView({behavior: 'smooth', block: 'center'});
                    }
                    return ok;
                }

                // validate từng ô
                ['fullName', 'email', 'topic', 'subject', 'message', 'phone', 'consent'].forEach(n => {
                    const el = form.elements[n];
                    if (!el)
                        return;
                    el.addEventListener('blur', () => validateField(n));
                    if (el.tagName === 'SELECT' || el.type === 'checkbox') {
                        el.addEventListener('change', () => validateField(n));
                    } else {
                        el.addEventListener('input', () => {
                            if (el.classList.contains('is-invalid'))
                                validateField(n);
                        });
                    }
                });

                // Submit chuẩn
                form.addEventListener('submit', e => {
                    if (!validateAll()) {
                        e.preventDefault();
                        return;
                    }
                    // chặn double click
                    const btn = document.getElementById('submitBtn');
                    if (btn)
                        btn.disabled = true;
                });

                // Click vào dòng “nhấn vào đây để gửi”
                const submitLink = document.getElementById('submitLink');
                if (submitLink) {
                    submitLink.addEventListener('click', (e) => {
                        e.preventDefault();
                        form.requestSubmit(); // kích hoạt submit + validation
                    });
                }
            })();
        </script>
    </body>
</html>   