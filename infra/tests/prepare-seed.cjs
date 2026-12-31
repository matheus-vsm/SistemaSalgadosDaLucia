// Somente no checkout descartável do CI, antes de construir a imagem de teste.
const {readdirSync, copyFileSync, constants} = require('node:fs');
const assert = require('node:assert/strict');

const migrations = 'backend/src/main/resources/db/migration';
const seeds = readdirSync('infra/seed').filter(name => name.endsWith('.sql'));
assert.equal(seeds.length, 1, 'Esperado um único SQL de demonstração em infra/seed');
assert.match(seeds[0], /^Vx__.+\.sql$/, 'O SQL em infra/seed deve usar o prefixo Vx__');
const suffix = seeds[0].slice('Vx__'.length);
const pattern = /^V(\d+)__(.+\.sql)$/;
const versions = readdirSync(migrations).filter(name => name.endsWith('.sql')).map(name => {
    assert.match(name, pattern);
    const [, version, description] = name.match(pattern);
    assert.notEqual(description, suffix, 'A massa opcional já está nas migrações da aplicação');
    return Number(version);
});
const target = `${migrations}/V${Math.max(0, ...versions) + 1}__${suffix}`;
copyFileSync(`infra/seed/${seeds[0]}`, target, constants.COPYFILE_EXCL);
console.log('Migração de teste:', target);
