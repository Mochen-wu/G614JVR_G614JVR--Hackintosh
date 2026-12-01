const picker = document.querySelector('#theme');
const key = 'g614jvr-theme';

function applyTheme(value) {
  if (!Array.from(picker.options).some(option => option.value === value)) return;
  document.documentElement.dataset.theme = value;
  picker.value = value;
}

try {
  applyTheme(localStorage.getItem(key));
} catch {
  // The default theme still works when storage is unavailable.
}

picker.addEventListener('change', () => {
  applyTheme(picker.value);
  try {
    localStorage.setItem(key, picker.value);
  } catch {
    // Theme switching still works for this page.
  }
});
