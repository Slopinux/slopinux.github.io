const menu = document.querySelector('.menu-toggle');
const navigation = document.querySelector('#primary-nav');
const mobile = window.matchMedia('(max-width: 760px)');

if (menu && navigation) {
  function setMenu(open) {
    menu.setAttribute('aria-expanded', String(open));
    navigation.hidden = mobile.matches && !open;
  }

  function updateLayout() {
    const focusInMenu = navigation.contains(document.activeElement);
    const focusOnToggle = document.activeElement === menu;
    menu.hidden = !mobile.matches;
    setMenu(false);

    if (mobile.matches && focusInMenu) menu.focus();
    if (!mobile.matches && focusOnToggle) navigation.querySelector('a').focus();
  }

  menu.addEventListener('click', () => setMenu(menu.getAttribute('aria-expanded') === 'false'));
  navigation.addEventListener('click', (event) => {
    const link = event.target.closest('a');
    if (!mobile.matches || !link?.hash) return;

    const section = document.getElementById(link.hash.slice(1));
    if (section) {
      section.tabIndex = -1;
      section.focus({ preventScroll: true });
      setMenu(false);
    }
  });
  document.querySelector('.site-header').addEventListener('keydown', (event) => {
    if (event.key === 'Escape' && menu.getAttribute('aria-expanded') === 'true') {
      setMenu(false);
      menu.focus();
    }
  });
  mobile.addEventListener('change', updateLayout);
  updateLayout();
}

const copyStatus = document.querySelector('#copy-status');

for (const button of document.querySelectorAll('[data-copy]')) {
  button.hidden = false;
  button.addEventListener('click', async () => {
    const code = document.getElementById(button.dataset.copy);
    const label = button.getAttribute('aria-label').replace(/^Copy /, '');
    copyStatus.textContent = '';
    try {
      await navigator.clipboard.writeText(code.textContent);
      copyStatus.textContent = `Copied ${label}.`;
    } catch {
      const selection = window.getSelection();
      const range = document.createRange();
      range.selectNodeContents(code);
      selection.removeAllRanges();
      selection.addRange(range);
      copyStatus.textContent = 'Text selected. Use your device’s copy command.';
    }
  });
}
