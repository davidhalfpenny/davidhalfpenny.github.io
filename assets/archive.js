// The HTML already contains every entry. Only filtering needs JavaScript.
const form = document.querySelector('#filters');
const entries = [...document.querySelectorAll('.entry')];
const years = document.querySelectorAll('.year');
const selects = [...form.querySelectorAll('select')];
const query = form.elements.q;
const params = new URLSearchParams(location.search);

for (const select of selects) {
  const values = [...new Set(entries.map(row => row.dataset[select.name]))];
  if (select.name !== 'year') values.sort();
  for (const value of values) select.add(new Option(value, value));
  if (values.includes(params.get(select.name))) select.value = params.get(select.name);
}
query.value = params.get('q') || '';

function filter() {
  const term = query.value.trim().toLowerCase();
  let count = 0;
  for (const row of entries) {
    const matches = selects.every(s => !s.value || row.dataset[s.name] === s.value);
    const text = row.dataset.category + ' ' + row.textContent;
    row.hidden = !matches || !text.toLowerCase().includes(term);
    if (!row.hidden) count++;
  }
  for (const group of years) group.hidden = !group.querySelector('.entry:not([hidden])');
  document.querySelector('#count').textContent = count
    ? count + ' of ' + entries.length + ' works · Newest first'
    : 'No matches. Try another search or reset the filters.';
  const url = new URL(location.href);
  for (const [key, value] of new FormData(form)) {
    if (value) url.searchParams.set(key, value);
    else url.searchParams.delete(key);
  }
  history.replaceState(null, '', url);
}

form.hidden = false;
form.addEventListener('input', filter);
form.addEventListener('reset', () => setTimeout(filter, 0));
form.addEventListener('submit', event => event.preventDefault());
filter();
