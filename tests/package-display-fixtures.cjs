// Exercise the two package-provided surfaces without requiring R packages on CI.
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const [upstream, translation] = process.argv.slice(2);
const read = (base, file) => fs.readFileSync(path.join(base, file), 'utf8').replace(/^\uFEFF/, '').replace(/\r\n/g, '\n');
const patches = JSON.parse(read(translation, 'source-patches.json'));
const gwt = 'src/gwt/src/org/rstudio/';
const client = gwt + 'studio/client/';
const bench = client + 'workbench/';
const source = bench + 'views/source/';
const profiler = source + 'editors/profiler/';
function effective(file) {
  let code = read(upstream, file);
  for (const p of patches.filter(p => p.path === file)) {
    const needle = p.find.replace(/\r\n/g, '\n');
    const parts = code.split(needle);
    assert.equal(parts.length - 1, p.expectedOccurrences, file);
    code = parts.join(p.replace.replace(/\r\n/g, '\n'));
  }
  return code;
}
const properties = file => Object.fromEntries([...read(translation, 'upstream/' + file + '_zh_CN.properties')
  .matchAll(/^([A-Za-z0-9_]+)=(.*)$/gm)].map(m => [m[1], m[2]]));
const flags = process.argv.slice(4);
if (!flags.includes('--profile-only')) {
  const modelFile = bench + 'addins/Addins.java';
  const model = effective(modelFile);
  const catalog = properties(bench + 'addins/AddinsConstants');
  const original = read(upstream, modelFile);
  const methods = model.slice(model.indexOf('public final String getDisplayName()'), model.indexOf('public final String getId()'));
  assert.ok(methods.startsWith('public final String getDisplayName()'), 'R add-ins must resolve a separate display name');
  // Outside the display methods and busy notification, the registry, raw getters,
  // serialization and execution code must match the vendor source exactly.
  assert.equal(model.replace(methods, '').replaceAll('addin.getDisplayName()', 'addin.getName()'), original);
  const expected = [
    ['clipr::clipr_result', 'Value to clipboard', '复制计算结果到剪贴板', 'Copies the results of a selected expression to the system clipboard', '计算结果'],
    ['clipr::clipr_output', 'Output to clipboard', '复制控制台输出到剪贴板', 'Copies the console output of a selected expression to the system clipboard', '控制台输出'],
    ['renv::renv_addins_embed', 'Embed a Lockfile', '嵌入锁文件', 'Embeds a lockfile in the document, via renv::use().', 'renv::use()']
  ];
  // Interpret the exact ID + DCF text rules in the two display methods.
  function resolve(property) {
    const start = methods.indexOf('public final String getDisplay' + property + '()');
    assert.notEqual(start, -1, 'missing display getter for ' + property);
    const body = methods.slice(start, methods.indexOf('\n      }', start));
    assert.ok(body.includes('String original = get' + property + '();'));
    assert.match(body, /if \(!"zh_CN".equals\([^)]+getCurrentLocale\(\).getLocaleName\(\)\)\)\s+return original;/);
    assert.match(body, /String id = getId\(\);/);
    const rules = [...body.matchAll(/if \("([^"]+)"\.equals\(id\) && "([^"]+)"\.equals\(original\)\)\s+return constants_\.(\w+)\(\);/g)];
    assert.equal(rules.length, expected.length);
    assert.ok(body.trimEnd().endsWith('return original;'));
    return (id, raw) => {
      const rule = rules.find(r => r[1] === id && raw === r[2]);
      return rule ? catalog[rule[3]] : raw;
    };
  }
  const name = resolve('Name'), description = resolve('Description');
  for (const [id, raw, zh, desc, hint] of expected) {
    assert.equal(name(id, raw), zh);
    assert.ok(description(id, desc).includes(hint));
    assert.equal(name('other::' + id.split('::')[1], raw), raw);
    assert.equal(name(id, raw + ' 2'), raw + ' 2');
    assert.equal(name(id, null), null);
    assert.equal(description(id, 'Custom'), 'Custom');
  }
  const toolbar = effective(client + 'application/ui/addins/AddinsToolbarButton.java');
  assert.match(toolbar, /new MenuItem\(\s*addin\.getDisplayName\(\),/);
  assert.ok(toolbar.includes('menuItem.setTitle(addin.getDisplayDescription())'));
  assert.ok(toolbar.includes('addin.getDisplayName().toLowerCase().indexOf(query)') && toolbar.includes('addin.getName().toLowerCase().indexOf(query)'));
  assert.ok(toolbar.includes('executor_.execute(addin);'));
  const dialog = effective(bench + 'BrowseAddinsDialog.java');
  for (const text of ['truncate(addin.getDisplayName()', 'return addin.getDisplayDescription();', 'object.getName().toLowerCase()', 'object.getDisplayName().toLowerCase()', 'addins_.get(selection_.getId())']) assert.ok(dialog.includes(text), text);
  const palette = effective(client + 'palette/RAddinPaletteItem.java');
  assert.ok(palette.includes('label_ = addin_.getDisplayName();') && palette.includes('label_ = addin_.getDisplayDescription();'));
  assert.match(palette, /boolean matchesSearch[\s\S]*?labelMatchesSearch[\s\S]*?addin_\.getName\(\)/);
  assert.ok(palette.includes('executor_.execute(addin_);') && palette.includes('return addin_.getId();'));
  const shortcuts = effective(gwt + 'core/client/widget/ModifyKeyboardShortcutsWidget.java');
  assert.match(shortcuts, /addin\.getPackage\(\) \+ "::" \+ addin\.getBinding\(\),\s*addin\.getDisplayName\(\),/);
  assert.match(shortcuts, /getRAddins\(\)\.get\(binding.getId\(\)\);[\s\S]{0,160}addin\.getName\(\)/);
  // AppCommand.Context.toString() runs prettyCamel, which adds a leading
  // space to a capitalized enum value. A literal "Addin" alone misses this.
  function verifyScopeLabels() {
    const command = gwt + 'core/client/command/AppCommand.java';
    const raw = read(upstream, command);
    const rendered = effective(command);
    const source = read(upstream, gwt + 'core/client/StringUtil.java');
    assert.ok(raw.includes('return StringUtil.prettyCamel(super.toString());'));
    assert.ok(source.includes('string.replaceAll("\\\\s*([A-Z])", " $1")'));
    const prettyCamel = id => id === id.toUpperCase() ? id : id.replace(/\s*([A-Z])/g, ' $1');
    const labels = properties(gwt + 'core/client/CoreClientConstants');
    const method = rendered.match(/public static String shortcutScopeDisplay\(String scope\)\s*\{([\s\S]*?)\n   \}/);
    assert.ok(method);
    const resolve = new Function('scope', 'labels', 'locale', method[1]
        .replace(/constants_\.(\w+)\(\)/g, 'labels["$1"]')
        .replace('!"zh_CN".equals(com.google.gwt.i18n.client.LocaleInfo.getCurrentLocale().getLocaleName())', 'locale !== "zh_CN"'));
    assert.equal(prettyCamel('Addin'), ' Addin');
    assert.equal(resolve(prettyCamel('Addin'), labels, 'zh_CN'), '插件', 'Plugin scope should work with the real Context prefix');
    for (const id of ['Workbench','Editor','PackageDevelopment','Help','Addin','Viewer','History','Tutorial','Diagnostics','Import','Files']) {
      const text = prettyCamel(id);
      assert.equal(resolve(text, labels, 'zh_CN'), labels['shortcutScope' + id]);
      for (const locale of ['en','fr','default']) assert.equal(resolve(text, labels, locale), text);
    }
    for (const text of ['R','C / C++','VCS',' R Markdown',' My Addin','Custom','  Data  '])
      assert.equal(resolve(text, labels, 'zh_CN'), text);
    // No mutation of Context, command IDs, enum names, or the upstream formatter.
    const helper = rendered.match(/   \/\/ Shared display labels[\s\S]*?(?=   public Context getContext\(\))/);
    assert.ok(helper);
    assert.equal(rendered.replace(helper[0], ''), raw);
    assert.ok(shortcuts.includes('return AppCommand.shortcutScopeDisplay(object.getDisplayType());'));
    assert.ok(shortcuts.includes('AppCommand.shortcutScopeDisplay(binding.getDisplayType())'));
    assert.ok(shortcuts.includes('context.toLowerCase().indexOf(query.toLowerCase())'));
    assert.ok(shortcuts.includes('constants_.shortcutScopeAddin() : initialFilterText_'));
    assert.ok(shortcuts.includes('if (addinsOnly && binding.getCommandType() != KeyboardShortcutEntry.TYPE_ADDIN)'));
    assert.ok(dialog.includes('new ModifyKeyboardShortcutsWidget("addin")'));
    assert.ok(dialog.includes('table_.setColumnWidth(nameColumn_, chinese_ ? "160px" : "120px")'));
    assert.ok(dialog.includes('table_.setWidth(chinese_ ? "540px" : "500px")'));
    const entry = effective(client + 'palette/ui/AppCommandPaletteEntry.java');
    const palette = effective(client + 'palette/AppCommandPaletteItem.java');
    assert.ok(entry.includes('return AppCommand.shortcutScopeDisplay(context.toString());'));
    assert.ok(palette.includes('prefix = command_.getContext().toString() + " ";'));
    assert.ok(palette.includes('AppCommand.shortcutScopeDisplay(command_.getContext().toString())'));
    assert.ok(palette.includes('if (command_.getContext() != Context.Workbench)'));
    assert.ok(palette.includes('return command_.getId();'));
  }
  verifyScopeLabels();
  console.log('PASS: package add-in names, descriptions, scope labels, search, fallback, dispatch and stable identities.');
}
if (flags.includes('--addins-only')) process.exit(0);
const target = effective(profiler + 'ProfilerEditingTargetWidget.java');
assert.match(target, /"zh_CN"\.equals\([^)]+getCurrentLocale\(\).getLocaleName\(\)\)\)/);
assert.match(target, /profilePage_\.addLoadHandler\([\s\S]{1,130}ProfvisDisplay\.localize\(profilePage_\.getIFrame\(\), constants_\)/);
const src = read(translation, 'upstream/' + profiler + 'ProfvisDisplay.java');
const jsni = src.match(/native void localize\([^)]+\)\s*\/\*-\{([\s\S]*?)\}-\*\//)[1];
assert.ok(!jsni.includes('*/'), 'A JSNI method must not terminate its Java comment early');
assert.doesNotMatch(jsni, /innerHTML|outerHTML|eval\(|setTimeout|setInterval|\.textContent\s*=(?!=)|\.src\s*=(?!=)|contentWindow|\.prototype\.\w+\s*=(?!=)/);
const catalog = properties(source + 'ViewsSourceConstants');
const keys = new Set();
const run = new Function('frame', 'labels', jsni.replace(/labels\.@org\.rstudio\.studio\.client\.workbench\.views\.source\.ViewsSourceConstants::(\w+)\(\)\(\)/g, (_, key) => {
  assert.match(catalog[key], /[\u4e00-\u9fff]/, key);
  keys.add(key);
  return 'labels.' + key;
}));
const apply = frame => run(frame, catalog);
for (const f of [null, {}, {contentDocument:null}, {contentDocument:{body:null}}]) assert.doesNotThrow(() => apply(f));
// Small DOM fixture for the profvis 0.4 layout. Only the real JSNI code may
// translate a text node. The checkbox, user source, filenames and data are traps.
class Element {
  constructor(text, title) {
    this.text = {nodeType:3, nodeValue:text || '', nextSibling:null};
    this.firstChild = this.text;
    this.attrs = title ? {title} : {};
    this.nodes = {};
    this.listeners = [];
  }
  put(selector, ...nodes) { this.nodes[selector] = nodes; return this; }
  get textContent() { return this.text.nodeValue; }
  getAttribute(name) { return this.attrs[name] ?? null; }
  setAttribute(name, v) { this.attrs[name] = v; }
  querySelectorAll(s) { return s.split(',').flatMap(k=>this.nodes[k.trim()] || []); }
  querySelector(s) { return this.querySelectorAll(s)[0] || null; }
  redraw() { for (const listener of [...this.listeners]) listener.cb([]); }
}
class Observer {
  constructor(cb) { this.cb=cb; }
  observe(target, options) {
    assert.deepEqual(options, {childList:true});
    this.target=target;
    target.listeners.push(this);
  }
  disconnect() { this.target.listeners=this.target.listeners.filter(item=>item!==this); }
}
function fixture(late) {
  const doc = Object.assign(new Element(),{body:{},defaultView:{MutationObserver:Observer}});
  const frame = {contentDocument:doc};
  apply(frame);  // blank page in the same frame
  const root = new Element(), bar=new Element(), tree=new Element(), box=new Element();
  doc.put('.profvis.html-widget',root);
  if (late) apply(frame);
  const nodes = {};
  function put(key, value, selector, parent=root) {
    const node=nodes[key]=new Element(value);
    parent.put(selector,node);
    return node;
  }
  root.put('.profvis-status-bar',bar).put('.profvis-treetable',tree).put('.profvis-infobox',box);
  put('flame','Flame Graph','#flameGraphButton .info-label',bar);
  put('data','Data','#treetableButton .info-label',bar);
  put('options','Options \u25be','.options-button',bar);
  const rows = [
    ['split-horizontal','Split horizontally','上下排列'],
    ['hide-internal','Hide internal function calls','隐藏内部函数调用'],
    ['hide-zero-row','Hide lines of code with zero time','隐藏耗时为零的代码行'],
    ['hide-memory','Hide memory results','隐藏内存统计']
  ];
  for(const [cls,raw] of rows) {
    const node=put(cls,' '+raw,'.profvis-options-panel .'+cls);
    node.firstChild={nodeType:1, className:'options-checkbox', checked:true, nextSibling:node.text};
  }
  put('noSource','(Sources not available)','.profvis-code .profvis-message > div');
  put('memory','Memory','.profvis-table th.memory');
  put('time','Time','.profvis-table th.time');
  put('interval','Sample Interval: 12.5ms','.profvis-footer .info-block .info-label');
  const titles=['Total time','Memory deallocation (MB)','Memory allocation (MB)','Total time (ms)',
    'Percentage of tracked execution time','Percentage of peak memory deallocation and allocation'];
  const tips=titles.map(t=>new Element('123',t));
  root.put('.profvis-footer .info-label[title]',tips[0]).put('.profvis-table td.memory[title]',...tips.slice(1,3))
      .put('.profvis-table td.time[title]',tips[3]).put('.profvis-table .timebar[title]',tips[4]).put('.profvis-table .membar[title]',tips[5]);
  const userCode=put('code','Data','.profvis-table td.code');
  userCode.setAttribute('title','Total time');
  put('filename','Time','.profvis-table th.filename');
  put('functionName','Memory','.profvis-flamegraph text');
  const tableHeaders=['Code','File','Memory (MB)','Time (ms)'].map(s=>new Element(s));
  const loadTree=()=>{
    tree.put('th.code-label',tableHeaders[0]).put('th.path',tableHeaders[1]).put('th.memory',tableHeaders[2]).put('th.time',tableHeaders[3]);
    tree.put('td.path',new Element('File')).put('.label-text',new Element('Data'));
    tree.redraw();
  };
  if (!late) loadTree();
  if (late) root.redraw(); else apply(frame);
  apply(frame); // repeated load notification
  assert.equal(root.listeners.length,0);
  assert.equal(box.listeners.length,1);
  assert.equal(nodes.flame.textContent,'火焰图');
  assert.equal(nodes.data.textContent,'数据');
  assert.equal(nodes.options.textContent,'选项 \u25be');
  assert.equal(nodes.noSource.textContent,'（无可用源代码）');
  assert.equal(nodes.memory.textContent,'内存');
  assert.equal(nodes.time.textContent,'耗时');
  assert.equal(nodes.interval.textContent,'采样间隔：12.5ms');
  for(const [cls,,zh] of rows) {
    assert.equal(nodes[cls].textContent,' '+zh);
    assert.equal(nodes[cls].firstChild.checked,true);
  }
  assert.deepEqual(tips.map(n=>n.getAttribute('title')),['总耗时','内存释放量（MB）','内存分配量（MB）','总耗时（ms）',
    '占已记录执行时间的百分比','占内存释放量或分配量峰值的百分比']);
  assert.ok(tips.every(n=>n.textContent==='123'));
  if (late) loadTree();
  assert.deepEqual(tableHeaders.map(node=>node.textContent),['代码','文件','内存（MB）','耗时（ms）']);
  assert.equal(tree.listeners.length,0);
  for(const reference of ['(source unavailable)','文件名.R#25','Data']) {
    const cells=['Label','Called from','Total time','Memory','Agg. total time','Call stack depth']
      .map(s=>new Element(s));
    const values=['(source unavailable)',reference,'120ms','2.0 / 3.0 MB','300ms','6'].map(s=>new Element(s));
    cells.forEach((node,i)=>{node.nextElementSibling=values[i];});
    box.put('td.infobox-title',...cells);
    box.redraw();
    assert.deepEqual(cells.map(n=>n.textContent),['标签','调用位置','总耗时','内存','累计耗时','调用栈深度']);
    assert.equal(values[0].textContent,'(source unavailable)');
    assert.equal(values[1].textContent,reference==='(source unavailable)'?'（无可用源代码）':reference);
    assert.equal(values[2].textContent,'120ms');
  }
  assert.equal(nodes.code.textContent,'Data');
  assert.equal(nodes.code.getAttribute('title'),'Total time');
  assert.equal(nodes.filename.textContent,'Time');
  assert.equal(nodes.functionName.textContent,'Memory');
  assert.equal(tree.querySelector('td.path').textContent,'File');
  assert.equal(tree.querySelector('.label-text').textContent,'Data');
}
fixture(false);
fixture(true);
assert.equal(keys.size,26);
console.log('PASS: profvis toolbar, options, code headers, tooltips, footer, late data table, repeated info boxes and untouched user input.');
