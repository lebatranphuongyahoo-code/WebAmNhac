const menu = document.querySelector('.admin-menu-toggle');
if (menu) {
  menu.hidden = false;
  document.querySelector('.admin-sidebar').classList.add('has-menu-toggle');
  menu.addEventListener('click', () => {
    menu.setAttribute('aria-expanded', String(menu.getAttribute('aria-expanded') !== 'true'));
  });
}