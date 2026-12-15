#!/usr/bin/env node
// Translates the game's JavaScript (src/*.js, in the build's order, and godot/bridge/inside.js) into GDScript, one
// class per file (godot/game/<file>.gd, class L_<File>), for the GDScript rules port (docs/design/07-godot.md).
//
//   node godot/port/js2gd.js                 every file
//   node godot/port/js2gd.js game-data.js    one file (the symbol table still reads all of them)
//
// Semantics that differ between the languages go through the runtime godot/game/j.gd (class J): JavaScript's
// truthiness, + on strings, strict equality across types, number to string, object keys always strings in their JS
// order, arrays and strings with the same method names, regexes, sorting (stable, comparator), JSON as JavaScript
// writes it. Every number is a float, as in JavaScript. Closures that change a captured variable get it in a box (a
// one-element array), because GDScript lambdas capture by value. Expressions that JavaScript evaluates lazily (a || b,
// a && b, c ? a : b) stay lazy: as GDScript's ternary when that is enough, or lowered into statements with temporaries.
// The output is generated: fix the translator, not the .gd files, until the port is checked (07-godot.md).
'use strict';
const acorn=require('./vendor/acorn.js');
const fs=require('fs'), path=require('path');
const ROOT=path.join(__dirname,'..','..'), SRC=path.join(ROOT,'src'), OUT=path.join(ROOT,'godot','game');

const ORDER=fs.readFileSync(path.join(SRC,'index.template.html'),'utf8').match(/@@include (\S+\.js)/g).map(x=>x.split(' ')[1]);
const FILES=ORDER.map(f=>({f,src:path.join(SRC,f)})).concat([{f:'inside.js',src:path.join(ROOT,'godot','bridge','inside.js')}]);
// the Node tests (R52): tests/game-tests.js, tests/replay-log.js and tests/groups in their order, translated into
// godot/tests/ (classes LT_*), each file's names its own; godot/tests/test_order.gd runs src and then them
const TDIR=path.join(ROOT,'tests'), TOUT=path.join(ROOT,'godot','tests');
const TFILES=['game-tests.js','replay-log.js','balance-test.js'].map(f=>({f,src:path.join(TDIR,f),test:true,pub:f==='replay-log.js'}))   // replay-log.js's LOTD_REPLAY is a page global, as in the browser
  .concat(JSON.parse(fs.readFileSync(path.join(TDIR,'game-tests.js'),'utf8').match(/const FILES=(\[[^\]]*\])/)[1]).map(f=>({f:'groups/'+f,src:path.join(TDIR,'groups',f),test:true})));
