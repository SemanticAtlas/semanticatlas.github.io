(() => {
  const key = 'semantic-atlas-theme';
  const choices = ['auto', 'light', 'dark'];
  let theme = 'auto';
  try {
    const saved = localStorage.getItem(key);
    if (choices.includes(saved)) theme = saved;
  } catch {
    // The site still follows the system theme if storage is unavailable.
  }
  const apply = () => {
    if (theme === 'auto') document.documentElement.removeAttribute('data-theme');
    else document.documentElement.setAttribute('data-theme', theme);
  };
  apply();
  document.addEventListener('DOMContentLoaded', () => {
    const select = document.getElementById('theme-choice');
    if (!select) return;
    select.value = theme;
    select.parentElement.hidden = false;
    select.addEventListener('change', () => {
      if (!choices.includes(select.value)) return;
      theme = select.value;
      apply();
      try {
        localStorage.setItem(key, theme);
      } catch {
        // The choice remains active on this page even when it cannot be saved.
      }
    });
  });
})();
