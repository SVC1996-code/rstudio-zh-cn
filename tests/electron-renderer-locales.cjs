// Execute the actual packaged Electron renderers with their load callbacks.
// Only the DOM operations and the native startup-info bridge are supplied here.
const assert = require('node:assert/strict');
const path = require('node:path');
const fs = require('node:fs');
const vm = require('node:vm');
const [root, locales] = process.argv.slice(2);
const pages = {
  loading_window: 'initializingR',
  error_window: 'errorStartingR',
  connect_window: 'cannotConnectToR',
  choose_r: 'documentTitle'
};
function element() {
  return {
    style: {}, children: [], addEventListener() {}, setAttribute() {},
    appendChild(child) { this.children.push(child); return child; }
  };
}
async function render(page, language) {
  const nodes = new Map();
  const getElementById = id => {
    if (!nodes.has(id)) nodes.set(id, element());
    return nodes.get(id);
  };
  const head = element();
  const choice = key => ({...element(), getAttribute: () => key});
  const choices = [choice('documentTitle'), choice('title'), choice('common.buttonOk')];
  const document = {
    head, documentElement: {}, getElementById, createElement: element,
    createTextNode: textContent => ({textContent}),
    querySelector: selector => selector === 'head' ? head : null,
    querySelectorAll(selector) {
      if (selector === '[data-i18n]') return choices;
      const match = /^\[id=(.+)\]$/.exec(selector);
      return match ? [getElementById(match[1])] : [];
    }
  };
  const callbacks = [];
  const window = {
    desktopLanguage: language,
    desktop: {getStartupErrorInfo: (key, done) => done(key === '!previous_r' ? 'D:/R/test' : '1')},
    addEventListener: (type, callback) => { if (type === 'load') callbacks.push(callback); }
  };
  const errors = [];
  const report = (...msg) => errors.push(msg.join(' '));
  const bundle = fs.readFileSync(path.join(root, page, 'index.js'), 'utf8');
  vm.runInNewContext(bundle, {window, document, setTimeout, clearTimeout,
    console: {log: report, error: report, warn: report}}, {filename: page + '/index.js', timeout: 5000});
  assert.ok(callbacks.length, page);
  for (const callback of callbacks) callback();
  await new Promise(resolve => setImmediate(resolve));
  assert.deepEqual(errors, [], page);
  return { document, choices, getElementById };
}
(async () => {
  for (const language of ['zh_CN', 'zh-CN', 'en', 'fr']) {
    const locale = language.startsWith('zh') ? 'zh-CN' : language;
    const strings = JSON.parse(fs.readFileSync(path.join(locales, locale + '.json'), 'utf8'));
    for (const [page, key] of Object.entries(pages)) {
      const { document, choices, getElementById } = await render(page, language);
      if (page === 'choose_r') {
        assert.equal(choices[0].innerHTML, strings.chooseRDialog.documentTitle, page);
        assert.equal(choices[1].innerHTML, strings.chooseRDialog.title, page);
        assert.equal(choices[2].innerHTML, strings.common.buttonOk, page);
      } else {
        assert.equal(document.title, strings.uiFolder[key], page + ' ' + language);
        if (page === 'error_window') {
          assert.equal(getElementById('i18n-restartWithPreviousR').value, strings.uiFolder.restartWithPreviousR);
          assert.equal(getElementById('i18n-restartWithDefaultR').value, strings.uiFolder.restartWithDefaultR);
          assert.equal(getElementById('previous_r').textContent, 'D:/R/test');
        }
        if (page === 'connect_window') {
          assert.match(getElementById('i18n-ifYouveCustomizedRSessionCreation').innerHTML, /<samp>~\/\.Rprofile<\/samp>/);
          assert.equal(getElementById('retry_url').textContent, strings.uiFolder.retry);
        }
      }
    }
  }
  console.log('PASS: four packaged startup windows, both Chinese locale IDs, English, French, R fallback and path interpolation.');
})().catch(error => {console.error(error); process.exitCode = 1;});
