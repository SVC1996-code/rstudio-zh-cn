const fs = require('node:fs');
const vm = require('node:vm');
const assert = require('node:assert/strict');
const {grid, labels, keyboard, shortcutLabels, dataTable} = JSON.parse(fs.readFileSync(process.argv[2], 'utf8'));
// Execute the actual JSNI message injector across detached/attached restore states.
const injectorBody = dataTable.match(/private static native void setGridDisplayMessages\([^)]*\)\s*\/\*-\{([\s\S]*?)\}-\*\//)[1];
const injector = new Function('frame', 'labels', injectorBody.replace(/labels\.@org\.rstudio\.studio\.client\.dataviewer\.DataViewerConstants::(\w+)\(\)\(\)/g, 'labels("$1")'));
const resolveLabel = key => labels[key[4].toLowerCase() + key.slice(5)];
assert.doesNotThrow(() => injector(null, resolveLabel));
assert.doesNotThrow(() => injector(undefined, resolveLabel));
const restoredFrame = {document: null, data: {BCofLRet: ['All', 'true', 'NA', '<dbl>', '<int>', '<chr>', '<lgl>']}};
const unchangedData = JSON.stringify(restoredFrame.data);
assert.doesNotThrow(() => injector(restoredFrame, resolveLabel));
assert.equal(restoredFrame.rstudioDisplayMessages, undefined);
assert.doesNotThrow(() => injector({}, resolveLabel));
// Only a window property is written: an existing, still-loading document is safe.
restoredFrame.document = {readyState: 'loading'};
injector(restoredFrame, resolveLabel);
assert.equal(restoredFrame.rstudioDisplayMessages.all, labels.all);
assert.match(restoredFrame.rstudioDisplayMessages.all, /[\u4e00-\u9fff]/);
assert.equal(restoredFrame.rstudioDisplayMessages.summaryLoadError, labels.summaryLoadError);
restoredFrame.document.readyState = 'complete';
injector(restoredFrame, resolveLabel);
assert.equal(restoredFrame.rstudioDisplayMessages.count, labels.count);
assert.equal(JSON.stringify(restoredFrame.data), unchangedData);
assert.doesNotMatch(injectorBody, /\b(?:setTimeout|setInterval|requestAnimationFrame|while|for)\s*\(/);
assert.match(dataTable, /WindowEx frame = frameEl.getContentWindow\(\);\s*setGridDisplayMessages\(frame, constants_\);\s*return frame;/);
console.log('Data Viewer restore lifecycle PASS: missing window/document, ready target, Chinese injection, no timers, unchanged data.');
// Execute actual display-only switch bodies, adapting Java method-call syntax only.
function displayResolver(name, parameters) {
  const body = keyboard.match(new RegExp('(?:private|public) static String '+name+'\\([^)]*\\)\\s*\\{([\\s\\S]*?)\\n   \\}'))[1];
  const resolve = new Function(...parameters, 'labels', 'locale', body
    .replace(/constants_\.(\w+)\(\)/g, 'labels["$1"]')
    .replace('!"zh_CN".equals(com.google.gwt.i18n.client.LocaleInfo.getCurrentLocale().getLocaleName())', 'locale !== "zh_CN"'));
  return (...args) => resolve(...args, 'zh_CN');
}
const commandDisplay = displayResolver('shortcutCommandDisplay', ['id','fallback']);
const scopeDisplay = displayResolver('shortcutScopeDisplay', ['scope']);
for (const match of keyboard.matchAll(/case "([^"]+)": return constants_\.(shortcut(Display|Scope)\w+)\(\);/g)) {
  const value = match[3] === 'Display' ? commandDisplay(match[1], 'fallback', shortcutLabels) : scopeDisplay(match[1], shortcutLabels);
  assert.equal(value, shortcutLabels[match[2]]);
  assert.match(value, /[\u4e00-\u9fff]/);
}
assert.equal(commandDisplay('undo', 'Undo', shortcutLabels), '撤销');
assert.equal(commandDisplay('copylinesdown', 'Copy Lines Down', shortcutLabels), '向下复制行');
assert.equal(scopeDisplay('Editor', shortcutLabels), '编辑器');
for(const value of ['Bash','Python','Julia','SQL','Stan','D3','GraphViz','Mermaid','R','C / C++','R Markdown','Sweave','VCS','user-command']) {
  assert.equal(commandDisplay(value,value,shortcutLabels),value);
  assert.equal(scopeDisplay(value,shortcutLabels),value);
}
console.log('Shortcut display runtime PASS: command/scope consumers, Chinese labels and unchanged technical/custom fallbacks.');
const start = grid.indexOf('function gridDisplay(');
const end = grid.indexOf('\n}\n', start) + 3;
assert.ok(start >= 0 && end > start);
const context = {window: {rstudioDisplayMessages: labels}};
vm.createContext(context);
vm.runInContext(grid.slice(start, end), context);
function evaluate(code, values = {}) { Object.assign(context, values); return vm.runInContext(code, context); }
const all = grid.match(/val\.textContent = gridDisplay\("all"[^;]+;/)[0];
const val = {};
evaluate(all, {val});
assert.equal(val.textContent, '全部');
const statusStart = grid.indexOf('   var text = gridDisplay("showing"');
const statusEnd = grid.indexOf('   if (textEl)', statusStart);
const status = grid.slice(statusStart, statusEnd);
assert.ok(statusStart >= 0 && statusEnd > statusStart);
// The newer grid retains the absolute sort column even when hidden.
const supportsHiding = grid.includes('var hiddenColumnsText = function(');
if (supportsHiding) {
  context.hiddenColumns = new Set();
  for (const name of ['hiddenColumnsText','isColumnHidden','columnNameForAbs','updateSidebarHiddenState'])
    loadFunction(name);
  evaluate(grid.slice(grid.indexOf('var escapeHtml = function('), grid.indexOf('var showError = function(')));
  const cell = '  A  B\t\r\n\\n<dbl> ';
  assert.equal(context.escapeCellHtml(cell),
    '  A  B<span class="escapedChar">\\t</span><span class="escapedChar">\\r</span><span class="escapedChar">\\n</span>\\n&lt;dbl&gt; ');
  assert.equal(context.highlightSearchMatch(' All\tNA ', '\tNA', 4),
    ' All<span class="searchMatch"><span class="escapedChar">\\t</span>NA</span> ');
}
evaluate(status, {first:1,last:11,activeRows:3386,filteredRows:3386,totalRows:3386,totalCols:2,visibleColumnRangeText:()=>''});
assert.equal(context.text, '显示第 1 至 11 条，共 3,386 条记录，2 列');
if (supportsHiding) {
  context.hiddenColumns.add(1);
  evaluate(status);
  assert.equal(context.text, '显示第 1 至 11 条，共 3,386 条记录，2 列（已隐藏 1 列）');
  context.hiddenColumns.clear();
}
evaluate(status, {first:0,last:0,activeRows:0,filteredRows:0,totalRows:5,totalCols:1});
assert.match(context.text, /共 0 条记录.*筛选前共 5 条记录.*1 列/);
const sample = {BCofLRet:0.05,CCofLRet:0.10,type:'<dbl>',Preference:'air_formatter_require_toml',Source:'project',Value:'true',text:'All',other:'NA'};
const before=JSON.stringify(sample);
const unique=grid.match(/catText = gridDisplay\("unique"[^;]+;/)[0];
evaluate(unique,{summary:{col_n_unique:304}});
assert.equal(context.catText,'304 个唯一值');
const top=grid.match(/catText \+= gridDisplay\("top"[\s\S]+?;/)[0];
evaluate(top,{summary:{col_top_value:sample.Value},topPct:35});
assert.equal(context.catText,'304 个唯一值 · 最高频：true（35%）');
const na=grid.match(/naEl\.textContent = gridDisplay\("na"[^;]+;/)[0];
const naEl={};evaluate(na,{naEl,naPct:0.1});assert.equal(naEl.textContent,'NA：<1%');
const range=grid.match(/gridDisplay\("range",[^\n]+?\)\)\]/)[0].slice(0,-1);
assert.equal(evaluate(range,{lo:0.05,hi:0.1,formatCompactNum:n=>n.toFixed(2)}),'范围：0.05–0.10');
const count=grid.match(/gridDisplay\("count",[^\n]+?pct\)/)[0];
assert.equal(evaluate(count,{count:40,pct:'1.2'}),'数量：40（1.2%）');
const columns=grid.match(/toggleLabel\.textContent = gridDisplay\(totalCols === 1[^;]+;/)[0];
const toggleLabel={};evaluate(columns,{toggleLabel,totalCols:2});assert.equal(toggleLabel.textContent,'2 列');
evaluate(columns,{toggleLabel,totalCols:1});assert.equal(toggleLabel.textContent,'1 列');
assert.equal(JSON.stringify(sample),before);
assert.ok(grid.includes('labels[bin] === null ? "NA" : String(labels[bin])'));
assert.ok(grid.includes('document.createTextNode(headlineLines[li])'));
// Execute the real DOM-producing statistics, indicator and help functions.
function element(tag) {
  const e={tag,children:[],attrs:{},textContent:'',style:{},classList:{toggle(){},contains(){return false;}},
    appendChild(child){this.children.push(child);return child;},setAttribute(k,v){this.attrs[k]=v;},
    addEventListener(){},focus(){}};
  Object.defineProperty(e,'firstChild',{get(){return this.children[0];}});
  return e;
}
context.document={createElement:element,createTextNode:text=>({textContent:text})};
function loadFunction(name) {
  const begin=grid.indexOf('var '+name+' = function(');
  assert.ok(begin>=0,name);
  const finish=grid.indexOf('\n};',begin)+3;
  assert.ok(finish>begin,name);
  evaluate(grid.slice(begin,finish));
}
loadFunction('formatStatValue');loadFunction('renderColumnStats');
const statistics={n_unique:1308,min:-0.224,max:0.349,mean:-0.000232,median:0,sd:0.022};
const statisticsBefore=JSON.stringify(statistics);
const statsContainer=element('div');
context.renderColumnStats(statsContainer,statistics,'numeric');
assert.deepEqual(statsContainer.children[0].children.map(row=>row.children[0].textContent),['唯一值数','最小值','最大值','均值','中位数','标准差']);
assert.equal(statsContainer.children[0].children[0].children[1].textContent,(1308).toLocaleString());
assert.equal(JSON.stringify(statistics),statisticsBefore);
const factorContainer=element('div');
context.renderColumnStats(factorContainer,{top_levels:['All','TRUE','<dbl>','BCofLRet'],top_counts:[4,3,2,1]},'factor');
assert.deepEqual(factorContainer.children[0].children.map(row=>row.children[0].textContent),['All','TRUE','<dbl>','BCofLRet']);
const boolContainer=element('div');context.renderColumnStats(boolContainer,{n_true:3,n_false:2},'boolean');
assert.deepEqual(boolContainer.children[0].children.map(row=>row.children[0].textContent),['TRUE','FALSE']);
loadFunction('applySidebarEntryIndicators');
const parts={'.sidebar-col-name':{textContent:'BCofLRet'},'.sidebar-pin-icon':element('span'),'.sidebar-sort-icon':element('span'),'.sidebar-filter-icon':element('span')};
const entry={...element('div'),getAttribute:()=> '1',querySelector:key=>parts[key]};
if (supportsHiding) {
  parts['.sidebar-eye-icon']=element('button');
  parts['.sidebar-col-header']=element('button');
}
Object.assign(context,{pinnedColumns:new Set(),sortColumn:1,sortDirection:'asc',cachedFilterValues:{},describeFilterValue:v=>v});
context.applySidebarEntryIndicators(entry);
assert.equal(parts['.sidebar-sort-icon'].title,'按列 BCofLRet 降序排序');
assert.equal(parts['.sidebar-sort-icon'].attrs['aria-label'],parts['.sidebar-sort-icon'].title);
assert.equal(parts['.sidebar-filter-icon'].title,'筛选此列');
assert.equal(parts['.sidebar-pin-icon'].title,'固定列');
context.sortDirection='desc';context.applySidebarEntryIndicators(entry);
assert.equal(parts['.sidebar-sort-icon'].title,'取消列 BCofLRet 的排序');
context.sortDirection='';context.cachedFilterValues[1]='All';context.applySidebarEntryIndicators(entry);
assert.equal(parts['.sidebar-sort-icon'].title,'按列 BCofLRet 升序排序');
assert.equal(parts['.sidebar-filter-icon'].title,'已筛选：All');
assert.equal(context.cachedFilterValues[1],'All');assert.equal(parts['.sidebar-col-name'].textContent,'BCofLRet');
const sortBegin=grid.indexOf('   var sortText = "";');
const sortEnd=grid.indexOf('   setSortStatus(sortText);',sortBegin)+'   setSortStatus(sortText);'.length;
if (supportsHiding) {
  const eye=parts['.sidebar-eye-icon'], header=parts['.sidebar-col-header'];
  const toggle=element('button'), hiddenCount=element('span');
  context.document.querySelector=key=>key.endsWith('-eye') ? toggle : hiddenCount;
  context.updateSidebarHiddenState();
  assert.equal(eye.title,'隐藏列');
  assert.equal(eye.attrs['aria-label'],'隐藏列 BCofLRet');
  assert.equal(toggle.title,'隐藏所有列');
  context.hiddenColumns.add(1);
  context.applySidebarEntryIndicators(entry);
  context.updateSidebarHiddenState();
  assert.equal(eye.attrs['aria-pressed'],'true');
  assert.equal(eye.attrs['aria-label'],'显示列 BCofLRet');
  assert.equal(header.attrs['aria-label'],'显示并滚动到列 BCofLRet');
  assert.equal(toggle.title,'显示所有列');
  assert.equal(hiddenCount.textContent,'（已隐藏 1 列）');
  let result;
  evaluate(grid.slice(sortBegin,sortEnd), {sortColumn:1,sortDirection:'desc',cols:[{col_name:'visible'}],
    posForAbsColIndex:()=>-1,sidebarIndexByAbs:{1:0},sidebarListCols:[{col_name:'All'}],
    columnNamesCache:['NA'],setSortStatus:text=>{result=text;}});
  assert.equal(result,'排序依据：All（降序）');
  context.sidebarIndexByAbs={};
  assert.equal(context.columnNameForAbs(1),'NA');
  assert.equal(context.columnNameForAbs(2),'第 2 列');
  assert.deepEqual([...context.hiddenColumns],[1]);
  context.hiddenColumns.clear();
}
for(const [direction,display] of [['asc','升序'],['desc','降序']]) {
  let result;
  evaluate(grid.slice(sortBegin,sortEnd),{sortColumn:1,sortDirection:direction,cols:[{col_name:'BCofLRet'}],posForAbsColIndex:()=>0,setSortStatus:text=>{result=text;}});
  assert.equal(result,'排序依据：BCofLRet（'+display+'）');assert.equal(context.sortDirection,direction);
}
context.hideSidebarHelp=()=>{};loadFunction('buildSidebarHelpOverlay');
const help=context.buildSidebarHelpOverlay();
function allText(node){return String(node.textContent||'')+ (node.children||[]).map(allText).join('\n');}
const helpText=allText(help);
if (supportsHiding) {
  assert.match(helpText,/列的可见性/);
  assert.match(helpText,/按 H/);
  assert.doesNotMatch(helpText,/Visibility|eye icon/);
}
for(const heading of ['列摘要','列标题','迷你图','摘要行','筛选','详细统计'])assert.ok(helpText.includes(heading),heading);
assert.ok(helpText.includes('有限数值'));assert.ok(helpText.includes('按需计算'));assert.ok(!helpText.includes('Column summaries'));
context.window.rstudioDisplayMessages={};
if (supportsHiding) {
  context.hiddenColumns.add(1);
  assert.equal(context.hiddenColumnsText(),' (1 hidden)');
  assert.ok(allText(context.buildSidebarHelpOverlay()).includes('Visibility'));
}
const englishStats=element('div');context.renderColumnStats(englishStats,statistics,'numeric');
assert.equal(englishStats.children[0].children[0].children[0].textContent,'Unique');
assert.ok(allText(context.buildSidebarHelpOverlay()).includes('Column summaries'));
context.cachedFilterValues={};context.applySidebarEntryIndicators(entry);
assert.equal(parts['.sidebar-filter-icon'].title,'Filter column');
console.log('Data Viewer detail DOM fixtures PASS: stats, help, sort/filter/pin tooltips, literal data and English fallback.');
evaluate(columns,{toggleLabel,totalCols:1});assert.equal(toggleLabel.textContent,'1 column');
evaluate(columns,{toggleLabel,totalCols:2});assert.equal(toggleLabel.textContent,'2 columns');
assert.equal(evaluate('gridDisplay("range", "Range: {0} to {1}", "0.05", "0.10")'),'Range: 0.05 to 0.10');
assert.equal(evaluate('gridDisplay("top", "top: {0}", "$&<dbl>")'),'top: $&<dbl>');
console.log('Data Viewer consuming-path fixtures PASS: dynamic status/columns/range/count/unique/top/NA, literal data and English fallback.');
