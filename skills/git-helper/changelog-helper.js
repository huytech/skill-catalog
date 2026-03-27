const fs = require('fs')

const content = fs.readFileSync('CHANGELOG.md', 'utf8')
const lines = content.split(/\r?\n/).slice(0, 40)
console.log(lines.join('\n'))
