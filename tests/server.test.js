const test=require('node:test'),assert=require('node:assert/strict');
process.env.JWT_SECRET='local-test-secret-long-enough-to-sign-tokens';
const app=require('../server');
async function withServer(fn){const s=app.listen(0);await new Promise(r=>s.once('listening',r));try{await fn('http://127.0.0.1:'+s.address().port);}finally{await new Promise(r=>s.close(r));}}
test('health endpoint returns service status',()=>withServer(async base=>{const r=await fetch(base+'/api/health');assert.equal(r.status,200);const d=await r.json();assert.ok(['ok','degraded'].includes(d.status));assert.ok(Object.hasOwn(d,'database'));}));
test('unknown API endpoints return JSON 404',()=>withServer(async base=>{const r=await fetch(base+'/api/no-such-endpoint');assert.equal(r.status,404);assert.equal((await r.json()).error,'API route not found.');}));