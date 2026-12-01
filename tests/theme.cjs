const assert = require('node:assert/strict');
const fs = require('node:fs');
const vm = require('node:vm');

const script = fs.readFileSync('static/theme.js', 'utf8');

function page(saved, unavailable = false) {
  const attributes = {};
  const events = {};
  const select = {
    value: '',
    parentElement: { hidden: true },
    addEventListener(name, callback) { events[name] = callback; },
  };
  const store = { value: saved };
  const document = {
    documentElement: {
      setAttribute(name, value) { attributes[name] = value; },
      removeAttribute(name) { delete attributes[name]; },
    },
    addEventListener(name, callback) { events[name] = callback; },
    getElementById() { return select; },
  };
  const localStorage = {
    getItem() { if (unavailable) throw new Error('blocked'); return store.value; },
    setItem(key, value) { if (unavailable) throw new Error('blocked'); store.value = value; },
  };
  vm.runInNewContext(script, { document, localStorage });
  events.DOMContentLoaded();
  return { attributes, select, store, change(value) { select.value = value; events.change(); } };
}

for (const saved of [null, 'auto', 'invalid']) {
  const p = page(saved);
  assert.equal(p.attributes['data-theme'], undefined);
  assert.equal(p.select.value, 'auto');
  assert.equal(p.select.parentElement.hidden, false);
}
const dark = page('dark');
assert.equal(dark.attributes['data-theme'], 'dark');
dark.change('light');
assert.equal(dark.attributes['data-theme'], 'light');
assert.equal(page(dark.store.value).select.value, 'light');
dark.change('auto');
assert.equal(dark.attributes['data-theme'], undefined);
assert.equal(dark.store.value, 'auto');
const blocked = page('dark', true);
blocked.change('dark');
assert.equal(blocked.attributes['data-theme'], 'dark');
console.log('Theme checks passed.');
