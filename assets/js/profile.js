const filters = document.querySelectorAll('.vr [data-filter]');
const entries = document.querySelectorAll('#research-list [data-kind]');
for (const button of filters) {
  button.addEventListener('click', () => {
    const kind = button.dataset.filter;
    for (const tab of filters) tab.setAttribute('aria-pressed', String(tab === button));
    for (const row of entries) row.hidden = kind !== 'All' && row.dataset.kind !== kind;
  });
}
