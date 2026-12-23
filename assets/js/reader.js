const outline = document.querySelector('.outline');
const sections = [...document.querySelectorAll('.prose h2[id]')];

if (outline && sections.length) {
  const list = outline.querySelector('ol');
  const links = sections.map(section => {
    const link = document.createElement('a');
    link.href = '#' + encodeURIComponent(section.id);
    link.textContent = section.textContent.trim().replace(/^\d+\.\s*/, '');
    const item = document.createElement('li');
    item.append(link);
    list.append(item);
    return link;
  });
  const compact = matchMedia('(max-width: 980px)');
  const adjustOutline = () => { outline.querySelector('details').open = !compact.matches; };
  compact.addEventListener('change', adjustOutline);
  adjustOutline();
  outline.hidden = false;

  let current;
  function markSection() {
    const index = sections.findLastIndex(section => section.getBoundingClientRect().top <= 90);
    const selected = links[Math.max(0, index)];
    if (selected === current) return;
    current?.removeAttribute('aria-current');
    selected.setAttribute('aria-current', 'location');
    current = selected;
  }
  window.addEventListener('scroll', markSection, { passive: true });
  markSection();
}

function enableCopy(button, getText) {
  if (!navigator.clipboard) return;
  const label = button.textContent;
  button.hidden = false;
  button.addEventListener('click', async () => {
    try {
      await navigator.clipboard.writeText(getText());
      button.textContent = '복사 완료';
    } catch {
      button.textContent = '복사 실패';
    }
    setTimeout(() => { button.textContent = label; }, 1600);
  });
}

enableCopy(document.querySelector('#copy-url'), () => location.href);
for (const block of document.querySelectorAll('.prose div.highlighter-rouge')) {
  const code = block.querySelector('td.rouge-code pre') || block.querySelector('pre code');
  if (!code) continue;
  const bar = document.createElement('div');
  bar.className = 'code-bar';
  bar.textContent = block.className.match(/language-([\w+-]+)/)?.[1] || 'code';
  const button = document.createElement('button');
  button.hidden = true;
  button.textContent = '복사';
  button.setAttribute('aria-live', 'polite');
  enableCopy(button, () => code.textContent);
  bar.append(button);
  block.prepend(bar);
}
