// Script/menu.js
document.addEventListener('DOMContentLoaded', () => {
  // Chọn tất cả li có submenu
  const parents = document.querySelectorAll('.ent_menu > li:has(> ul)');

  parents.forEach((li) => {
    const trigger = li.querySelector('a');      // link mục chính
    const submenu = li.querySelector(':scope > ul');

    // Trạng thái ẩn/hiện bằng class
    const open = () => { 
      li.classList.add('is-open'); 
      trigger.setAttribute('aria-expanded', 'true');
    };
    const close = () => { 
      li.classList.remove('is-open'); 
      trigger.setAttribute('aria-expanded', 'false');
    };

    // Hover (desktop)
    li.addEventListener('mouseenter', open);
    li.addEventListener('mouseleave', close);

    // Bàn phím (accessibility)
    trigger.setAttribute('aria-haspopup', 'true');
    trigger.setAttribute('aria-expanded', 'false');

    trigger.addEventListener('focus', open);
    submenu?.addEventListener('focusout', (e) => {
      // nếu focus ra ngoài toàn bộ li thì đóng
      if (!li.contains(e.relatedTarget)) close();
    });

    // Click/touch (mobile): toggle, và đóng các menu khác
    trigger.addEventListener('click', (e) => {
      // Nếu có submenu thì chặn điều hướng lần 1
      if (submenu) {
        e.preventDefault();
        const isOpen = li.classList.contains('is-open');
        document.querySelectorAll('.ent_menu > li.is-open').forEach(x => {
          if (x !== li) x.classList.remove('is-open');
          x.querySelector('a')?.setAttribute('aria-expanded', 'false');
        });
        isOpen ? close() : open();
      }
    });
  });

  // Đóng khi click ra ngoài
  document.addEventListener('click', (e) => {
    if (!e.target.closest('.ent_menu')) {
      document.querySelectorAll('.ent_menu > li.is-open').forEach(li => {
        li.classList.remove('is-open');
        li.querySelector('a')?.setAttribute('aria-expanded', 'false');
      });
    }
  });

  // ESC để đóng
  document.addEventListener('keydown', (e) => {
    if (e.key === 'Escape') {
      document.querySelectorAll('.ent_menu > li.is-open').forEach(li => {
        li.classList.remove('is-open');
        li.querySelector('a')?.setAttribute('aria-expanded', 'false');
      });
    }
  });
});
