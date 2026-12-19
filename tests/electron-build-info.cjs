// Compare the literal metadata produced by upstream's build-info.ts.in.
// Don't evaluate either main process or modify the generated JavaScript.
const fs = require('node:fs');
const assert = require('node:assert/strict');
const [official, localized, manifestPath] = process.argv.slice(2);
const manifest = JSON.parse(fs.readFileSync(manifestPath, 'utf8').replace(/^\uFEFF/, ''));
function info(file) {
  const text = fs.readFileSync(file, 'utf8');
  const matches = [...text.matchAll(/\{RSTUDIO_VERSION:"[^"]+",RSTUDIO_BUILD_DATE:[^{}]+?RSTUDIO_RELEASE_NAME:"[^"]+"\}/g)];
  assert.equal(matches.length, 1, 'Expected a single upstream build-info object');
  const fields = JSON.parse(matches[0][0].replace(/([,{])(RSTUDIO_[A-Z_]+):/g, '$1"$2":'));
  assert.equal(fields.RSTUDIO_VERSION, manifest.productVersion);
  assert.equal(fields.RSTUDIO_GIT_COMMIT, manifest.upstream.commit);
  assert.equal(fields.RSTUDIO_PACKAGE_OS, 'windows');
  return fields;
}
const expected = info(official);
assert.deepEqual(info(localized), expected);
console.log('PASS: Electron metadata matches the official ' + expected.RSTUDIO_VERSION + ' ' + expected.RSTUDIO_RELEASE_NAME + ' build.');
