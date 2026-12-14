#!/usr/bin/env node
// The rules host for the Godot client. It loads the built web game (index.html) into a Node vm with the same small fake
// browser the tests use, adds inside.js, and then answers one JSON command per line on stdin with one JSON line on stdout.
//
//   node godot/bridge/host.js [path/to/index.html]
//   > {"id":1,"cmd":"load_json","save":{...}}
//   < {"id":1,"ok":true,"data":{},"events":[...],"state":{...}}
//
// Commands: hello, state, new_game, load_json {save}, load_code {code}, export, press {a,k}. See inside.js.
// Anything the game prints goes to stderr, so stdout carries only replies.
const path=require('path'), readline=require('readline');
const out=process.stdout.write.bind(process.stdout);
console.log=console.info=console.warn=(...a)=>process.stderr.write(a.join(' ')+'\n');
if(process.argv[2]) process.env.LOTD_HTML=path.resolve(process.argv[2]);
let ctx;
try{ ctx=require('../../tests/load-game')([path.relative(path.join(__dirname,'..','..','tests'),path.join(__dirname,'inside.js'))]); }
catch(e){ out(JSON.stringify({id:0,ok:false,error:'The game failed to load: '+(e.stack||e)})+'\n'); process.exit(1); }
out(JSON.stringify({id:0,ok:true,ready:true})+'\n');
const rl=readline.createInterface({input:process.stdin,terminal:false});
rl.on('line',line=>{
  if(!line.trim()) return;
  let cmd, res;
  try{ cmd=JSON.parse(line); }catch(e){ out(JSON.stringify({id:null,ok:false,error:'Bad JSON'})+'\n'); return; }
  if(cmd.cmd==='quit'){ out(JSON.stringify({id:cmd.id,ok:true})+'\n',()=>process.exit(0)); rl.close(); return; }   // exit once the pipe has every answer
  try{ res=ctx.__bridge.handle(cmd); }catch(e){ res={ok:false,error:String(e&&e.stack||e)}; }
  res.id=cmd.id; out(JSON.stringify(res)+'\n');
});
rl.on('close',()=>out('',()=>process.exit(0)));
