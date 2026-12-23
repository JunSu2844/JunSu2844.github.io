const themeButton = document.querySelector('header button');
const root = document.documentElement;
document.querySelector('footer time').textContent = new Date().getFullYear();

function syncTheme() {
  themeButton.setAttribute('aria-pressed', String(root.dataset.theme === 'light'));
}

themeButton.hidden = false;
themeButton.onclick = () => {
  root.dataset.theme = root.dataset.theme === 'light' ? 'dark' : 'light';
  try { localStorage.setItem('hrzn-theme', root.dataset.theme); } catch {}
  syncTheme();
};

syncTheme();
