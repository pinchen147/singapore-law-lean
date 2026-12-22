// The stage. Each scene plays once when its turn has come and it is in view, and again on a click. Only Day 61 has something to move.
const $ = (s, el) => el.querySelector(s);

for (const card of document.querySelectorAll('.stage')) {
  const scene = $('.scene', card);
  let done = 0;
  const play = () => { clearTimeout(done); card.classList.remove('play'); void card.offsetWidth; card.classList.add('play'); done = setTimeout(() => card.classList.remove('play'), 3000); };
  scene.addEventListener('click', (e) => { if (!e.target.closest('.turns')) play(); });
  // The scenes lie on top of each other, so one whose turn has not come is "in view" too.
  const slide = card.closest('.slide');
  let seen = false;
  const first = () => { if (!seen || (slide && !slide.classList.contains('on'))) return; view.disconnect(); turn.disconnect(); play(); };
  const view = new IntersectionObserver((list) => { seen = list.at(-1).isIntersecting; first(); }, { threshold: 0.45 }), turn = new MutationObserver(first);
  view.observe(scene); if (slide) turn.observe(slide, { attributeFilter: ['class'] });

  if (card.dataset.scene !== 'payday') continue;
  const c = JSON.parse($('script', card).textContent), slider = $('input', card), steps = card.querySelectorAll('[data-by]');
  const live = $('.worse', card), number = $('.name span', live) ?? $('.name', live), status = $('[role=status]', card), last = c.kept.length - 1;
  const heap = (side, amount) => { $('.heap', side).style.clipPath = `inset(${(100 - amount / 700).toFixed(2)}% -4px -2px -4px)`; };
  let now = c.day;
  const show = (next, tell) => {
    now = Math.min(last, Math.max(0, next));
    const [day, kept, amount] = c.kept[now], [x, y] = c.at[now];
    number.textContent = number.textContent.replace(/\d+/, day);
    $('strong', live).textContent = kept;
    heap(live, amount);
    card.classList.toggle('taxed', now >= c.drop);
    card.classList.toggle('lost', now >= c.drop && amount < c.best);
    $('.case', card).style.transform = `translate(${x}px,${y}px)`;
    // A phone shows only the middle of the staircase, so there the picture follows the briefcase.
    card.style.setProperty('--pan', Math.max(-300, Math.min(300, 480 - x)));
    slider.value = now;
    slider.setAttribute('aria-valuetext', $('p', live).textContent);
    for (const b of steps) b.setAttribute('aria-disabled', now + +b.dataset.by < 0 || now + +b.dataset.by > last);
    if (tell) status.textContent = $('p', live).textContent;
  };
  for (const b of steps) b.addEventListener('click', () => { if (b.getAttribute('aria-disabled') !== 'true') show(now + +b.dataset.by, true); });
  slider.addEventListener('input', () => show(+slider.value));
  heap($('.side', card), c.best);
  show(now);
}
