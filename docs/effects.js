const light = document.querySelector('.pointer-light');
const motion = matchMedia('(hover: hover) and (pointer: fine) and (prefers-reduced-motion: no-preference)');
let frame = 0;

window.addEventListener('pointermove', event => {
  if (!motion.matches || event.pointerType !== 'mouse') return;
  cancelAnimationFrame(frame);
  frame = requestAnimationFrame(() => {
    light.style.setProperty('--pointer-x', `${event.clientX}px`);
    light.style.setProperty('--pointer-y', `${event.clientY}px`);
    light.classList.add('visible');
  });
}, {passive: true});

function hideLight() {
  cancelAnimationFrame(frame);
  light.classList.remove('visible');
}

document.documentElement.addEventListener('pointerleave', hideLight);
window.addEventListener('blur', hideLight);
motion.addEventListener('change', hideLight);
