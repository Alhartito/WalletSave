const fs = require('fs');
const path = require('path');
function walk(dir) {
  let results = [];
  const list = fs.readdirSync(dir);
  list.forEach(file => {
    file = dir + '/' + file;
    const stat = fs.statSync(file);
    if (stat && stat.isDirectory() && !file.includes('node_modules')) {
      results = results.concat(walk(file));
    } else if (file.endsWith('.js')) {
      results.push(file);
    }
  });
  return results;
}
const files = walk('./server');
const strings = {};
files.forEach(file => {
  const content = fs.readFileSync(file, 'utf8');
  const regex = /["']([^"']+)["']/g;
  let match;
  while ((match = regex.exec(content)) !== null) {
    strings[match[1]] = (strings[match[1]] || 0) + 1;
  }
});
const sorted = Object.entries(strings).sort((a, b) => b[1] - a[1]);
console.log(sorted.filter(s => s[1] >= 4 && s[1] <= 15));