FILES.push(...TFILES);
const clsName=f=>(f.startsWith('groups/')||/^(game-tests|replay-log|balance-test)\.js$/.test(f)?'LT_':'L_')+f.replace(/^groups\//,'').replace(/\.js$/,'').split(/[-_.]/).map(w=>w[0].toUpperCase()+w.slice(1)).join('');

// names GDScript keeps for itself (keywords, global functions, built-in types and classes): ours get a trailing _
const RESERVED=new Set(('if elif else for while match when break continue pass return class class_name extends is in as self super signal func static const enum var breakpoint preload await yield assert void PI TAU INF NAN and or not true false null '+
  'abs absf absi acos acosh angle_difference asin asinh atan atan2 atanh bezier_derivative bezier_interpolate bytes_to_var ceil ceilf ceili clamp clampf clampi cos cosh cubic_interpolate db_to_linear deg_to_rad ease error_string exp floor floorf floori fmod fposmod hash instance_from_id inverse_lerp is_equal_approx is_finite is_inf is_instance_id_valid is_instance_valid is_nan is_same is_zero_approx lerp lerp_angle lerpf linear_to_db log max maxf maxi min minf mini move_toward nearest_po2 pingpong posmod pow print print_rich printerr prints printt push_error push_warning rad_to_deg rand_from_seed randf randf_range randfn randi randi_range randomize remap rid_allocate_id rid_from_int64 rotate_toward round roundf roundi seed sign signf signi sin sinh smoothstep snapped snappedf snappedi sqrt step_decimals str str_to_var tan tanh type_convert type_string typeof var_to_bytes var_to_str weakref wrap wrapf wrapi Color Vector2 Vector3 Vector4 Rect2 Transform2D Plane Quaternion Basis Transform3D Projection RID Callable Signal Dictionary Array String StringName NodePath Object PackedByteArray PackedInt32Array PackedFloat32Array PackedStringArray int float bool char len range load inst_to_dict dict_to_inst get_stack print_debug print_stack convert '+
  'Node Node2D Node3D Engine OS Time JSON Input IP Image Label Button Timer Tween Marshalls ResourceLoader ClassDB Performance Geometry2D Geometry3D Theme Font Texture Mesh Camera3D Light3D Sprite2D Area2D AudioServer DisplayServer RenderingServer TranslationServer EditorInterface Range Window Viewport Control Container Panel Script Resource RefCounted Callable RegEx RegExMatch FileAccess DirAccess Thread Mutex Semaphore Expression HTTPRequest Crypto HashingContext JavaClassWrapper JavaScriptBridge GDScript ProjectSettings Shader Material Environment Sky World3D J L').split(/\s+/));
const gdName=n=>n==='_'?'_u':RESERVED.has(n)?n+'_':n.replace(/\$/g,'_S');
const num=v=>{ if(!isFinite(v)) return isNaN(v)?'NAN':(v>0?'INF':'-INF'); let s=String(v); if(/e/.test(s)){ s=v.toExponential().replace(/e\+?/,'e'); return s.includes('.')?s:s.replace('e','.0e'); } return /\./.test(s)?s:s+'.0'; };
const str=s=>JSON.stringify(s).replace(/[\u2028\u2029]/g,c=>c==='\u2028'?'\\u2028':'\\u2029');

// ------------------------------------------------------------------ the symbol table: every top-level name, by file
const SHARED=new Map();   // name -> {file, cls, kind:'func'|'var'}: the page's globals
// inside.js's names are its own (one closure): they win inside inside.js, and no other file sees them
let CUR=null, PROF=false, PRN=0;
const GLOBALS={get:n=>CUR&&CUR.own&&CUR.own.has(n)?CUR.own.get(n):SHARED.get(n), has:n=>!!(CUR&&CUR.own&&CUR.own.has(n))||SHARED.has(n)};
const PARSED=[];
for(const F of FILES){
  const code=fs.readFileSync(F.src,'utf8');
  const ast=acorn.parse(code,{ecmaVersion:'latest',sourceType:'script'});
  F.cls=clsName(F.f); F.ast=ast; F.code=code; PARSED.push(F);
  const top=ast.body.length===1&&ast.body[0].type==='ExpressionStatement'&&ast.body[0].expression.type==='CallExpression'&&/Function/.test(ast.body[0].expression.callee.type)?ast.body[0].expression.callee.body.body:ast.body;
  const REG=top!==ast.body||F.test&&!F.pub?(F.own=new Map()):SHARED; CUR=F;
  F.top=top;   // inside.js is one big (()=>{ ... })(): its body is the file's top level
  for(const n of top){
    if(n.type==='FunctionDeclaration') REG.set(n.id.name,{file:F.f,cls:F.cls,kind:'func',node:n});
    else if(n.type==='VariableDeclaration') for(const d of n.declarations){
      if(d.id.type==='Identifier'&&n.kind==='const'&&d.init&&/^(ArrowFunctionExpression|FunctionExpression)$/.test(d.init.type)) REG.set(d.id.name,{file:F.f,cls:F.cls,kind:'func',node:d.init});
      else for(const id of patternNames(d.id)) REG.set(id,{file:F.f,cls:F.cls,kind:'var'});
    }
  }
}
// functions written by hand in GDScript (R51): the translation calls these instead (and keeps its own as name__js)
const NATIVE={
  'inside.js':{view0:'L_PageReader.view0',markIcons:'L_PageReader.mark_icons',plain:'L_PageReader.plain'},
  'ui-codex.js':{cxHash:'L_Native.cxHash'},
  'game-player.js':{titlesGot:'L_Native.titlesGot'},
};

// ------------------------------------------------------------------ data out (R50): the fixed tables to godot/data/*.json
// Every object or array literal in a file's top-level code (not inside a function) that holds only fixed values
// (strings, finite numbers, booleans, null, and more of the same) and is at least DATA_MIN characters as JSON is taken
// out of the code: its value goes to godot/data/<file>.json under a name (the variable it is assigned to, with the
// path inside it for a table that is only partly fixed), and the code reads it back with J.data(file, name).
const DATA_MIN=200, DATA={};
const hasDecimal=v=>typeof v==='number'?!Number.isInteger(v):v&&typeof v==='object'?Object.values(v).some(hasDecimal):false;   // Godot's own JSON reads the rest exactly
function isStatic(n){
  if(!n) return false;
  switch(n.type){
    case 'Literal': return !n.regex&&n.bigint===undefined&&(typeof n.value!=='number'||isFinite(n.value));
    case 'TemplateLiteral': return n.expressions.length===0;
    case 'UnaryExpression': return n.operator==='-'&&n.argument.type==='Literal'&&typeof n.argument.value==='number'&&n.argument.value!==0;
    case 'ArrayExpression': return n.elements.every(x=>x&&x.type!=='SpreadElement'&&isStatic(x));
    case 'ObjectExpression': return n.properties.every(p=>p.type==='Property'&&p.kind==='init'&&!p.computed&&!p.method&&!p.shorthand&&propKey(p)!=='__proto__'&&isStatic(p.value));
  }
  return false;
}
const propKey=p=>p.key.type==='Identifier'?p.key.name:String(p.key.value);
const memberName=n=>n.type==='Identifier'?n.name:n.type==='MemberExpression'&&!n.computed?memberName(n.object)+(memberName(n.object)?'.'+n.property.name:''):'';
for(const F of PARSED){
  if(F.test) continue;
  CUR=F; const stem=F.f.replace(/\.js$/,'').replace(/[-.]/g,'_'), table={};
  (function w(x,label){
    if(!x||typeof x.type!=='string'||/Function/.test(x.type)||x.type==='ClassBody') return;
    if(x.type==='VariableDeclarator'&&x.id.type==='Identifier'){ w(x.init,x.id.name); return; }
    if(x.type==='AssignmentExpression'){ w(x.left,label); w(x.right,memberName(x.left)||label); return; }
    if(x.type==='CallExpression'&&x.callee.type==='MemberExpression'){   // Object.assign(KITS, {...}), STORY.push({...}): named for the table they go into
      const into=memberName(x.callee.object)==='Object'&&x.arguments[0]?memberName(x.arguments[0]):memberName(x.callee.object);
      if(into&&into!=='Object'){ w(x.callee,label); x.arguments.forEach(a=>w(a,into+'+')); return; }
      if(x.callee.object.type==='ArrayExpression'){   // [[k,v],...].forEach(([k,v])=>TR_DICT.set(k,v)): named for the table the callback writes to
        let into2=''; (function f(y){ if(into2||!y||typeof y.type!=='string') return;
          if(y.type==='CallExpression'&&y.callee.type==='MemberExpression'&&y.callee.object.type==='Identifier'&&GLOBALS.has(y.callee.object.name)) { into2=y.callee.object.name; return; }
          for(const k in y){ const v=y[k]; if(Array.isArray(v)) v.forEach(f); else if(v&&typeof v.type==='string') f(v); } })({type:'X',a:x.arguments});
        if(into2){ w(x.callee.object,into2+'+'); x.arguments.forEach(a=>w(a,label)); return; }
      }
    }
    if((x.type==='ObjectExpression'||x.type==='ArrayExpression')&&isStatic(x)){
      const v=Function('"use strict";return ('+F.code.slice(x.start,x.end)+')')(), s=JSON.stringify(v);
      if(s.length<DATA_MIN) return;
      let k=label||'_', i=2; if(k in table){ while((k+'#'+i) in table) i++; k+='#'+i; }
      table[k]=v; const {start,end}=x; for(const key of Object.keys(x)) delete x[key];
      Object.assign(x,{type:'DataRef',file:stem,key:k,start,end});
      return;
    }
    if(x.type==='ObjectExpression'){ for(const p of x.properties){ if(p.type!=='Property'){ w(p,label); continue; } if(p.computed) w(p.key,label); w(p.value,label?label+'.'+(p.computed?'[]':propKey(p)):label); } return; }
    if(x.type==='ArrayExpression'){ x.elements.forEach((e,i)=>w(e,label?label+'['+i+']':label)); return; }
    for(const k in x){ const v=x[k]; if(Array.isArray(v)) v.forEach(y=>y&&typeof y.type==='string'&&w(y,label)); else if(v&&typeof v.type==='string') w(v,label); }
  })({type:'Program',body:F.top},null);
  if(Object.keys(table).length) DATA[stem]=table;
}
// top-level functions that some file assigns a new function to (inside.js wraps log, sfx...): they live in a static var
// holding a Callable, set to the function at load, and are called through J.fcall
for(const F of PARSED){
  CUR=F;
  (function w(x){ if(!x||typeof x.type!=='string') return;
    if(x.type==='AssignmentExpression'&&x.left.type==='Identifier'){ const g=GLOBALS.get(x.left.name); if(g&&g.kind==='func'){ g.kind='var'; g.reassigned=true; } }
    for(const k in x){ const v=x[k]; if(Array.isArray(v)) v.forEach(y=>y&&typeof y.type==='string'&&w(y)); else if(v&&typeof v.type==='string') w(v); } })(F.ast);
}
// property names some object reads through a getter (get x(){}, Object.defineProperty): J.g keeps those
const GETTERS=new Set();
const SK=k=>GETTERS.has(k)?'J.sk_acc(':'J.sk(';   // o.k = v: through a setter where some object defines one for that name
for(const F of PARSED){
  (function w(x){ if(!x||typeof x.type!=='string') return;
    if(x.type==='Property'&&x.kind==='get'&&!x.computed) GETTERS.add(x.key.type==='Identifier'?x.key.name:String(x.key.value));
    if(x.type==='CallExpression'&&x.callee.type==='MemberExpression'&&x.callee.property.name==='defineProperty'&&x.arguments[1]&&x.arguments[1].type==='Literal') GETTERS.add(String(x.arguments[1].value));
    for(const k in x){ const v=x[k]; if(Array.isArray(v)) v.forEach(y=>y&&typeof y.type==='string'&&w(y)); else if(v&&typeof v.type==='string') w(v); } })(F.ast);
}
// The commonest runtime calls, written out in place when their operand is a plain name (a GDScript call costs more than
// the test itself): truthiness, === against a literal, reading a property of a Dictionary.
const SIMPLE='(?!(?:null|true|false|INF|NAN|PI)\\b)([A-Za-z_]\\w*(?:\\.[A-Za-z_]\\w*)?)', STRLIT='("(?:[^"\\\\]|\\\\.)*")', NUMLIT='(-?\\d+\\.\\d+(?:e-?\\d+)?)';
const INLINE=[
  [new RegExp('J\\.t\\('+SIMPLE+'\\)','g'),(m,x)=>'('+x+' is Array or '+x+' is Dictionary or ('+x+' and '+x+' == '+x+'))'],
  [new RegExp('J\\.eq\\('+SIMPLE+', '+STRLIT+'\\)','g'),(m,x,l)=>'('+x+' is String and '+x+' == '+l+')'],
  [new RegExp('J\\.eq\\('+STRLIT+', '+SIMPLE+'\\)','g'),(m,l,x)=>'('+x+' is String and '+x+' == '+l+')'],
  [new RegExp('J\\.eq\\('+SIMPLE+', '+NUMLIT+'\\)','g'),(m,x,l)=>'('+x+' is float and '+x+' == '+l+')'],
  [new RegExp('J\\.gi\\('+SIMPLE+', (\\d+)\\.0\\)','g'),(m,x,i)=>'('+x+'['+i+'] if '+x+' is Array and '+x+'.size() > '+i+' else '+m+')'],
  [new RegExp('J\\.length_\\('+SIMPLE+'\\)','g'),(m,x)=>'(float('+x+'.size()) if '+x+' is Array else '+m+')'],
  [new RegExp('J\\.g\\('+SIMPLE+', '+STRLIT+'\\)','g'),(m,x,k)=>GETTERS.has(JSON.parse(k))?m:'('+x+'.get('+k+') if '+x+' is Dictionary else '+m+')'],
];
const SK_LINE=new RegExp('^(\\t*)J\\.sk\\('+SIMPLE+', '+STRLIT+', (.*)\\)$');
const inlineLine=l=>{
  const sk=l.match(SK_LINE);   // o.k = v as a statement: a Dictionary takes it directly
  if(sk&&!GETTERS.has(JSON.parse(sk[3]))&&balanced(sk[4])) return sk[1]+'if '+sk[2]+' is Dictionary: '+sk[2]+'['+sk[3]+'] = '+inlineExpr(sk[4])+'\n'+sk[1]+'else: '+inlineExpr(l.trim());
  return inlineExpr(l); };
const inlineExpr=l=>{
  if(!/J\.(t|eq|g|gi|length_)\(/.test(l)) return l; for(const [re,f] of INLINE) l=l.replace(re,f); return l; };
const balanced=x=>{ let d=0, q=false; for(let i=0;i<x.length;i++){ const c=x[i]; if(q){ if(c==='\\') i++; else if(c==='"') q=false; continue; } if(c==='"') q=true; else if(c==='('||c==='['||c==='{') d++; else if(c===')'||c===']'||c==='}'){ if(--d<0) return false; } } return d===0&&!q; };
function patternNames(p,out=[]){
  if(!p) return out;
  if(p.type==='Identifier') out.push(p.name);
  else if(p.type==='ObjectPattern') p.properties.forEach(q=>patternNames(q.type==='RestElement'?q.argument:q.value,out));
  else if(p.type==='ArrayPattern') p.elements.forEach(q=>patternNames(q,out));
  else if(p.type==='AssignmentPattern') patternNames(p.left,out);
  else if(p.type==='RestElement') patternNames(p.argument,out);
  return out;
}

// ------------------------------------------------------------------ scope analysis: which locals a closure changes
// A local is boxed when a closure captures it and it is assigned anywhere after its declaration, or when a closure that
// captures it is made before the variable has its value (hoisted functions, a lambda that calls itself).
function analyze(fnNode){
  // returns Set of declaration nodes (by name within this function tree) that must be boxed: we key by the declaring
  // scope object and the name
  const boxed=new Set();
  const scopes=[];
  function declare(scope,name,info){ scope.vars.set(name,Object.assign({name,assigned:0,captured:false,declEnd:0,closureBefore:false},info)); }
  function lookup(name){ for(let i=scopes.length-1;i>=0;i--){ const v=scopes[i].vars.get(name); if(v) return {v,scope:scopes[i]}; } return null; }
  function visitFn(fn){
    const sc={fn:true,vars:new Map(),node:fn}; scopes.push(sc);
    for(const p of fn.params) for(const n of patternNames(p)) declare(sc,n,{param:true,declEnd:fn.start});
    if(fn.id&&fn.type==='FunctionExpression') declare(sc,fn.id.name,{declEnd:fn.start});
    hoistDecls(fn.body.type==='BlockStatement'?fn.body.body:[],sc);
    if(fn.body.type==='BlockStatement') fn.body.body.forEach(s=>visit(s)); else visit(fn.body);
    scopes.pop();
  }
  function hoistDecls(stmts,sc){
    for(const s of stmts){
      if(s.type==='FunctionDeclaration') declare(sc,s.id.name,{declEnd:-1,fdecl:true});
      if(s.type==='VariableDeclaration'&&s.kind==='var') for(const d of s.declarations) for(const n of patternNames(d.id)) declare(sc,n,{declEnd:d.end});
    }
  }
  function blockScope(stmts,f){ const sc={fn:false,vars:new Map()}; scopes.push(sc); hoistDecls(stmts,sc); f(sc); scopes.pop(); }
  function ref(name,node,isAssign){
    const r=lookup(name); if(!r) return;
    let inClosure=false; for(let i=scopes.length-1;i>=0&&scopes[i]!==r.scope;i--) if(scopes[i].fn) inClosure=true;
    if(inClosure){ r.v.captured=true; if(isAssign) r.v.assignedInClosure=true; if(node.start<r.v.declEnd||r.v.declEnd===-1) r.v.closureBefore=true; r.v.capturePos=Math.min(r.v.capturePos??Infinity,node.start); }
    if(isAssign&&!(r.v.initNode===node)) { r.v.assigned++; r.v.assignPositions=(r.v.assignPositions||[]).concat(node.start); }
  }
  function visit(n){
    if(!n||typeof n.type!=='string') return;
    switch(n.type){
      case 'FunctionDeclaration': visitFn(n); return;
      case 'FunctionExpression': case 'ArrowFunctionExpression': visitFn(n); return;
      case 'BlockStatement': blockScope(n.body,()=>n.body.forEach(visit)); return;
      case 'ForStatement': blockScope([],sc=>{ if(n.init) visit(n.init); visit(n.test); visit(n.update); visit(n.body); }); return;
      case 'ForOfStatement': case 'ForInStatement': blockScope([],sc=>{ visit(n.right); if(n.left.type==='VariableDeclaration'){ for(const d of n.left.declarations) for(const nm of patternNames(d.id)) declare(sc,nm,{declEnd:n.left.end}); } else visitAssignTarget(n.left); visit(n.body); }); return;
      case 'VariableDeclaration':
        for(const d of n.declarations){
          const names=patternNames(d.id);
          if(n.kind!=='var') for(const nm of names) declare(scopes[scopes.length-1],nm,{declEnd:d.end,isConst:n.kind==='const'});
          if(d.init) visit(d.init);
          visitPatternDefaults(d.id);
        }
        return;
      case 'Identifier': ref(n.name,n,false); return;
      case 'AssignmentExpression': visitAssignTarget(n.left); visit(n.right); return;
      case 'UpdateExpression': if(n.argument.type==='Identifier') ref(n.argument.name,n.argument,true); else visit(n.argument); return;
      case 'MemberExpression': visit(n.object); if(n.computed) visit(n.property); return;
      case 'Property': if(n.computed) visit(n.key); visit(n.value); return;
      case 'CatchClause': blockScope([],sc=>{ if(n.param) for(const nm of patternNames(n.param)) declare(sc,nm,{declEnd:n.param.end}); visit(n.body); }); return;
      case 'LabeledStatement': visit(n.body); return;
      case 'BreakStatement': case 'ContinueStatement': return;
    }
    for(const k in n){ if(k==='type'||k==='start'||k==='end') continue; const v=n[k]; if(Array.isArray(v)) v.forEach(x=>x&&typeof x.type==='string'&&visit(x)); else if(v&&typeof v.type==='string') visit(v); }
  }
  function visitPatternDefaults(p){
    if(!p) return;
    if(p.type==='AssignmentPattern'){ visit(p.right); visitPatternDefaults(p.left); }
    else if(p.type==='ObjectPattern') p.properties.forEach(q=>{ if(q.computed) visit(q.key); visitPatternDefaults(q.type==='RestElement'?q.argument:q.value); });
    else if(p.type==='ArrayPattern') p.elements.forEach(visitPatternDefaults);
  }
  function visitAssignTarget(t){
    if(t.type==='Identifier') ref(t.name,t,true);
    else if(t.type==='MemberExpression') visit(t);
    else for(const nm of patternNames(t)) ref(nm,{start:t.start},true);
    if(t.type!=='Identifier'&&t.type!=='MemberExpression') visitPatternDefaults(t);
  }
  const all=[];
  const origDeclare=declare;
  declare=function(scope,name,info){ origDeclare(scope,name,info); all.push(scope.vars.get(name)); };
  visitFn(fnNode);
  for(const v of all){
    if(!v.captured) continue;
    if(v.assignedInClosure||v.closureBefore) { v.box=true; continue; }
    if(v.assigned&&(v.assignPositions||[]).some(p=>p>(v.capturePos??0)||true)) v.box=true;   // assigned after declaration at all
  }
  return all;
}

// ------------------------------------------------------------------ output
class Writer{ constructor(){ this.lines=[]; } line(ind,s){ this.lines.push('\t'.repeat(ind)+s); } }

const BUILTIN_STATIC={Math:1,JSON:1,Object:1,Array:1,Number:1,String:1,Date:1,console:1,localStorage:1,document:1,window:1,navigator:1,performance:1,URL:1,Promise:1,Boolean:1,PIXI:1,globalThis:1,location:1,history:1,crypto:1,Intl:1};
const BOOL_METHODS=new Set(['includes','some','every','has','test','startsWith','endsWith','isArray','isInteger','delete','isNaN','isFinite']);
const NUM_METHODS=new Set(['indexOf','findIndex','lastIndexOf','charCodeAt','push','unshift','localeCompare']);
const STR_METHODS=new Set(['join','toFixed','toUpperCase','toLowerCase','trim','slice_str','padStart','padEnd','repeat','charAt','toLocaleString','toString','toLocaleLowerCase','replace','replaceAll','substring','substr']);

function translateFile(F){
  CUR=F;
  const W=new Writer();
  W.line(0,'# Generated by godot/port/js2gd.js from '+(F.f==='inside.js'?'godot/bridge/inside.js':'src/'+F.f)+'. Do not edit by hand: fix the translator.');
  W.line(0,'class_name '+F.cls);
  W.line(0,'extends RefCounted');
  W.line(0,'');
  const topVars=[], topStmts=[], funcs=[];
  for(const n of F.top){
    if(n.type==='FunctionDeclaration') funcs.push({name:n.id.name,node:n});
    else if(n.type==='VariableDeclaration'){
      const rest=[];
      for(const d of n.declarations){
        const g=d.id.type==='Identifier'&&GLOBALS.get(d.id.name);
        if(g&&(g.kind==='func'||g.reassigned)&&g.file===F.f&&g.node===d.init) funcs.push({name:d.id.name,node:d.init});
        else { for(const nm of patternNames(d.id)) topVars.push(nm); rest.push(d); }
      }
      if(rest.length) topStmts.push(Object.assign({},n,{declarations:rest}));
    }
    else if(n.type==='EmptyStatement') continue;
    else topStmts.push(n);
  }
  for(const v of topVars) W.line(0,'static var '+gdName(v)+' = null');
  for(const fn of funcs){ const g=GLOBALS.get(fn.name); if(g&&g.reassigned&&g.node===fn.node) W.line(0,'static var '+gdName(fn.name)+' = '+F.cls+'.'+gdName(fn.name)+'__f'); }
  if(topVars.length) W.line(0,'');
  const ctxBase={file:F,W};
  // the file's top-level statements, in order, run once by L_Rules (godot/game/rules.gd) in the build's file order
  {
    const fake={type:'FunctionExpression',params:[],body:{type:'BlockStatement',body:topStmts},start:0,end:F.code.length};
    emitFunction(ctxBase,'_top',fake,0,true);
  }
  for(const fn of funcs){ const g=GLOBALS.get(fn.name); const nm=gdName(fn.name)+(g&&g.reassigned&&g.node===fn.node?'__f':'');
    if(PROF){   // JS2GD_PROF=1: every function timed (J.prof_in/out), for finding where the time goes
      const np=fn.node.params.filter(p=>p.type!=='RestElement').length+(fn.node.params.some(p=>p.type==='RestElement')||usesArguments(fn.node)?REST_N:0);
      const ps=[...Array(np)].map((_,i)=>'p'+i);
      W.line(0,'static func '+nm+'('+ps.map(p=>p+' = null').join(', ')+'):'); W.line(1,'J.prof_in('+str(F.f+':'+fn.name)+')');
      W.line(1,'var r = '+nm+'__p('+ps.join(', ')+')'); W.line(1,'J.prof_out()'); W.line(1,'return r'); W.line(0,'');
      emitFunction(ctxBase,nm+'__p',fn.node,0,false);
    } else if(NATIVE[F.f]&&NATIVE[F.f][fn.name]){   // written by hand (see NATIVE): the translation stays beside it as name__js
      const ps=fn.node.params.map(p=>gdName(p.name));
      W.line(0,'static func '+nm+'('+ps.map(p=>p+' = null').join(', ')+'):'); W.line(1,'return '+NATIVE[F.f][fn.name]+'('+ps.join(', ')+')'); W.line(0,'');
      emitFunction(ctxBase,nm+'__js',fn.node,0,false);
    } else emitFunction(ctxBase,nm,fn.node,0,false); }
  if(F.res) for(const [mk,nm] of F.res) W.line(0,'static var '+nm+' = '+mk);
  return W.lines.map(inlineLine).join('\n')+'\n';
}

// the parameters a function's own body (not its inner functions) compares with undefined, and never assigns: name -> the
// comparisons (p===undefined, p!==undefined, typeof p==='undefined', typeof p!=='undefined')
function undefParams(fn){
  const names=new Set(fn.params.filter(p=>p.type==='Identifier').map(p=>p.name)), out=new Map(), bad=new Set();
  const isU=x=>x.type==='Identifier'&&x.name==='undefined';
  (function w(x,top){ if(!x||typeof x.type!=='string') return;
    if(!top&&/Function/.test(x.type)) return;
    if(x.type==='AssignmentExpression'&&x.left.type==='Identifier') bad.add(x.left.name);
    if(x.type==='UpdateExpression'&&x.argument.type==='Identifier') bad.add(x.argument.name);
    if(x.type==='BinaryExpression'&&/^[!=]==$/.test(x.operator)){
      let p=null;
      if(x.left.type==='Identifier'&&isU(x.right)) p=x.left.name; else if(x.right.type==='Identifier'&&isU(x.left)) p=x.right.name;
      else if(x.left.type==='UnaryExpression'&&x.left.operator==='typeof'&&x.left.argument.type==='Identifier'&&x.right.type==='Literal'&&x.right.value==='undefined') p=x.left.argument.name;
      if(p&&names.has(p)){ if(!out.has(p)) out.set(p,[]); out.get(p).push(x); x._neg=x.operator[0]==='!'; }
    }
    for(const k in x){ if(k==='_und') continue; const v=x[k]; if(Array.isArray(v)) v.forEach(y=>y&&typeof y.type==='string'&&w(y,false)); else if(v&&typeof v.type==='string') w(v,false); }
  })(fn.body,true);
  for(const b of bad) out.delete(b);
  return out;
}

// a function: static func at the top level, or a lambda assigned to a variable inside one
function emitFunction(base,name,fn,ind,isTop,asLambda,outerFC){
  const W=base.W;
  const fc=outerFC?Object.create(null):Object.create(null);
  // per top-level function: the names in use, the boxed variables, the temp counter
  const FC=outerFC||{used:new Set(),tmp:0,vars:analyze(fn),file:base.file,topLevel:isTop};
  const scope={parent:outerFC?outerFC.curScope:null,map:new Map(),fnBoundary:true};
  const params=[], pre=[];
  const pnames=[];
  // parameters the body compares with undefined (p===undefined, typeof p==='undefined'): JavaScript tells an argument
  // that was not passed from one passed as null, so these default to J.NA and the comparison asks whether it was passed
  const und=undefParams(fn), undPre=[];
  fn.params.forEach((p,i)=>{
    if(p.type==='Identifier'&&und.has(p.name)){ const g=declLocal(FC,scope,p.name,findVar(FC,p.name,p)); pnames.push(g);
      if(g.box){ params.push(g.name+'_in'); return; }
      params.push(g.name+'\u0001NA'); const flag=g.name+'__u'; FC.used.add(flag); undPre.push([g.name,flag]); for(const c of und.get(p.name)) c._und=flag; return; }
    if(p.type==='Identifier'){ const g=declLocal(FC,scope,p.name,findVar(FC,p.name,p)); pnames.push(g); params.push(g.box?g.name+'_in':g.name); }
    else if(p.type==='AssignmentPattern'&&p.left.type==='Identifier'){ const g=declLocal(FC,scope,p.left.name,findVar(FC,p.left.name,p.left)); params.push(g.box?g.name+'_in':g.name); pnames.push(g); pre.push({kind:'default',g,expr:p.right}); }
    else if(p.type==='RestElement'){ const nm='_rest'; for(let k=0;k<REST_N;k++) params.push(nm+k); pre.push({kind:'rest',pat:p.argument,base:nm}); }
    else { const t='_p'+i; params.push(t); pre.push({kind:'pat',pat:p,src:t}); }
  });
  const useArgs=usesArguments(fn);
  const named=params.slice();
  if(useArgs) for(let k=0;k<REST_N;k++) params.push('_a'+k);
  const sig=params.map(p=>p.endsWith('\u0001NA')?p.slice(0,-3)+' = J.NA':p+' = null').join(', ');
  for(let i=0;i<params.length;i++) if(params[i].endsWith('\u0001NA')) params[i]=params[i].slice(0,-3);
  const lam=asLambda&&PROF?asLambda.replace(/ = $/,'__p = '):asLambda;
  if(asLambda) W.line(ind,lam+'func('+sig+'):');
  else W.line(ind,'static func '+name+'('+sig+'):');
  const E={W,ind:ind+1,FC,scope,file:base.file,base};
  const saveScope=FC.curScope; FC.curScope=scope;
  for(const [nm,flag] of undPre){ W.line(E.ind,'var '+flag+' = J.is_na('+nm+')'); W.line(E.ind,'if '+flag+': '+nm+' = null'); }
  if(useArgs){ FC.used.add('_arguments'); W.line(E.ind,'var _arguments = J.rest_args(['+params.join(', ')+'])'); }
  for(const g of pnames) if(g.box) W.line(E.ind,'var '+g.name+' = ['+g.name+'_in]');
  for(const p of pre){
    if(p.kind==='default'){ W.line(E.ind,'if '+ref(E,p.g)+' == null:'); const E2=sub(E); W.line(E2.ind,setRef(E2,p.g,ex(E2,p.expr))); }
    else if(p.kind==='rest'){ const arr='['+[...Array(REST_N).keys()].map(k=>p.base+k).join(', ')+']'; bindPattern(E,p.pat,'J.rest_args('+arr+')','let'); }
    else bindPattern(E,p.pat,p.src,'let');
  }
  // hoisted declarations: var (function-scoped) first, then function declarations as lambdas
  const body=fn.body.type==='BlockStatement'?fn.body.body:null;
  if(body){
    hoistVars(E,body);
    hoistFuncs(E,body);
    for(const s of body) stmt(E,s);
  } else {
    W.line(E.ind,'return '+ex(E,fn.body));
  }
  if(body&&!body.length||!W.lines[W.lines.length-1].startsWith('\t'.repeat(ind+1))) W.line(ind+1,'pass');
  FC.curScope=saveScope;
  if(asLambda&&PROF){   // JS2GD_PROF=1: the lambda timed under its file and line
    const nm=asLambda.replace(/^var /,'').replace(/ = $/,''), line=base.file.code.slice(0,fn.start).split('\n').length;
    W.line(ind,asLambda+'func('+sig+'):'); W.line(ind+1,'J.prof_in('+str(base.file.f+':'+line+' (lambda)')+')');
    const pr='_pr'+(++PRN); W.line(ind+1,'var '+pr+' = '+nm+'__p.call('+params.join(', ')+')'); W.line(ind+1,'J.prof_out()'); W.line(ind+1,'return '+pr);
  }
  if(!asLambda) W.line(0,'');
}
// a function (not an arrow) that reads `arguments`, outside any nested function of its own
function usesArguments(fn){
  if(fn.type==='ArrowFunctionExpression') return false;
  let hit=false;
  (function w(x){ if(hit||!x||typeof x.type!=='string') return; if(x.type==='Identifier'&&x.name==='arguments'){ hit=true; return; }
    if(x!==fn&&(x.type==='FunctionExpression'||x.type==='FunctionDeclaration')) return;
    for(const k in x){ const v=x[k]; if(Array.isArray(v)) v.forEach(y=>y&&typeof y.type==='string'&&w(y)); else if(v&&typeof v.type==='string') w(v); } })(fn);
  return hit;
}
function sub(E,extra=1){ return Object.assign({},E,{ind:E.ind+extra}); }
function findVar(FC,name,node){ return FC.vars.find(v=>v.name===name&&!v._taken&&(v._taken=true))||{name}; }
function declLocal(FC,scope,name,info){
  let g=gdName(name);
  if(GLOBALS.has(name)||RESERVED.has(name)) g=g.endsWith('_')?g:g+'_';
  let n=g, i=1; while(FC.used.has(n)) n=g+'_'+(i++);
  FC.used.add(n);
  const rec={name:n,box:!!(info&&info.box),js:name};
  scope.map.set(name,rec);
  return rec;
}
function lookupLocal(E,name){ for(let s=E.FC.curScope;s;s=s.parent){ const r=s.map.get(name); if(r) return r; } return null; }
function ref(E,g){ return g.box?g.name+'[0]':g.name; }
function setRef(E,g,v){ return (g.box?g.name+'[0]':g.name)+' = '+v; }
function pushScope(E){ const sc={parent:E.FC.curScope,map:new Map()}; E.FC.curScope=sc; return sc; }
function popScope(E,sc){ E.FC.curScope=sc.parent; }
const REST_N=16;   // ...rest and arguments: this many extra parameters (a call with more loses the rest; js2gd stops on one it can see)
function tmp(E,base='_t'){ const n=base+(++E.FC.tmp); E.FC.used.add(n); return n; }

function hoistVars(E,body){
  const names=[];
  (function scan(n){ if(!n||typeof n.type!=='string') return; if(/Function/.test(n.type)) return;
    if(n.type==='VariableDeclaration'&&n.kind==='var') for(const d of n.declarations) names.push(...patternNames(d.id));
    for(const k in n){ const v=n[k]; if(Array.isArray(v)) v.forEach(x=>x&&typeof x.type==='string'&&scan(x)); else if(v&&typeof v.type==='string') scan(v); } })({type:'X',body});
  for(const nm of [...new Set(names)]){ const g=declLocal(E.FC,E.FC.curScope,nm,findVar(E.FC,nm,null)); g.isVar=true; E.W.line(E.ind,'var '+g.name+' = '+(g.box?'[null]':'null')); }
}
function hoistFuncs(E,body){
  // a hoisted function may use the block's let/const names, declared further down: they go in boxes made first
  if(body.some(s=>s.type==='FunctionDeclaration')&&!(E.FC.topLevel&&E.FC.curScope.fnBoundary&&!E.FC.curScope.parent))
    for(const s of body) if(s.type==='VariableDeclaration'&&s.kind!=='var') for(const d of s.declarations) for(const nm of patternNames(d.id)){
      if(E.FC.curScope.map.has(nm)) continue;
      const g=declLocal(E.FC,E.FC.curScope,nm,{box:true}); g.pre=true; E.W.line(E.ind,'var '+g.name+' = [null]');
    }
  for(const s of body) if(s.type==='FunctionDeclaration'){
    const g=declLocal(E.FC,E.FC.curScope,s.id.name,Object.assign(findVar(E.FC,s.id.name,s),{box:true}));
    g.box=true;
    E.W.line(E.ind,'var '+g.name+' = [null]');
    s._hoisted=g;
  }
  for(const s of body) if(s.type==='FunctionDeclaration'){
    const t=tmp(E,'_fn');
    emitFunction(E.base,null,s,E.ind,false,'var '+t+' = ',E.FC);
    E.W.line(E.ind,s._hoisted.name+'[0] = '+t);
  }
}

// ------------------------------------------------------------------ statements
function stmt(E,n){
  const W=E.W;
  switch(n.type){
    case 'EmptyStatement': return;
    case 'FunctionDeclaration': return;   // hoisted
    case 'ExpressionStatement': exStmt(E,n.expression); return;
    case 'VariableDeclaration':
      if(E.FC.topLevel&&E.FC.curScope.fnBoundary&&!E.FC.curScope.parent){   // the file's own top level: its static vars
        for(const d of n.declarations){ if(!d.init) continue; if(d.id.type==='Identifier') assignTo(E,d.id,ex(E,d.init)); else bindPattern(E,d.id,ex(E,d.init),'assign'); }
        return;
      }
      for(const d of n.declarations){
        if(n.kind==='var'){ if(d.init){ if(d.id.type==='Identifier'){ const g=lookupLocal(E,d.id.name); W.line(E.ind,setRef(E,g,ex(E,d.init))); } else bindPattern(E,d.id,ex(E,d.init),'assign'); } continue; }
        if(d.id.type==='Identifier'&&E.FC.curScope.map.has(d.id.name)&&E.FC.curScope.map.get(d.id.name).pre){
          findVar(E.FC,d.id.name,d);
          if(d.init) W.line(E.ind,setRef(E,E.FC.curScope.map.get(d.id.name),ex(E,d.init)));
          continue;
        }
        if(d.id.type!=='Identifier'&&patternNames(d.id).some(nm=>E.FC.curScope.map.has(nm)&&E.FC.curScope.map.get(nm).pre)){ bindPattern(E,d.id,d.init?ex(E,d.init):'null','assign'); continue; }
        if(d.id.type==='Identifier'){
          const info=findVar(E.FC,d.id.name,d);
          const isFn=d.init&&/Function/.test(d.init.type);
          if(info.box||isFn&&refersTo(d.init,d.id.name)){
            const g=declLocal(E.FC,E.FC.curScope,d.id.name,{box:true});
            W.line(E.ind,'var '+g.name+' = [null]');
            if(d.init) W.line(E.ind,g.name+'[0] = '+ex(E,d.init));
          } else {
            const v=d.init?ex(E,d.init):'null';
            const g=declLocal(E.FC,E.FC.curScope,d.id.name,info);
            W.line(E.ind,'var '+g.name+' = '+v);
          }
        } else bindPattern(E,d.id,d.init?ex(E,d.init):'null','let');
      }
      return;
    case 'ReturnStatement':
      if(E.fin&&E.fin.length){   // a return inside try { } finally { }: the value first, then the finally blocks, as in JavaScript
        const t=tmp(E,'_rv'); W.line(E.ind,'var '+t+' = '+(n.argument?ex(E,n.argument):'null'));
        for(let i=E.fin.length-1;i>=0;i--){ const E2=Object.assign({},E,{fin:E.fin.slice(0,i)}); const sc=pushScope(E2); E.fin[i].body.forEach(s=>stmt(E2,s)); popScope(E2,sc); }
        W.line(E.ind,'return '+t); return; }
      W.line(E.ind,'return'+(n.argument?' '+ex(E,n.argument):' null')); return;
    case 'IfStatement': ifStmt(E,n); return;
    case 'BlockStatement': { const sc=pushScope(E); hoistFuncs(E,n.body); n.body.forEach(s=>stmt(E,s)); popScope(E,sc); return; }
    case 'ForStatement': forStmt(E,n); return;
    case 'ForOfStatement': case 'ForInStatement': forEachStmt(E,n); return;
    case 'WhileStatement': {
      const c=condPre(E,n.test);
      if(!c.pre.length) { W.line(E.ind,'while '+c.e+':'); body(sub(E),n.body); }
      else { W.line(E.ind,'while true:'); const E2=sub(E); const c2=cond(E2,n.test); W.line(E2.ind,'if not ('+c2+'):'); W.line(E2.ind+1,'break'); body(E2,n.body); }
      return;
    }
    case 'DoWhileStatement': {
      const f=tmp(E,'_first'); W.line(E.ind,'var '+f+' = true'); W.line(E.ind,'while true:'); const E2=sub(E);
      W.line(E2.ind,'if not '+f+':'); { const E3=sub(E2); const c=cond(E3,n.test); W.line(E3.ind,'if not ('+c+'):'); W.line(E3.ind+1,'break'); }
      W.line(E2.ind,f+' = false'); body(E2,n.body); return;
    }
    case 'BreakStatement': W.line(E.ind,'break'); return;
    case 'ContinueStatement': W.line(E.ind,'continue'); return;
    case 'ThrowStatement': W.line(E.ind,'J.throw_('+ex(E,n.argument)+')'); W.line(E.ind,'return null'); return;
    case 'TryStatement': {
      // GDScript has no exceptions. A throw records the value (J.exc) and returns from its function; the try block
      // stops at the first statement after which one is pending, the catch block takes it, and one pending from
      // before the try (thrown and not caught in a function that went on) is kept for an outer try.
      const xs=tmp(E,'_xs'); W.line(E.ind,'var '+xs+' = J.exc_save()');
      const sc=pushScope(E); let E2=n.finalizer?Object.assign({},E,{fin:(E.fin||[]).concat([n.finalizer])}):E;
      n.block.body.forEach((s,i)=>{ if(i){ W.line(E2.ind,'if J.exc == null:'); E2=sub(E2); } stmt(E2,s); W.line(E2.ind,'pass'); });
      popScope(E,sc);
      if(n.handler){
        W.line(E.ind,'if J.exc != null:'); const E3=n.finalizer?Object.assign(sub(E),{fin:(E.fin||[]).concat([n.finalizer])}):sub(E); const s3=pushScope(E3);
        if(n.handler.param) stmt(E3,{type:'VariableDeclaration',kind:'let',declarations:[{type:'VariableDeclarator',id:n.handler.param,init:{type:'RawGD',code:'J.exc_take()',start:n.handler.start,end:n.handler.start},start:n.handler.start,end:n.handler.start}],start:n.handler.start,end:n.handler.start});
        else W.line(E3.ind,'J.exc_take()');
        n.handler.body.body.forEach(s=>stmt(E3,s)); W.line(E3.ind,'pass'); popScope(E3,s3);
      }
      if(n.finalizer){ const s2=pushScope(E); n.finalizer.body.forEach(s=>stmt(E,s)); popScope(E,s2); }
      W.line(E.ind,'J.exc_restore('+xs+')');
      return;
    }
    case 'SwitchStatement': switchStmt(E,n); return;
    case 'LabeledStatement': stmt(E,n.body); return;
    default: throw new Error('statement not handled: '+n.type+' in '+E.file.f+' at '+n.start);
  }
}
function body(E,n){ const sc=pushScope(E); if(n.type==='BlockStatement'){ hoistFuncs(E,n.body); n.body.forEach(s=>stmt(E,s)); } else stmt(E,n); E.W.line(E.ind,'pass'); popScope(E,sc); }
function ifStmt(E,n){
  const c=cond(E,n.test);
  E.W.line(E.ind,'if '+c+':'); body(sub(E),n.consequent);
  if(n.alternate){
    E.W.line(E.ind,'else:');
    const E2=sub(E);
    if(n.alternate.type==='IfStatement') { const sc=pushScope(E2); ifStmt(E2,n.alternate); popScope(E2,sc); }
    else body(E2,n.alternate);
  }
}
function forStmt(E,n){
  const sc=pushScope(E);
  if(n.init){ if(n.init.type==='VariableDeclaration') stmt(E,n.init); else exStmt(E,n.init); }
  const f=tmp(E,'_first');
  E.W.line(E.ind,'var '+f+' = true');
  E.W.line(E.ind,'while true:');
  const E2=sub(E);
  if(n.update){ E.W.line(E2.ind,'if not '+f+':'); const E3=sub(E2); exStmt(E3,n.update); E.W.line(E3.ind,'pass'); }
  E.W.line(E2.ind,f+' = false');
  if(n.test){ const c=cond(E2,n.test); E.W.line(E2.ind,'if not ('+c+'):'); E.W.line(E2.ind+1,'break'); }
  body(E2,n.body);
  popScope(E,sc);
}
function forEachStmt(E,n){
  const sc=pushScope(E);
  const it=n.type==='ForOfStatement'?'J.iter('+ex(E,n.right)+')':'J.keys('+ex(E,n.right)+')';
  const left=n.left.type==='VariableDeclaration'?n.left.declarations[0].id:n.left;
  if(n.left.type==='VariableDeclaration'&&left.type==='Identifier'){
    const info=findVar(E.FC,left.name,left);
    const g=declLocal(E.FC,E.FC.curScope,left.name,info);
    if(g.box){ const t=tmp(E,'_it'); E.W.line(E.ind,'for '+t+' in '+it+':'); const E2=sub(E); E.W.line(E2.ind,'var '+g.name+' = ['+t+']'); body(E2,n.body); }
    else { E.W.line(E.ind,'for '+g.name+' in '+it+':'); body(sub(E),n.body); }
  } else {
    const t=tmp(E,'_it'); E.W.line(E.ind,'for '+t+' in '+it+':'); const E2=sub(E);
    if(n.left.type==='VariableDeclaration') bindPattern(E2,left,t,'let'); else assignTo(E2,left,t);
    body(E2,n.body);
  }
  popScope(E,sc);
}
function switchStmt(E,n){
  // one pass through a while loop, so `break` leaves the switch; cases fall through as in JavaScript
  const d=tmp(E,'_sw'), m=tmp(E,'_m');
  E.W.line(E.ind,'var '+d+' = '+ex(E,n.discriminant));
  E.W.line(E.ind,'var '+m+' = false');
  E.W.line(E.ind,'while true:');
  const E2=sub(E);
  const def=n.cases.findIndex(c=>!c.test);
  const emitCases=(cases,withDefault)=>{
    for(const c of cases){
      if(c.test){ const t=ex(E2,c.test); E2.W.line(E2.ind,'if not '+m+' and J.eq('+d+', '+t+'):'); E2.W.line(E2.ind+1,m+' = true'); }
      else if(withDefault){ E2.W.line(E2.ind,m+' = true'); }
      else continue;
      if(c.consequent.length){ E2.W.line(E2.ind,'if '+m+':'); const E3=sub(E2); const sc=pushScope(E3); c.consequent.forEach(s=>stmt(E3,s)); E3.W.line(E3.ind,'pass'); popScope(E3,sc); }
    }
  };
  emitCases(n.cases,false);
  if(def>=0){ E2.W.line(E2.ind,'if not '+m+':'); const E3=sub(E2); E3.W.line(E3.ind,m+' = true'); for(let i=def;i<n.cases.length;i++){ const c=n.cases[i]; if(c.consequent.length){ const sc=pushScope(E3); c.consequent.forEach(s=>stmt(E3,s)); popScope(E3,sc); } } E3.W.line(E3.ind,'pass'); }
  E2.W.line(E2.ind,'break');
}

// ------------------------------------------------------------------ patterns
function bindPattern(E,p,src,mode){
  const W=E.W;
  const decl=(name,val)=>{
    if(mode==='assign'){ assignTo(E,{type:'Identifier',name},val); return; }
    const info=findVar(E.FC,name,null);
    const g=declLocal(E.FC,E.FC.curScope,name,info);
    W.line(E.ind,'var '+g.name+' = '+(g.box?'['+val+']':val));
  };
  if(p.type==='Identifier'){ decl(p.name,src); return; }
  if(p.type==='MemberExpression'){ assignTo(E,p,src); return; }
  if(p.type==='AssignmentPattern'){ const t=tmp(E,'_d'); W.line(E.ind,'var '+t+' = '+src); W.line(E.ind,'if '+t+' == null:'); W.line(E.ind+1,t+' = '+ex(sub(E),p.right)); bindPattern(E,p.left,t,mode); return; }
  const t=/^[\w.]+$/.test(src)&&!/\(/.test(src)?src:(()=>{ const x=tmp(E,'_d'); W.line(E.ind,'var '+x+' = '+src); return x; })();
  if(p.type==='ArrayPattern'){
    p.elements.forEach((el,i)=>{ if(!el) return;
      if(el.type==='RestElement') bindPattern(E,el.argument,'J.slice('+t+', '+num(i)+')',mode);
      else bindPattern(E,el,'J.gi('+t+', '+num(i)+')',mode); });
    return;
  }
  if(p.type==='ObjectPattern'){
    const taken=[];
    for(const q of p.properties){
      if(q.type==='RestElement'){ bindPattern(E,q.argument,'J.omit('+t+', '+JSON.stringify(taken)+')',mode); continue; }
      const key=q.computed?'J.key('+ex(E,q.key)+')':str(q.key.type==='Identifier'?q.key.name:String(q.key.value));
      if(!q.computed) taken.push(q.key.type==='Identifier'?q.key.name:String(q.key.value));
      bindPattern(E,q.value,'J.g('+t+', '+key+')',mode);
    }
    return;
  }
  throw new Error('pattern not handled: '+p.type);
}
function assignTo(E,target,val){
  const W=E.W;
  if(target.type==='Identifier'){
    const l=lookupLocal(E,target.name);
    if(l){ W.line(E.ind,setRef(E,l,val)); return; }
    const g=GLOBALS.get(target.name);
    if(g){ W.line(E.ind,(g.cls===E.file.cls?'':g.cls+'.')+gdName(target.name)+' = '+val); return; }
    W.line(E.ind,'J.set_global('+str(target.name)+', '+val+')'); return;
  }
  if(target.type==='MemberExpression'){
    const o=ex(E,target.object);
    if(!target.computed){ const k=target.property.name; W.line(E.ind,k==='length'?'J.set_len('+o+', '+val+')':SK(k)+o+', '+str(k)+', '+val+')'); }
    else W.line(E.ind,'J.si('+o+', '+ex(E,target.property)+', '+val+')');
    return;
  }
  bindPattern(E,target,val,'assign');
}

// ------------------------------------------------------------------ expressions
// kinds: 'num' 'str' 'bool' or '' (unknown); the kind of a translated expression decides whether J is needed
const K=new WeakMap();
const kindOf=n=>K.get(n)||'';
function isPure(n){   // no calls, assignments or updates: safe to evaluate early or twice
  if(!n||typeof n.type!=='string') return true;
  if(/^(CallExpression|NewExpression|AssignmentExpression|UpdateExpression|FunctionExpression|ArrowFunctionExpression|AwaitExpression|YieldExpression)$/.test(n.type)) return false;
  if(n.type==='UnaryExpression'&&n.operator==='delete') return false;
  for(const k in n){ if(k==='type'||k==='start'||k==='end') continue; const v=n[k]; if(Array.isArray(v)){ if(!v.every(x=>!x||typeof x.type!=='string'||isPure(x))) return false; } else if(v&&typeof v.type==='string'&&!isPure(v)) return false; }
  return true;
}
function refersTo(n,name){ let hit=false; (function w(x){ if(hit||!x||typeof x.type!=='string') return; if(x.type==='Identifier'&&x.name===name) hit=true; for(const k in x){ const v=x[k]; if(Array.isArray(v)) v.forEach(y=>y&&typeof y.type==='string'&&w(y)); else if(v&&typeof v.type==='string') w(v); } })(n); return hit; }
// translate into a scratch writer: returns {e, lines} so a caller can tell whether it needed statements
function trial(E,f){ const W2=new Writer(); const E2=Object.assign({},E,{W:W2}); const tmpBefore=E.FC.tmp, used=new Set(E.FC.used); const e=f(E2); return {e,lines:W2.lines,E2}; }
function cond(E,n){   // a JavaScript test as a GDScript bool
  if(n.type==='LogicalExpression'&&(n.operator==='&&'||n.operator==='||')){
    const a=cond(E,n.left);
    const r=trial(E,E2=>cond(E2,n.right));
    if(!r.lines.length) return '('+a+(n.operator==='&&'?' and ':' or ')+r.e+')';
    const t=tmp(E,'_c'); E.W.line(E.ind,'var '+t+' = '+a);
    E.W.line(E.ind,'if '+(n.operator==='&&'?'':'not ')+t+':');
    const E2=sub(E); const b=cond(E2,n.right); E.W.line(E2.ind,t+' = '+b);
    return t;
  }
  if(n.type==='UnaryExpression'&&n.operator==='!') return 'not '+cond(E,n.argument);
  const e=ex(E,n);
  return kindOf(n)==='bool'?e:'J.t('+e+')';
}
function condPre(E,n){ const r=trial(E,E2=>cond(E2,n)); return {e:r.e,pre:r.lines}; }
function exStmt(E,n){   // an expression whose value is not used
  const W=E.W;
  if(n.type==='AssignmentExpression'){ assign(E,n,false); return; }
  if(n.type==='UpdateExpression'){ update(E,n,false); return; }
  if(n.type==='SequenceExpression'){ n.expressions.forEach(x=>exStmt(E,x)); return; }
  if(n.type==='LogicalExpression'&&(n.operator==='&&'||n.operator==='||')){   // a && f(): run f only when a holds
    const c=cond(E,n.left); W.line(E.ind,'if '+(n.operator==='&&'?'':'not ')+'('+c+'):'); const E2=sub(E); exStmt(E2,n.right); W.line(E2.ind,'pass'); return;
  }
  if(n.type==='ConditionalExpression'){ const c=cond(E,n.test); W.line(E.ind,'if '+c+':'); const E2=sub(E); exStmt(E2,n.consequent); W.line(E2.ind,'pass'); W.line(E.ind,'else:'); exStmt(E2,n.alternate); W.line(E2.ind,'pass'); return; }
  const e=ex(E,n);
  if(/^[\w.\[\]]+$/.test(e)&&!/\(/.test(e)) return;   // a bare name: nothing to do
  W.line(E.ind,e);
}
function ex(E,n){
  const e=ex0(E,n);
  return e;
}
function setK(n,k){ K.set(n,k); }
function ex0(E,n){
  switch(n.type){
    case 'Literal':
      if(n.regex){ setK(n,'');
        const mk='J.re('+str(n.regex.pattern)+', '+str(n.regex.flags)+')';
        if(/[gy]/.test(n.regex.flags)) return mk;   // a /g or /y regex keeps lastIndex: a fresh one each time, as in JavaScript
        const F=E.file; F.res=F.res||new Map(); if(!F.res.has(mk)) F.res.set(mk,'_RE'+F.res.size);   // the rest are made once per file
        return F.res.get(mk); }
      if(typeof n.value==='number'){ setK(n,'num'); return num(n.value); }
      if(typeof n.value==='string'){ setK(n,'str'); return str(n.value); }
      if(typeof n.value==='boolean'){ setK(n,'bool'); return n.value?'true':'false'; }
      if(n.value===null) return 'null';
      throw new Error('literal');
    case 'Identifier': return ident(E,n);
    case 'RawGD': return n.code;
    case 'DataRef': return 'J.data('+str(n.file)+', '+str(n.key)+')';
    case 'TemplateLiteral': {
      setK(n,'str'); const parts=[];
      n.quasis.forEach((q,i)=>{ if(q.value.cooked) parts.push(str(q.value.cooked)); if(i<n.expressions.length) parts.push('J.s('+ex(E,n.expressions[i])+')'); });
      return '('+(parts.join(' + ')||'""')+')';
    }
    case 'ArrayExpression': {
      if(!n.elements.some(x=>x&&x.type==='SpreadElement')) return '['+n.elements.map(x=>x?ex(E,x):'null').join(', ')+']';
      const groups=[]; let cur=[];
      for(const x of n.elements){ if(x&&x.type==='SpreadElement'){ if(cur.length){ groups.push('['+cur.join(', ')+']'); cur=[]; } groups.push('J.to_array('+ex(E,x.argument)+')'); } else cur.push(x?ex(E,x):'null'); }
      if(cur.length) groups.push('['+cur.join(', ')+']');
      return 'J.concat_all(['+groups.join(', ')+'])';
    }
    case 'ObjectExpression': return objLit(E,n);
    case 'MemberExpression': return member(E,n);
    case 'CallExpression': return call(E,n);
    case 'NewExpression': return newEx(E,n);
    case 'UnaryExpression': return unary(E,n);
    case 'UpdateExpression': return update(E,n,true);
    case 'BinaryExpression': return binary(E,n);
    case 'LogicalExpression': return logical(E,n);
    case 'ConditionalExpression': {
      const c=cond(E,n.test);
      const a=trial(E,E2=>ex(E2,n.consequent)), b=trial(E,E2=>ex(E2,n.alternate));
      const ka=kindOf(n.consequent), kb=kindOf(n.alternate); if(ka&&ka===kb) setK(n,ka);
      if(!a.lines.length&&!b.lines.length) return '('+a.e+' if '+c+' else '+b.e+')';
      const t=tmp(E); E.W.line(E.ind,'var '+t+' = null');
      E.W.line(E.ind,'if '+c+':'); { const E2=sub(E); const v=ex(E2,n.consequent); E.W.line(E2.ind,t+' = '+v); }
      E.W.line(E.ind,'else:'); { const E2=sub(E); const v=ex(E2,n.alternate); E.W.line(E2.ind,t+' = '+v); }
      return t;
    }
    case 'AssignmentExpression': return assign(E,n,true);
    case 'SequenceExpression': { n.expressions.slice(0,-1).forEach(x=>exStmt(E,x)); const l=n.expressions[n.expressions.length-1]; const e=ex(E,l); setK(n,kindOf(l)); return e; }
    case 'ArrowFunctionExpression': case 'FunctionExpression': {
      if(n.type==='FunctionExpression'&&n.id&&refersTo(n.body,n.id.name)){
        const sc=pushScope(E); const g=declLocal(E.FC,sc,n.id.name,{box:true}); E.W.line(E.ind,'var '+g.name+' = [null]');
        const t=tmp(E,'_f'); emitFunction(E.base,null,Object.assign({},n,{id:null}),E.ind,false,'var '+t+' = ',E.FC);
        E.W.line(E.ind,g.name+'[0] = '+t); popScope(E,sc); return t;
      }
      const t=tmp(E,'_f');
      emitFunction(E.base,null,n,E.ind,false,'var '+t+' = ',E.FC);
      return t;
    }
    case 'ThisExpression': return 'null';
    case 'ChainExpression': return ex(E,n.expression);
    case 'AwaitExpression': return ex(E,n.argument);
    case 'SpreadElement': return 'J.to_array('+ex(E,n.argument)+')';
    default: throw new Error('expression not handled: '+n.type+' in '+E.file.f+' at '+n.start);
  }
}
function ident(E,n){
  const name=n.name;
  if(name==='undefined') return 'null';
  if(name==='NaN'){ setK(n,'num'); return 'NAN'; }
  if(name==='Infinity'){ setK(n,'num'); return 'INF'; }
  const l=lookupLocal(E,name);
  if(l) return ref(E,l);
  const g=GLOBALS.get(name);
  if(g) return g.kind==='func'?'J.fv('+(g.cls===E.file.cls?'':g.cls+'.')+gdName(name)+')':(g.cls===E.file.cls?'':g.cls+'.')+gdName(name);
  if(name==='arguments') return '_arguments';
  if(BUILTIN_STATIC[name]) return 'J.builtin('+str(name)+')';
  return 'J.get_global('+str(name)+')';
}
function objLit(E,n){
  const plain=n.properties.every(p=>p.type==='Property'&&p.kind==='init'&&!p.computed&&!p.method);
  const prop=p=>{
    const key=p.computed?'J.key('+ex(E,p.key)+')':str(p.key.type==='Identifier'?p.key.name:String(p.key.value));
    let v;
    if(p.kind==='get') v='J.getter('+ex(E,Object.assign({},p.value,{type:'FunctionExpression'}))+')';
    else v=ex(E,p.value);
    return key+': '+v;
  };
  if(!n.properties.some(p=>p.type==='SpreadElement')){
    const order=[], byKey=new Map();
    for(const p of n.properties){ const e=prop(p); const k=p.computed?Symbol():e.slice(0,e.indexOf(': ')); if(!byKey.has(k)) order.push(k); byKey.set(k,e); }
    return '{'+order.map(k=>byKey.get(k)).join(', ')+'}';
  }
  const parts=[]; let cur=[];
  for(const p of n.properties){ if(p.type==='SpreadElement'){ if(cur.length){ parts.push('{'+cur.join(', ')+'}'); cur=[]; } parts.push(ex(E,p.argument)); } else cur.push(prop(p)); }
  if(cur.length) parts.push('{'+cur.join(', ')+'}');
  return 'J.obj_spread(['+parts.join(', ')+'])';
}
const MATH={abs:'J.m_abs',floor:'J.m_floor',ceil:'J.m_ceil',round:'J.m_round',max:'J.m_max',min:'J.m_min',pow:'J.m_pow',sqrt:'J.m_sqrt',random:'J.m_random',sin:'J.m_sin',cos:'J.m_cos',exp:'J.m_exp',log:'J.m_log',sign:'J.m_sign',cbrt:'J.m_cbrt',hypot:'J.m_hypot',atan2:'J.m_atan2',imul:'J.m_imul',trunc:'J.m_trunc',log2:'J.m_log2',log10:'J.m_log10',tan:'J.m_tan',atan:'J.m_atan'};
function member(E,n){
  if(n.object.type==='Identifier'&&n.object.name==='Math'&&!lookupLocal(E,'Math')&&!n.computed){
    const c={PI:'PI',E:'2.718281828459045',LN2:'0.6931471805599453',SQRT2:'1.4142135623730951',LN10:'2.302585092994046'}[n.property.name];
    if(c){ setK(n,'num'); return c; }
  }
  const o=ex(E,n.object);
  if(!n.computed){
    const p=n.property.name;
    if(p==='length'){ setK(n,'num'); return 'J.length_('+o+')'; }
    return 'J.g('+o+', '+str(p)+')';
  }
  return 'J.gi('+o+', '+ex(E,n.property)+')';
}
function args(E,list){
  if(!list.some(a=>a.type==='SpreadElement')) return {spread:false,list:list.map(a=>ex(E,a))};
  return {spread:true,arr:ex(E,{type:'ArrayExpression',elements:list})};
}
function call(E,n){
  const c=n.callee;
  // String(someFunction): the function's JavaScript source, as JavaScript gives it (tests read it)
  if(c.type==='Identifier'&&c.name==='String'&&!lookupLocal(E,'String')&&n.arguments.length===1&&n.arguments[0].type==='Identifier'&&!lookupLocal(E,n.arguments[0].name)){
    const g=GLOBALS.get(n.arguments[0].name), F=g&&g.node&&PARSED.find(x=>x.f===g.file);
    if(F){ setK(n,'str'); const nd=g.node; return str(F.code.slice(nd.start,nd.end)); }
  }
  // Math.*, Object.*, JSON.*, Array.*, Number.*, String(), parseInt...
  if(c.type==='MemberExpression'&&!c.computed&&c.object.type==='Identifier'&&!lookupLocal(E,c.object.name)&&!GLOBALS.has(c.object.name)){
    const ob=c.object.name, m=c.property.name;
    if(ob==='Math'&&MATH[m]){
      const a=args(E,n.arguments); setK(n,'num');
      if(a.spread) return MATH[m]+'_v('+a.arr+')';
      if(m==='max'||m==='min') return MATH[m]+'_v(['+a.list.join(', ')+'])';
      if(m==='random') return 'J.m_random()';
      return MATH[m]+'('+a.list.join(', ')+')';
    }
    if(BUILTIN_STATIC[ob]){
      const a=args(E,n.arguments);
      const k=ob==='Number'&&/^is/.test(m)||ob==='Array'&&m==='isArray'?'bool':ob==='Date'&&m==='now'?'num':ob==='JSON'&&m==='stringify'?'str':'';
      if(k) setK(n,k);
      return 'J.call_static('+str(ob)+', '+str(m)+', '+(a.spread?a.arr:'['+a.list.join(', ')+']')+')';
    }
  }
  if(c.type==='Identifier'&&!lookupLocal(E,c.name)&&!GLOBALS.has(c.name)){
    const fnMap={String:['J.s','str'],Number:['J.n','num'],Boolean:['J.t','bool'],parseInt:['J.parse_int','num'],parseFloat:['J.parse_float','num'],isNaN:['J.is_nan_','bool'],isFinite:['J.is_finite_','bool'],Array:['J.new_array',''],Object:['J.to_object',''],encodeURIComponent:['J.uri_enc','str'],decodeURIComponent:['J.uri_dec','str'],btoa:['J.btoa','str'],atob:['J.atob','str'],escape:['J.js_escape','str'],unescape:['J.js_unescape','str']};
    if(fnMap[c.name]){ const a=args(E,n.arguments); if(fnMap[c.name][1]) setK(n,fnMap[c.name][1]); return fnMap[c.name][0]+'('+(a.spread?'J.spread_arg('+a.arr+')':a.list.join(', '))+')'; }
  }
  // a top-level function of the game: a direct static call
  if(c.type==='Identifier'&&!lookupLocal(E,c.name)&&GLOBALS.has(c.name)&&GLOBALS.get(c.name).kind==='func'){
    const g=GLOBALS.get(c.name), a=args(E,n.arguments);
    const target=(g.cls===E.file.cls?'':g.cls+'.')+gdName(c.name);
    if(a.spread) return 'J.apply('+target+', '+a.arr+')';
    const arity=g.node.params.some(p=>p.type==='RestElement')||usesArguments(g.node)?99:g.node.params.length;
    if(arity===99&&a.list.length>g.node.params.length-1+REST_N) throw new Error(E.file.name+': a call to '+c.name+' with '+a.list.length+' arguments, more than REST_N');
    let list=a.list;
    { const U=undefParams(g.node); if(U.size) n.arguments.forEach((x,i)=>{ const pp=g.node.params[i]; if(x.type==='Identifier'&&x.name==='undefined'&&pp&&pp.type==='Identifier'&&U.has(pp.name)) list[i]='J.NA'; }); }   // f(x,undefined) to a parameter that asks whether it was passed: not passed
    if(list.length>arity){ list.slice(arity).forEach(x=>{ if(/\(/.test(x)) E.W.line(E.ind,x); }); list=list.slice(0,arity); }
    return target+'('+list.join(', ')+')';
  }
  // [].slice.call(x, ...), Array.prototype.m.call(x, ...): the method on x
  if(c.type==='MemberExpression'&&!c.computed&&c.property.name==='call'&&c.object.type==='MemberExpression'&&!c.object.computed&&J_METHODS.has(c.object.property.name)
    &&(c.object.object.type==='ArrayExpression'||c.object.object.type==='MemberExpression'&&!c.object.object.computed&&c.object.object.property.name==='prototype')){
    const a=args(E,n.arguments);
    if(!a.spread&&a.list.length) return 'J.mc_'+c.object.property.name+'('+a.list.join(', ')+')';
  }
  // a method call: J dispatches on the receiver's type (array, string, number, regex, set, map, object with a function)
  if(c.type==='MemberExpression'){
    const o=ex(E,c.object);
    const m=c.computed?null:c.property.name;
    const a=args(E,n.arguments);
    const argList=a.spread?a.arr:'['+a.list.join(', ')+']';
    if(m){
      if(BOOL_METHODS.has(m)) setK(n,'bool'); else if(NUM_METHODS.has(m)) setK(n,'num'); else if(STR_METHODS.has(m)) setK(n,'str');
      if(!a.spread&&J_METHODS.has(m)&&a.list.length<=6) return 'J.mc_'+m+'('+[o].concat(a.list).join(', ')+')';
      return 'J.mcall('+o+', '+str(m)+', '+argList+')';
    }
    return 'J.mcall('+o+', J.key('+ex(E,c.property)+'), '+argList+')';
  }
  // anything else: a value holding a function
  const f=ex(E,c), a=args(E,n.arguments);
  return 'J.fcall('+f+', '+(a.spread?a.arr:'['+a.list.join(', ')+']')+')';
}
// the methods J has a direct, fixed-arity helper for (J.mc_<name>(receiver, args...)); others go through J.mcall
const J_METHODS=new Set(['map','filter','forEach','push','join','includes','slice','find','some','every','indexOf','reduce','concat','sort','unshift','splice','shift','pop','findIndex','keys','values','replace','split','startsWith','endsWith','toFixed','trim','toUpperCase','toLowerCase','has','add','get','set','delete','test','padStart','padEnd','repeat','charAt','charCodeAt','toLocaleString','toString','lastIndexOf','reverse','fill','flatMap','match','localeCompare','substring','substr','entries','toLocaleLowerCase','clear','replaceAll','exec','matchAll','search','flat']);
function newEx(E,n){
  const a=args(E,n.arguments), list=a.spread?a.arr:'['+a.list.join(', ')+']';
  const name=n.callee.type==='Identifier'?n.callee.name:null;
  if(name&&!lookupLocal(E,name)&&!GLOBALS.has(name)) return 'J.new_obj('+str(name)+', '+list+')';
  return 'J.new_call('+ex(E,n.callee)+', '+list+')';
}
function unary(E,n){
  const op=n.operator;
  if(op==='!'){ setK(n,'bool'); return '(not '+cond(E,n.argument)+')'; }
  if(op==='typeof'){ setK(n,'str'); if(n.argument.type==='Identifier'&&!lookupLocal(E,n.argument.name)&&!GLOBALS.has(n.argument.name)) return 'J.typeof_global('+str(n.argument.name)+')'; return 'J.typeof_('+ex(E,n.argument)+')'; }
  if(op==='void'){ exStmt(E,n.argument); return 'null'; }
  if(op==='delete'){ setK(n,'bool'); const t=n.argument; if(t.type!=='MemberExpression') return 'true'; const o=ex(E,t.object); return 'J.del('+o+', '+(t.computed?ex(E,t.property):str(t.property.name))+')'; }
  const a=ex(E,n.argument); const k=kindOf(n.argument);
  setK(n,'num');
  if(op==='-') return k==='num'?'(-'+a+')':'(-J.n('+a+'))';
  if(op==='+') return k==='num'?a:'J.n('+a+')';
  if(op==='~') return 'J.bnot('+a+')';
  throw new Error('unary '+op);
}
function update(E,n,want){
  const d=n.operator==='++'?'1.0':'-1.0';
  const t=n.argument;
  if(t.type==='Identifier'){
    const cur=ex(E,t);
    if(!want){ assignTo(E,t,'J.n('+cur+') + '+d); return null; }
    setK(n,'num');
    const tv=tmp(E); E.W.line(E.ind,'var '+tv+' = J.n('+cur+')'); assignTo(E,t,tv+' + '+d);
    return n.prefix?'('+tv+' + '+d+')':tv;
  }
  // a member: evaluate the object (and key) once
  const o=tmp(E,'_o'); E.W.line(E.ind,'var '+o+' = '+ex(E,t.object));
  const key=t.computed?(()=>{ const k=tmp(E,'_k'); E.W.line(E.ind,'var '+k+' = '+ex(E,t.property)); return k; })():str(t.property.name);
  const getE=t.computed?'J.gi('+o+', '+key+')':'J.g('+o+', '+key+')';
  const setE=v=>t.computed?'J.si('+o+', '+key+', '+v+')':SK(t.property.name)+o+', '+key+', '+v+')';
  const tv=tmp(E); E.W.line(E.ind,'var '+tv+' = J.n('+getE+')');
  E.W.line(E.ind,setE(tv+' + '+d));
  if(!want) return null;
  setK(n,'num');
  return n.prefix?'('+tv+' + '+d+')':tv;
}
const ARITH={'-':'-','*':'*','/':'/'};
function binop(op,a,b,ka,kb){
  if(op==='+'){
    if(ka==='num'&&kb==='num') return ['('+a+' + '+b+')','num'];
    if(ka==='str'&&kb==='str') return ['('+a+' + '+b+')','str'];
    if(ka==='str') return ['('+a+' + J.s('+b+'))','str'];
    if(kb==='str') return ['(J.s('+a+') + '+b+')','str'];
    return ['J.add('+a+', '+b+')',''];
  }
  if(ARITH[op]){ const x=ka==='num'?a:'J.n('+a+')', y=kb==='num'?b:'J.n('+b+')'; return [op==='/'?'J.div('+x+', '+y+')':'('+x+' '+op+' '+y+')','num']; }
  if(op==='%') return ['J.mod('+a+', '+b+')','num'];
  if(op==='**') return ['J.m_pow('+a+', '+b+')','num'];
  if(op==='==='||op==='==') return [(b==='null'?'('+a+' == null)':a==='null'?'('+b+' == null)':(op==='==='?'J.eq(':'J.leq(')+a+', '+b+')'),'bool'];
  if(op==='!=='||op==='!=') return [(b==='null'?'('+a+' != null)':a==='null'?'('+b+' != null)':'(not '+(op==='!=='?'J.eq(':'J.leq(')+a+', '+b+'))'),'bool'];
  if(op==='<'||op==='>'||op==='<='||op==='>='){
    if(ka==='num'&&kb==='num') return ['('+a+' '+op+' '+b+')','bool'];
    return ['J.'+({'<':'lt','>':'gt','<=':'le','>=':'ge'})[op]+'('+a+', '+b+')','bool'];
  }
  if(op==='|') return ['J.bor('+a+', '+b+')','num'];
  if(op==='&') return ['J.band('+a+', '+b+')','num'];
  if(op==='^') return ['J.bxor('+a+', '+b+')','num'];
  if(op==='<<') return ['J.shl('+a+', '+b+')','num'];
  if(op==='>>') return ['J.shr('+a+', '+b+')','num'];
  if(op==='>>>') return ['J.ushr('+a+', '+b+')','num'];
  if(op==='in') return ['J.has_key('+b+', '+a+')','bool'];
  if(op==='instanceof') return ['J.instance_of('+a+', '+b+')','bool'];
  throw new Error('binary '+op);
}
function binary(E,n){
  if(n._und){ setK(n,'bool'); return n._neg?'(not '+n._und+')':n._und; }   // p===undefined on a parameter: was it passed?
  let a=ex(E,n.left), b;
  const r=trial(E,E2=>ex(E2,n.right));
  if(!r.lines.length) b=r.e;
  else { if(n.left.type!=='Literal'){ const t=tmp(E); E.W.line(E.ind,'var '+t+' = '+a); a=t; } b=ex(E,n.right); }   // the right side has statements: keep the left side's value from before them, as JavaScript does
  const [e,k]=binop(n.operator,a,b,kindOf(n.left),kindOf(n.right));
  if(k) setK(n,k);
  return e;
}
function logical(E,n){
  const op=n.operator;
  const ka=kindOf(n.left);
  if(op==='??'){
    const a=ex(E,n.left);
    const r=trial(E,E2=>ex(E2,n.right));
    const av=isPure(n.left)?a:(()=>{ const t=tmp(E); E.W.line(E.ind,'var '+t+' = '+a); return t; })();
    if(!r.lines.length) return '('+av+' if '+av+' != null else '+r.e+')';
    const t=tmp(E); E.W.line(E.ind,'var '+t+' = '+av); E.W.line(E.ind,'if '+t+' == null:'); const E2=sub(E); const v=ex(E2,n.right); E.W.line(E2.ind,t+' = '+v); return t;
  }
  const a=ex(E,n.left);
  const r=trial(E,E2=>ex(E2,n.right));
  const kb=kindOf(n.right); if(ka&&ka===kb) setK(n,ka);
  if(ka==='bool'&&kb==='bool'&&!r.lines.length){ setK(n,'bool'); return '('+a+(op==='&&'?' and ':' or ')+r.e+')'; }
  const av=isPure(n.left)&&a.length<80?a:(()=>{ const t=tmp(E); E.W.line(E.ind,'var '+t+' = '+a); return t; })();
  const test=ka==='bool'?av:'J.t('+av+')';
  if(!r.lines.length) return op==='||'?'('+av+' if '+test+' else '+r.e+')':'('+r.e+' if '+test+' else '+av+')';
  const t=tmp(E); E.W.line(E.ind,'var '+t+' = '+av);
  E.W.line(E.ind,'if '+(op==='||'?'not ':'')+(ka==='bool'?t:'J.t('+t+')')+':');
  const E2=sub(E); const v=ex(E2,n.right); E.W.line(E2.ind,t+' = '+v);
  return t;
}
function assign(E,n,want){
  const op=n.operator, t=n.left;
  if(op==='='){
    if(t.type==='Identifier'||t.type==='MemberExpression'&&isPure(t.object)&&(!t.computed||isPure(t.property))){
      const v=ex(E,n.right);
      if(!want){ assignTo(E,t,v); return null; }
      const tv=/^[\w]+$/.test(v)||/^-?[\d.]+$/.test(v)?v:(()=>{ const x=tmp(E); E.W.line(E.ind,'var '+x+' = '+v); return x; })();
      assignTo(E,t,tv); setK(n,kindOf(n.right)); return tv;
    }
    if(t.type==='MemberExpression'){
      const o=tmp(E,'_o'); E.W.line(E.ind,'var '+o+' = '+ex(E,t.object));
      const key=t.computed?(()=>{ const k=tmp(E,'_k'); E.W.line(E.ind,'var '+k+' = '+ex(E,t.property)); return k; })():null;
      const v=ex(E,n.right); const tv=tmp(E); E.W.line(E.ind,'var '+tv+' = '+v);
      E.W.line(E.ind,t.computed?'J.si('+o+', '+key+', '+tv+')':(t.property.name==='length'?'J.set_len('+o+', '+tv+')':SK(t.property.name)+o+', '+str(t.property.name)+', '+tv+')'));
      return want?tv:null;
    }
    const v=ex(E,n.right); const tv=tmp(E); E.W.line(E.ind,'var '+tv+' = '+v); bindPattern(E,t,tv,'assign'); return want?tv:null;
  }
  // compound: a op= b
  const bop=op.slice(0,-1);
  if(bop==='||'||bop==='&&'||bop==='??'){
    // a ||= b: assign only when needed
    const cur=ex(E,t);
    const test=bop==='??'?'('+cur+' == null)':(bop==='||'?'not J.t('+cur+')':'J.t('+cur+')');
    E.W.line(E.ind,'if '+test+':'); const E2=sub(E); const v=ex(E2,n.right); assignTo(E2,t,v);
    return want?ex(E,t):null;
  }
  if(t.type==='Identifier'){
    const cur=ex(E,t), b=ex(E,n.right);
    const [e]=binop(bop,cur,b,kindOf(t),kindOf(n.right));
    assignTo(E,t,e);
    return want?ex(E,t):null;
  }
  const o=tmp(E,'_o'); E.W.line(E.ind,'var '+o+' = '+ex(E,t.object));
  const key=t.computed?(()=>{ const k=tmp(E,'_k'); E.W.line(E.ind,'var '+k+' = '+ex(E,t.property)); return k; })():str(t.property.name);
  const getE=t.computed?'J.gi('+o+', '+key+')':'J.g('+o+', '+key+')';
  const b=ex(E,n.right);
  const [e]=binop(bop,getE,b,'',kindOf(n.right));
  const tv=tmp(E); E.W.line(E.ind,'var '+tv+' = '+e);
  E.W.line(E.ind,t.computed?'J.si('+o+', '+key+', '+tv+')':SK(t.property.name)+o+', '+key+', '+tv+')');
  return want?tv:null;
}

// ------------------------------------------------------------------ run
const only=process.argv.slice(2);
PROF=!!process.env.JS2GD_PROF;
fs.mkdirSync(OUT,{recursive:true}); fs.mkdirSync(TOUT,{recursive:true});
let n=0;
for(const F of PARSED){
  if(only.length&&!only.includes(F.f)) continue;
  const out=translateFile(F);
  fs.writeFileSync(path.join(F.test?TOUT:OUT,F.f.replace(/^groups\//,'').replace(/\.js$/,'').replace(/[-.]/g,'_')+'.gd'),out);
  n++;
}
// the fixed tables (see "data out" above), one file per source file, and no stale ones left behind
const DOUT=path.join(ROOT,'godot','data'); fs.mkdirSync(DOUT,{recursive:true});
for(const f of fs.readdirSync(DOUT)) if(/\.json$/.test(f)&&!(f.replace(/\.json$/,'') in DATA)) fs.unlinkSync(path.join(DOUT,f));
for(const stem in DATA) fs.writeFileSync(path.join(DOUT,stem+'.json'),JSON.stringify(DATA[stem],null,1).replace(/[\u2028\u2029]/g,c=>c==='\u2028'?'\\u2028':'\\u2029')+'\n');
// the page's CSS, which inside.js lays pages out by (window.__css, as tests/load-game.js gives it)
fs.writeFileSync(path.join(OUT,'page_css.gd'),'# Generated by godot/port/js2gd.js from src/style.css.\nclass_name L_PageCss\nextends RefCounted\n\nconst CSS = '+str(fs.readFileSync(path.join(SRC,'style.css'),'utf8'))+'\n');
// the order the files' top-level code runs in, as in the built page
fs.writeFileSync(path.join(OUT,'rules_order.gd'),'# Generated by godot/port/js2gd.js: the files in the order the built page runs them.\nclass_name L_Order\nextends RefCounted\n\nstatic func run_all():\n\tJ.data_plain('+JSON.stringify(Object.keys(DATA).filter(stem=>!hasDecimal(DATA[stem])))+')\n'+PARSED.filter(F=>!F.test).map(F=>'\t'+F.cls+'._top()').join('\n')+'\n\tJ.data_done()\n');
// the tests' order: the game's files without the bridge (as tests/load-game.js loads index.html), then the tests
fs.writeFileSync(path.join(TOUT,'test_order.gd'),'# Generated by godot/port/js2gd.js: the game as tests/load-game.js loads it, then the tests.\nclass_name LT_Order\nextends RefCounted\n\nstatic func run_all():\n\tJ.data_plain('+JSON.stringify(Object.keys(DATA).filter(stem=>!hasDecimal(DATA[stem])))+')\n'+PARSED.filter(F=>F.f!=='inside.js'&&F.f!=='balance-test.js').map(F=>'\t'+F.cls+'._top()'+(F.test?'':'')).join('\n')+'\n\tJ.data_done()\n');
fs.writeFileSync(path.join(TOUT,'bot_order.gd'),'# Generated by godot/port/js2gd.js: the game as tests/run-balance.js loads it (tests/load-game.js), then the balance bot.\nclass_name LT_BotOrder\nextends RefCounted\n\nstatic func run_all():\n\tJ.data_plain('+JSON.stringify(Object.keys(DATA).filter(stem=>!hasDecimal(DATA[stem])))+')\n'+PARSED.filter(F=>F.f!=='inside.js'&&(!F.test||F.f==='balance-test.js')).map(F=>'\t'+F.cls+'._top()').join('\n')+'\n\tJ.data_done()\n');
console.log('translated '+n+' files into '+path.relative(ROOT,OUT)+' and godot/tests');
