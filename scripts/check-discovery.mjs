import {readFileSync as read, lstatSync} from 'node:fs';
import assert from 'node:assert/strict';
import {createHash} from 'node:crypto';

const text = path => read(path,'utf8');
const m = JSON.parse(text('raptor.json'));
const fixed = {
  schemaVersion:'1.0', id:'raptor-portfolio', name:'Raptor Portfolio',
  author:'RaptorZenith', publisher:'RAPTOR', type:'web', category:'web',
  repository:'raptorzenith/Raptor-Portfolio', website:'https://www.raptordev.eu',
  sourceEntry:'index.html', languages:['fr'], platforms:['web'],
  license:'LicenseRef-RAPTOR-Proprietary', dependencies:['Navigateur web moderne'],
  links:{documentation:'docs/RAPTOR_HUB.md',issues:'https://github.com/raptorzenith/Raptor-Portfolio/issues',changelog:'CHANGELOG.md',launch:null},
  capabilities:{portable:false,installable:false,launchable:false,updatable:false,
    uninstallable:false,repairable:false,requiresAdmin:false,offline:true}
};
for (const [k,v] of Object.entries(fixed)) assert.deepEqual(m[k],v,k);
for (const lang of ['fr','en']) assert.ok(m.description[lang].trim());
const semver=/^(0|[1-9]\d*)\.(0|[1-9]\d*)\.(0|[1-9]\d*)(?:-(alpha|beta|nightly)\.(0|[1-9]\d*))?$/;
assert.match(m.version,semver);
const channel=m.version.match(semver)[4] || 'stable';
assert.equal(m.channel,channel);
assert.equal(m.status,channel==='stable'?'stable':'development');
const tag='v'+m.version;
assert.deepEqual(m.distribution,{provider:'github-releases',releaseTag:tag,packages:[]});
if (process.env.GITHUB_REF_TYPE==='tag') assert.equal(process.env.GITHUB_REF_NAME,tag);
assert.equal(text(m.links.changelog).match(/^## (\S+)/m)?.[1],m.version);
assert.ok(text('LICENSE').includes('RaptorZenith'));
assert.ok(text(m.links.documentation).includes(m.id));
const base='assets/raptor/';
assert.deepEqual(m.assets,{icon:base+'icon.png',vector:base+'icon.svg',banner:base+'banner.png',
  cover:base+'cover.png',screenshots:[base+'screenshots/accueil.png']});
assert.equal(text(m.assets.vector),text('mark.svg'));
for(const [file,w,h] of [[m.assets.icon,512,512],[m.assets.banner,1920,600],
  [m.assets.cover,600,800],[m.assets.screenshots[0],1920,1080]]){
  const b=read(file);
  assert.equal(b.subarray(0,8).toString('hex'),'89504e470d0a1a0a');
  assert.deepEqual([b.readUInt32BE(16),b.readUInt32BE(20)],[w,h],file);
}
const html=text(m.sourceEntry);
for(const [,path] of html.matchAll(/(?:href|src)="([^"]+)"/g)){
  if(path.startsWith('#')) assert.ok(html.includes('id="'+path.slice(1)+'"'),path);
  else {
    assert.match(path,/^[\w-]+\.[a-z]+$/);
    assert.ok(lstatSync(path).isFile(),path);
  }
}
const pins=JSON.parse(text('scripts/downloads.json'));
assert.deepEqual(Object.keys(pins).sort(),['Raptor-Luncher.zip','Raptor-Monitor.zip']);
for(const [file,hash] of Object.entries(pins)){
  assert.ok(html.includes('href="'+file+'" download'));
  assert.equal(createHash('sha256').update(read(file)).digest('hex'),hash,file);
}
console.log(m.id,tag,'OK');
