const bar = document.querySelector('.reading-progress');
let readingFrame = 0;
function updateReadingProgress() {
  const distance = document.documentElement.scrollHeight - window.innerHeight;
  const progress = distance > 0 ? Math.max(0, Math.min(1, window.scrollY / distance)) : 0;
  bar.style.setProperty('--reading-progress', progress);
  readingFrame = 0;
}
function queueReadingProgress() {
  if (!readingFrame) readingFrame = requestAnimationFrame(updateReadingProgress);
}
if (bar) {
  window.addEventListener('scroll', queueReadingProgress, {passive: true});
  window.addEventListener('resize', queueReadingProgress);
  new ResizeObserver(queueReadingProgress).observe(document.body);
  updateReadingProgress();
}

const archive = document.querySelector('.archive-content');
if (archive) {
  const chapters = [...archive.querySelectorAll('section[id]')];
  const links = [...document.querySelectorAll('.guide-toc a[href^="#"]')];
  const paging = document.querySelector('.archive-paging');
  const language = document.querySelector('.locale a');
  const alternate = language.getAttribute('href');

  function showChapter() {
    const chapter = chapters.find(item => '#' + item.id === location.hash) || chapters[0];
    const index = chapters.indexOf(chapter);
    chapters.forEach(item => { item.hidden = item !== chapter; });
    links.forEach(link => {
      if (link.hash === '#' + chapter.id) link.setAttribute('aria-current', 'location');
      else link.removeAttribute('aria-current');
    });
    paging.querySelectorAll('a').forEach((link, direction) => {
      const target = chapters[index + (direction ? 1 : -1)];
      link.hidden = !target;
      if (target) link.href = '#' + target.id;
    });
    language.href = alternate + '#' + chapter.id;
    if (location.hash) requestAnimationFrame(() => chapter.scrollIntoView());
  }
  window.addEventListener('hashchange', showChapter);
  showChapter();
}

const photos = document.querySelectorAll('.showcase a:has(img), .gallery a:has(img), .archive-content img');
if (photos.length && typeof HTMLDialogElement !== 'undefined') {
  const dialog = document.querySelector('.photo-viewer');
  const enlarged = dialog.querySelector('img');
  const close = dialog.querySelector('button');
  photos.forEach(photo => {
    if (photo.matches('img')) {
      const link = document.createElement('a');
      link.href = photo.src;
      photo.replaceWith(link);
      link.append(photo);
      photo = link;
    }
    photo.setAttribute('aria-haspopup', 'dialog');
    photo.addEventListener('click', event => {
      if (event.metaKey || event.ctrlKey || event.shiftKey || event.altKey) return;
      event.preventDefault();
      enlarged.alt = photo.querySelector('img').alt;
      enlarged.src = photo.href;
      dialog.showModal();
      close.focus();
    });
  });
  close.addEventListener('click', () => dialog.close());
  dialog.addEventListener('click', event => {
    if (event.target === dialog) dialog.close();
  });
  dialog.addEventListener('close', () => enlarged.removeAttribute('src'));
}
