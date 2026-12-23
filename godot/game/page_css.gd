# The page styles, as CSS: page_style.gd reads them to colour and lay out what page_reader.gd makes of a page. Only what
# it reads is here: no hover, animation or phone rules.
class_name L_PageCss
extends RefCounted

const CSS := """
:root{--ground:#080706; --panel:#131110; --panel-2:#1b1816; --well:#0b0a09; --line:#2e2822; --line-2:#4a4036; --bone:#e8dec6; --mute:#ada18b; --brass:#8c6f3d; --gold:#d3a64d; --soul:#8fd46a; --soul-dim:#3f6b2b; --soul-ink:#0d1a09; --blood:#b83a2a; --blood-text:#ee6f5c; --ember:#e08a3c; --ward:#ddd3b8; --ok:#8fd46a; --font-display:'Cinzel','EB Garamond',Georgia,serif; --font-head:'EB Garamond',Georgia,'Times New Roman',serif; --font-lore:'EB Garamond',Georgia,'Times New Roman',serif; --font-body:'Alegreya Sans',system-ui,sans-serif; --font-data:'Alegreya Sans',system-ui,sans-serif; --grain:url("data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='180' height='180'><filter id='n'><feTurbulence type='fractalNoise' baseFrequency='.85' numOctaves='2' stitchTiles='stitch'/><feColorMatrix values='0 0 0 0 1 0 0 0 0 1 0 0 0 0 1 0 0 0 .6 0'/></filter><rect width='100%' height='100%' filter='url(%23n)'/></svg>")}
body{color:var(--bone); font:15px/1.5 var(--font-body); background:radial-gradient(900px 420px at 50% 112%, rgba(63,107,43,.30), transparent 70%), radial-gradient(700px 300px at 12% -6%, rgba(140,111,61,.10), transparent 70%), var(--ground)}
#embers{width:100%; height:100%}
body.hell{background:radial-gradient(1200px 560px at 50% 112%, rgba(210,73,47,.38), transparent 70%),radial-gradient(800px 320px at 50% -10%, rgba(120,24,12,.25), transparent 70%),#0a0403}
.wrap{max-width:1120px}
button{font:inherit}
.num{font-family:var(--font-data)}
.dim{color:var(--mute)}
.bad{color:var(--blood-text)}
.ok{color:var(--ok)}
.top{display:flex; flex-wrap:wrap; justify-content:space-between; gap:14px 24px; border-bottom:1px solid var(--line)}
.brand{display:flex; gap:14px; min-width:0}
.sigil{flex:none; color:var(--soul)}
h1{font:700 clamp(24px,4.6vw,42px)/1.05 var(--font-display); text-transform:uppercase}
.tag{font:400 15px/1.3 var(--font-lore); color:var(--mute)}
.top-meta{display:flex; flex-wrap:wrap; gap:10px 18px; font:600 12px/1 var(--font-head); text-transform:uppercase; color:var(--gold)}
.pips{display:inline-flex; gap:6px; margin-left:8px}
.pip{width:11px; height:11px; border:1px solid var(--soul-dim)}
.pip.on{background:var(--soul); border-color:var(--soul)}
.layout{display:grid; grid-template-columns:minmax(260px,320px) minmax(0,1fr); gap:22px}
.rail,.main{display:flex; flex-direction:column; gap:22px; min-width:0}
.main{grid-column:2}
.rail{grid-column:1}
.win{display:flex; flex-direction:column; gap:12px; min-width:0; padding:18px 16px 16px; background:linear-gradient(180deg,rgba(232,222,198,.035),transparent 45%),var(--panel); border:1px solid var(--line)}
.win-h{display:flex; gap:12px; font:600 12px/1.3 var(--font-head); text-transform:uppercase; color:var(--gold)}
.win-title{font:700 22px/1.15 var(--font-head)}
.lede{color:var(--mute); font:400 16px/1.5 var(--font-lore); max-width:62ch}
.id-row{display:flex; gap:12px}
.who{font:700 20px/1 var(--font-head)}
.badge{display:grid; width:46px; height:46px; flex:none; border:1px solid currentColor; font:700 24px/1 var(--font-head); background:rgba(0,0,0,.35)}
.r0{color:#a39a8c}
.r1{color:var(--soul)}
.r2{color:var(--gold)}
.r3{color:var(--ember)}
.r4{color:#e5604b}
.r5{color:#f2e2a8}
.meter{display:flex; flex-direction:column; gap:4px}
.m-top{display:flex; justify-content:space-between; gap:8px; font:500 11px/1 var(--font-data); text-transform:uppercase; color:var(--mute)}
.m-top .num{color:var(--bone)}
.bar{height:8px; background:var(--well); border:1px solid var(--line)}
.fill{display:block; height:100%}
.fill.hp{background:linear-gradient(180deg,#d9503e,#8c2418)}
.fill.mp{background:linear-gradient(180deg,#8fb8f0,#33609e)}
.fill.xp{background:linear-gradient(180deg,#e6c06a,#9a7530)}
.stats{display:flex; flex-direction:column; border-top:1px solid var(--line)}
.stat{display:grid; grid-template-columns:minmax(0,1fr) auto auto; gap:10px; padding:9px 0; border-bottom:1px solid var(--line)}
.stat b{display:block; font:600 13px/1.2 var(--font-head); text-transform:uppercase}
.stat small{color:var(--mute); font-size:13px}
.stat .val{font:600 20px/1 var(--font-data)}
.plus{width:32px; height:32px; border:1px solid var(--soul); background:rgba(143,212,106,.06); color:var(--soul); font:600 18px/1 var(--font-data)}
.plus-slot{width:32px}
.chip{display:inline-block; padding:4px 9px; border:1px solid var(--gold); color:var(--gold); font:600 11px/1.2 var(--font-head); text-transform:uppercase}
.derived{display:grid; grid-template-columns:repeat(3,minmax(0,1fr)); gap:8px}
.derived div{border:1px solid var(--line); padding:8px; background:var(--well)}
.derived span{display:block; font:600 10px/1 var(--font-head); text-transform:uppercase; color:var(--mute)}
.derived b{font:600 18px/1 var(--font-data)}
.q-row{display:grid; grid-template-columns:auto minmax(0,1fr) auto; gap:10px; font-size:15px}
.box{width:14px; height:14px; border:1px solid var(--line-2)}
.box.on{background:var(--soul); border-color:var(--soul)}
.q-note{font:400 15px/1.4 var(--font-lore); color:var(--mute)}
.btn{font:600 12px/1 var(--font-head); text-transform:uppercase; color:var(--bone); background:linear-gradient(180deg,#221e1a,#171412); border:1px solid var(--line-2); padding:13px 15px; text-align:center}
.btn.primary{color:#d9f5c3; background:linear-gradient(180deg,#27421b,#172710); border-color:var(--soul)}
.btn.small{padding:9px 11px; font-size:12px}
kbd{font:500 10px var(--font-data); border:1px solid currentColor; padding:1px 4px; margin-left:8px; opacity:.65}
.btns{display:flex; flex-wrap:wrap; gap:10px}
.note{padding:10px 12px; background:var(--well); border:1px solid var(--line); border-left:2px solid var(--soul); font-size:15px; display:flex; gap:10px}
.note i{font:600 10px/1 var(--font-head); font-style:normal; text-transform:uppercase; color:var(--soul); flex:none}
.note.ok i{color:var(--ok)}
.note.bad i{color:var(--blood-text)}
.notes{display:flex; flex-direction:column; gap:8px}
.more-l,.more-h{font:600 10.5px/1 var(--font-head); text-transform:uppercase; color:var(--brass); margin-left:4px}
.more-h,details.more[open]>summary .more-l,details.more[open]:not(.keep)>summary .more-1{display:none}
details.more[open]>summary .more-h{display:inline}
.sdesc>summary .more-l,.sdesc>summary .more-h{display:none!important}
.sdesc>summary b{display:inline}
.st-g{margin-left:6px}
.st-g .sg{width:.95em; height:.95em}
.sdesc .more-b small{display:block}
.derived .sg{display:flex; width:16px; height:16px}
.gates{display:grid; grid-template-columns:repeat(auto-fill,minmax(min(100%,330px),1fr)); gap:12px}
.gate{display:flex; flex-direction:column; padding:0; border:1px solid var(--line); background:linear-gradient(90deg,rgba(0,0,0,.35),transparent),var(--panel-2)}
.gate{background:linear-gradient(180deg,color-mix(in srgb,var(--g1,#000) 70%,transparent),transparent 60%),var(--panel-2)}
.g-head{height:104px; background:linear-gradient(160deg,var(--g1,#1a1714),#080706); border-bottom:2px solid color-mix(in srgb,var(--g2,#5a4a3a) 55%,#000)}
.gate>.badge{width:40px; height:40px; font-size:22.5px; background:rgba(8,7,6,.78)}
.g-por{width:74px; height:74px; display:grid; border:1px solid var(--line-2); border-bottom:0; background:radial-gradient(circle at 50% 40%,color-mix(in srgb,var(--g2,#5a4a3a) 35%,#0b0a09),#070605 70%)}
.g-por .ico{width:66px; height:66px; border:0; background:none}
.g-por.unknown svg{width:66px; height:66px}
.g-por.unknown b{font:600 24px/1 var(--font-head); color:#6a604c}
.g-seal{width:100%; height:100%}
.g-lock{width:32px; height:37px}
.g-sealtxt{padding:2px 8px; background:rgba(5,4,3,.85); border:1px solid var(--line); font:500 11px/1.3 var(--font-data); text-transform:uppercase; color:var(--bone)}
.gate.locked .g-por{display:none}
.g-body{padding:10px 12px 4px; min-width:0}
.gate.cursed{border-color:#7a2a1c}
.gate.locked{opacity:.6}
.gate h3{font:700 19px/1.15 var(--font-head)}
.gate p{color:var(--mute); font:400 15px/1.4 var(--font-lore)}
.gate .meta{font:500 11px/1.4 var(--font-data); text-transform:uppercase; color:var(--mute)}
.hm{display:inline-flex; gap:1px}
.hm svg{width:9px; height:9px}
.chip-btn:not(.on) .hm svg{opacity:.7}
.row{display:grid; grid-template-columns:repeat(auto-fill,minmax(200px,1fr)); gap:10px}
.group-h{font:600 11px/1 var(--font-head); text-transform:uppercase; color:var(--mute)}
.unit{display:flex; flex-direction:column; gap:6px; min-width:0; text-align:left; color:inherit; background:var(--panel-2); border:1px solid var(--line); padding:10px; font:inherit}
.unit.foe{border-color:rgba(184,58,42,.4)}
.unit.foe.sel{border-color:var(--blood-text)}
.unit.ally{border-color:rgba(63,107,43,.55)}
.unit.dead{opacity:.32}
.unit.dead .u-name{text-decoration:line-through}
.unit.elite .u-name{color:var(--gold)}
.row.minis{grid-template-columns:repeat(auto-fill,minmax(150px,1fr)); gap:6px}
.unit.mini{padding:6px 7px; gap:3px}
.unit.mini .u-head{gap:7px}
.unit.mini .ico{width:34px; height:34px}
.unit.mini .ico svg{width:28px; height:28px}
.unit.mini .ico .rb{display:none}
.unit.mini .u-name{font-size:14.5px}
.row.side>.unit:not(.mini){grid-column:span 2}
.unit.mini .u-sub{font:500 11.5px/1.3 var(--font-body)}
.unit.mini .u-hp{font-size:12px}
.unit.mini .fx{font-size:14px}
.btn.bulk{color:var(--tc); border-color:var(--tc)}
.trait.cmdr{border-color:var(--gold); color:var(--gold)}
.slot.away{background:transparent; opacity:.7}
.raid-row{display:flex; justify-content:space-between; gap:10px; padding:8px 10px; border:1px solid var(--line-2); background:var(--well)}
.raid-log{font:400 12.5px/1.5 var(--font-data)}
.raid-log .ok{color:var(--ok)}
.raid-log .bad{color:var(--blood-text)}
.rift-w{border-color:#4a2a3a; background:linear-gradient(160deg,rgba(90,30,50,.22),transparent 60%),var(--panel)}
.rift-w.locked{opacity:.75}
.rift-pick{display:flex; gap:10px; flex-wrap:wrap}
.rift-pick>b{font-size:17.5px; min-width:84px; text-align:center}
.door b kbd{margin-left:8px}
i,em{font-style:normal}
.u-top{display:flex; gap:6px; flex-wrap:wrap}
.rk{font:700 12px/1 var(--font-head); border:1px solid currentColor; padding:2px 5px}
.u-tag{font:600 10px/1.2 var(--font-head); text-transform:uppercase; color:var(--mute)}
.u-name{font:700 16px/1.2 var(--font-head)}
.u-sub{font-size:12px; color:var(--mute)}
.u-hp{font-size:12px}
.sh-t{color:var(--ward)}
.fx{font:700 15px/1 var(--font-data)}
.fx.neg{color:var(--blood-text)}
.fx.pos{color:var(--ok)}
.fx.cmb{font-size:13px; color:var(--gold)}
.unit.mini .fx.cmb{font-size:12px}
.intent{display:flex; gap:4px; font:600 11px/1.2 var(--font-data); color:var(--mute)}
.intent svg{flex:none}
.intent.i-atk{color:var(--blood-text)}
.intent.i-abil{color:var(--gold)}
.intent.i-frozen{color:var(--ward)}
.intent{flex-wrap:wrap}
.kn{font:700 11px/1.2 var(--font-data); color:var(--bone); margin-left:2px}
.charge .kn{display:inline-block}
.kn-crit,.kn-exe,.kn-ord,.ord-h{font:600 10px/1.2 var(--font-data); color:var(--mute)}
.kn-crit{padding:0 3px; border:1px solid currentColor; border-radius:2px; color:var(--ember)}
.intent-2,.kn-ans{font:600 10px/1.25 var(--font-data); color:var(--mute)}
.kn-ans{color:var(--ok)}
.charge .kn-ans{color:var(--bone)}
.kn-exe{display:inline-block; padding:0 4px; border-left:2px solid var(--blood-text); color:var(--blood-text)}
.kn-ord{display:block; color:#ffb48a}
.ord-h{margin-left:5px; opacity:.85}
.log{padding:10px 12px; background:var(--well); border:1px solid var(--line); display:flex; flex-direction:column; gap:3px; font:400 12.5px/1.45 var(--font-data)}
.log li{color:var(--mute)}
.log .bad{color:var(--blood-text)}
.log .ok{color:var(--ok)}
.corpses,.army{display:flex; flex-direction:column; gap:10px}
.corpse{display:grid; grid-template-columns:minmax(0,1fr) auto; gap:12px; padding:12px; border:1px solid var(--soul-dim); background:linear-gradient(90deg,rgba(63,107,43,.14),transparent 70%),var(--panel-2)}
.corpse.done{opacity:.8}
.corpse.raised{border-color:var(--soul); opacity:1}
.corpse.failed{border-color:var(--line); background:var(--well); opacity:.55}
.corpse .u-name{font-size:18.5px}
.minion{display:grid; grid-template-columns:minmax(0,1fr) auto; gap:12px; padding:12px; border:1px solid rgba(63,107,43,.5); background:linear-gradient(90deg,rgba(63,107,43,.10),transparent 60%),var(--panel-2)}
.minion .u-name{font-size:18.5px}
.minion .bars{display:grid; grid-template-columns:1fr 1fr; gap:10px}
.slots{display:inline-flex; gap:5px; margin-left:8px}
.slot{width:10px; height:10px; border:1px solid var(--soul-dim)}
.slot.on{background:var(--soul); border-color:var(--soul)}
.m-acts{display:flex; flex-wrap:wrap; gap:6px; justify-content:flex-end; min-width:0}
.reserve{border-top:1px dashed var(--line-2); display:flex; flex-direction:column; gap:8px; min-width:0}
.res-h{display:flex; gap:12px; font:600 11px/1.3 var(--font-head); text-transform:uppercase; color:var(--mute)}
.reserve .minion,.reserve .mrow{border-color:var(--line-2)}
.swap-pick{grid-column:1/-1; display:grid; gap:6px; border-top:1px dashed var(--line-2)}
.wait-row{grid-template-columns:auto auto minmax(0,1fr) auto}
.army.pgrid{display:grid; grid-template-columns:repeat(auto-fill,minmax(104px,1fr)); gap:10px}
.mport{display:flex; flex-direction:column; min-width:0}
.mp-btn{display:flex; flex-direction:column; gap:4px; width:100%; min-width:0; padding:9px 6px 7px; border:1px solid var(--line-2); border-radius:2px; background:var(--grain),linear-gradient(180deg,rgba(255,240,215,.035),rgba(0,0,0,.32)),var(--panel-2); color:var(--bone); font:inherit}
.mport.on .mp-btn{border-color:var(--gold)}
.mport .ico{width:78px; height:78px}
.mport .ico svg{width:68px; height:68px}
.mport .ico .rb{width:21px; height:21px}
.mp-hp{display:block; width:78px; max-width:100%; height:6px; background:#070605; border:1px solid #2a221a}
.mp-hp i{display:block; height:100%; background:linear-gradient(180deg,#d9503e,#8c2418)}
.mport.low .mp-hp i{background:linear-gradient(180deg,#f07a5c,#b03a22)}
.mport.down .mp-nm{color:var(--mute)}
.mp-lv{min-width:22px; height:20px; padding:0 4px; display:grid; border:1px solid var(--trim); background:#0d0b0a; font:600 12px/1 var(--font-data); color:var(--bone)}
.mp-st{display:flex; flex-direction:column; gap:4px}
.mp-st i{width:6px; height:6px; border:1px solid var(--trim); background:#0d0b0a}
.mp-st i.on{background:var(--gold); border-color:#e9c877}
.mp-nm{max-width:100%; font:600 13px/1.25 var(--font-head)}
.mport.elite .mp-nm{color:var(--gold)}
.mp-gear{display:flex; gap:6px; width:auto; height:auto; padding:2px 4px}
.mp-gear i{display:block; flex:none; width:11px; height:11px; border:1px solid #e9c877; background:var(--tc,#0d0b0a)}
.mp-gear i.empty{border:1px solid #b89a5e; background:#0d0b0a}
.mp-tr{display:flex; flex-wrap:wrap; justify-content:center; gap:3px; max-width:100%}
.mp-tr .tg{display:inline-grid; width:17px; height:17px; border:1px solid var(--trim); border-radius:2px; background:#120f0c; font:600 10px/1 var(--font-head); color:var(--bone)}
.mp-tr .tg.cmdr{color:var(--gold); border-color:#8c6f3d}
.mp-tr .tg.mk{color:var(--ember); border-color:#6b4026}
.mp-card{grid-column:1/-1; min-width:0}
.mp-card .u-head>.ico{display:none}
.u-head{display:flex; gap:10px; min-width:0}
.u-id{display:flex; flex-direction:column; gap:4px; min-width:0}
.ico{flex:none; display:grid; width:56px; height:56px; border:1px solid currentColor; background:radial-gradient(circle at 50% 38%,rgba(255,240,210,.07),rgba(0,0,0,.7))}
.ico svg{width:48px; height:48px}
.ico svg .m{opacity:.62}
.ico.elite{color:var(--gold)}
.rb{width:19px; height:19px; border-radius:50%; background:#0d0b0a; border:1px solid currentColor; display:grid}
.rb svg{width:11px!important; height:11px!important}
.rb.gl{font:700 10px/1 var(--font-data); color:var(--rc,currentColor); border-color:currentColor}
.unit .rb{width:16px; height:16px}
.unit .rb svg{width:9px!important; height:9px!important}
.ico.boss{width:66px; height:66px}
.ico.boss svg{width:58px; height:58px}
:root{--t0:#b4ab9d; --t1:#7fd35a; --t2:#5fa8f0; --t3:#b684ec; --t4:#f2902e; --t5:#f6e8b4}
.t0{--tc:var(--t0)}
.t1{--tc:var(--t1)}
.t2{--tc:var(--t2)}
.t3{--tc:var(--t3)}
.t4{--tc:var(--t4)}
.t5{--tc:var(--t5)}
.tn{color:var(--tc)}
.tabs{display:flex; flex-wrap:wrap; gap:8px}
.tab{font:600 12px/1 var(--font-head); text-transform:uppercase; padding:12px 16px; background:transparent; color:var(--mute); border:1px solid var(--line)}
.tab[aria-selected="true"]{color:var(--gold); border-color:var(--gold); background:rgba(211,166,77,.08)}
.items{display:flex; flex-direction:column; gap:10px}
.item{display:grid; grid-template-columns:auto minmax(0,1fr) auto; gap:12px; padding:10px 12px; border:1px solid var(--line); border-left:3px solid var(--tc); background:linear-gradient(90deg,rgba(255,240,210,.05),transparent 55%),var(--panel-2)}
.item .ico{width:52px; height:52px; color:var(--tc)}
.item .ico svg{width:44px; height:44px}
.i-body{min-width:0; display:flex; flex-direction:column; gap:4px}
.i-top{display:flex; flex-wrap:wrap; gap:2px 10px}
.i-name{font:700 15px/1.2 var(--font-head); color:var(--tc)}
.i-tag{font:600 10px/1.2 var(--font-head); text-transform:uppercase; color:var(--mute)}
.i-stats{display:flex; flex-wrap:wrap; gap:2px 12px; font:400 12px/1.4 var(--font-data); color:var(--bone)}
.i-fx{font:400 15px/1.3 var(--font-lore); color:var(--gold)}
.i-acts{display:flex; flex-direction:column; gap:6px}
.item.t5{border-color:var(--t5)}
.item.t5 .i-name{background:linear-gradient(90deg,#f6e8b4,#fff,#e0b84d,#f6e8b4); color:transparent}
.ico.t0,.ico.t1,.ico.t2,.ico.t3,.ico.t4,.ico.t5{color:var(--tc)}
.ico svg .glint{opacity:.7}
.ico.t4 svg .glint{opacity:.6}
.drop{display:grid; grid-template-columns:minmax(0,1fr) auto auto; gap:4px 10px; font-size:14px}
.drop .tn{font:600 13px/1.2 var(--font-head)}
.stat .val .gb{color:var(--soul); font-size:13px}
.rail .item{grid-template-columns:auto minmax(0,1fr)}
.rail .i-acts{grid-column:1/-1; flex-direction:row; flex-wrap:wrap}
.ico.unk{color:var(--line-2)}
:root{--hell:#d2492f; --hell-d:#7a2417}
.tab.hell[aria-selected="true"]{color:#ff8a6a; border-color:var(--hell); background:rgba(210,73,47,.12)}
.tab.hell{color:#e07a5c}
.tab.hell{border-color:#5a2418}
.tw-hero{display:grid; gap:8px; padding:14px; border:1px solid var(--hell-d); background:linear-gradient(180deg,rgba(122,36,23,.28),rgba(0,0,0,.2))}
.tw-hero b{font:700 12px/1 var(--font-data); text-transform:uppercase; color:#ff8a6a}
.tw-prog{height:8px; background:#1a0f0c; border:1px solid var(--hell-d)}
.tw-prog i{display:block; height:100%; background:linear-gradient(90deg,var(--hell-d),#ff8a3c)}
.chips{display:flex; flex-wrap:wrap; gap:8px}
.chips .btn{min-width:0}
.tw-row{display:grid; grid-template-columns:auto minmax(0,1fr); gap:12px; padding:12px; border:1px solid var(--line); background:rgba(0,0,0,.25)}
.tw-row.locked{opacity:.55}
.tw-row.final{border-color:var(--hell)}
.tw-fl{font:700 11px/1 var(--font-data); color:var(--hell-text,#ee6f5c); text-transform:uppercase}
.tw-row h4{font:700 17px/1.2 var(--font-head)}
.tw-uq{display:grid; gap:8px}
.tw-got{font:600 10px/1 var(--font-data); text-transform:uppercase; color:var(--ok)}
.item .i-floor{color:#ff8a6a}
.item .i-aw{color:var(--gold)}
.ttl{font:400 15px/1.2 var(--font-lore); color:var(--gold)}
.tt-row{display:grid; grid-template-columns:minmax(0,1fr) auto; gap:12px; padding:10px 12px; border:1px solid var(--line); background:rgba(0,0,0,.25)}
.tt-row.on{border-color:var(--gold); background:rgba(211,166,77,.07)}
.tt-row.off{opacity:.5}
.tt-row h4{font:700 16px/1.2 var(--font-head)}
.codebox{width:100%; background:rgba(0,0,0,.4); color:var(--bone); border:1px solid var(--line-2); padding:10px; font:12px/1.4 var(--font-data)}
.gearbtn{width:42px; height:42px; display:grid; padding:0; color:var(--gold); background:linear-gradient(180deg,#221e1a,#171412); border:1px solid var(--line-2)}
.gearbtn.on{border-color:var(--gold); background:rgba(211,166,77,.1)}
.tip{display:flex; flex-wrap:wrap; justify-content:space-between; gap:10px 16px; padding:12px 14px; border:1px solid var(--soul-dim); border-left:3px solid var(--soul); background:linear-gradient(90deg,rgba(63,107,43,.16),rgba(19,17,16,.9))}
.actbar{display:flex; flex-direction:column; gap:10px}
.tw-hero.abyss{border-color:var(--hell)}
.traits{display:flex; flex-wrap:wrap; gap:5px}
.trait{font:600 10px/1.2 var(--font-head); text-transform:uppercase; padding:3px 6px; border:1px solid var(--soul-dim); color:var(--ok)}
.evo{font:500 11px/1.2 var(--font-data); color:var(--mute); padding:3px 0}
.help-p{max-width:72ch}
.unit.charging,.unit.foe.charging{border-color:var(--ember)}
.charge{display:block; padding:5px 8px; text-align:left; background:linear-gradient(90deg,rgba(184,58,42,.42),rgba(184,58,42,.14)); border-left:3px solid var(--ember); color:#ffd2b8; font:600 12px/1.3 var(--font-body)}
.charge b{display:block; color:#ffb48a; font:700 11px/1.25 var(--font-head); text-transform:uppercase}
.charge-h{display:block; color:var(--bone)}
.btn.answer{border-color:var(--ember)}
.ans-m{display:inline-block; width:7px; height:7px; background:var(--ember)}
.gold-n{display:inline-flex; gap:5px; color:var(--gold); font-family:var(--font-data); font-weight:600}
.gold-n .coin{flex:none}
.btn .gold-n{color:inherit}
.loot-line{display:flex; flex-wrap:wrap; gap:8px}
.tro-chip{font:500 12px/1.2 var(--font-body); padding:4px 8px; border:1px solid var(--line-2); background:var(--well); color:var(--bone)}
.btn.potion{color:#f2b49e; border-color:rgba(184,58,42,.55)}
.danger-zone{border:1px solid rgba(184,58,42,.45); background:rgba(184,58,42,.06); padding:12px 14px}
.gear-row{grid-column:1/-1; display:grid; gap:8px; border-top:1px dashed var(--line-2)}
.gear-h{display:flex; flex-wrap:wrap; gap:6px 12px}
.gear-slots{display:grid; grid-template-columns:repeat(auto-fit,minmax(190px,1fr)); gap:8px}
.gslot{display:flex; gap:8px; padding:6px; border:1px solid var(--line-2); background:rgba(0,0,0,.3); min-width:0; font:inherit; color:var(--bone)}
.gslot.empty{justify-content:center; color:var(--mute); font:600 11px/1 var(--font-head); text-transform:uppercase}
.gslot.empty.on{color:var(--gold); border-color:var(--gold)}
.gslot .ico{width:38px; height:38px}
.gslot .ico svg{width:32px; height:32px}
.gs-b{min-width:0; flex:1; display:grid}
.gs-b b{font:700 13px/1.2 var(--font-head); color:var(--tc)}
.gs-b small{color:var(--mute); font:500 10px/1.2 var(--font-data); text-transform:uppercase}
:root{--r:6px}
#app *{text-transform:none!important}
#app h1{text-transform:uppercase!important}
.sigil{opacity:.85}
.top-meta{font:500 14px/1 var(--font-body); color:var(--mute); gap:8px 20px}
.top-meta .gold-n{color:var(--gold)}
.pip,.pip.on{border-radius:2px}
.win{border-radius:10px; background:var(--panel); gap:14px; padding:20px 18px 18px}
.win-h{font:500 13px/1.3 var(--font-body); color:var(--mute); gap:8px}
.win-title{font:600 25px/1.15 var(--font-head)}
.group-h{font:600 15px/1.2 var(--font-head); color:var(--bone)}
.lede{font-size:17.5px}
.btn{border-radius:var(--r); font:600 14px/1.1 var(--font-body); padding:11px 16px; background:#211d1a; border-color:#3a322b}
.btn.small{font-size:14px; padding:8px 12px}
.btn.primary{background:#3a5c2c; border-color:#4c7539; color:#f1f6ea}
.btn.potion{border-color:#5a3029}
kbd{border:0; background:rgba(0,0,0,.35); border-radius:3px; padding:1px 5px; opacity:.7}
.linkbtn{background:none; border:0; padding:2px 0; color:var(--mute); font:500 13px/1.2 var(--font-body); text-decoration:underline}
.tabs{gap:2px 20px; border-bottom:1px solid var(--line)}
.tab{border:0; border-bottom:2px solid transparent; background:none!important; padding:8px 1px 9px; font:600 16px/1.1 var(--font-head); color:var(--mute)}
.tab[aria-selected="true"]{color:var(--bone)}
.tab.hell{border:0; border-bottom:2px solid transparent}
.tab.hell[aria-selected="true"]{color:#ff9a78}
.badge{border-radius:8px; background:rgba(0,0,0,.25)}
.stat b{font:600 16px/1.2 var(--font-head)}
.stat small{font-size:14px}
.plus{border-radius:var(--r)}
.vials{display:grid; grid-template-columns:repeat(2,minmax(0,1fr)); gap:8px}
.vial{display:flex; gap:6px; min-width:0}
.vial svg{flex:none; width:56px; height:76px}
.vial .v-num{width:56px; text-align:center; font:700 15px/1 var(--font-data); color:#f6ecd4}
.v-cap{display:flex; flex-direction:column; gap:4px; min-width:0}
.v-cap b{font:600 12px/1 var(--font-head); text-transform:uppercase; color:var(--mute)}
.v-cap .num{font-size:14px; color:var(--bone)}
.xp-eng .m-top{font-size:11.5px}
.xp-eng .bar{height:5px; border:1px solid #2a221a; border-radius:0; background:#070605}
.xp-eng .fill{border-radius:0}
.stat .plus{width:30px; height:30px; border:1px solid #6b5636; border-radius:2px; background:linear-gradient(180deg,#2a2118,#15100c); color:#e4c98f; font:600 18px/1 var(--font-head)}
.plus-slot{width:30px}
.stat .val{min-width:2.2em; padding:5px 6px; text-align:center; border:1px solid #2a221a; background:#0a0807; color:#e9dcbc}
.chip.pts{border-radius:2px; border:1px solid #6b5636; background:#120e0a; color:#e4c98f; font:600 12px/1.2 var(--font-head)}
.chip{border-radius:999px; font:600 12px/1.2 var(--font-body); padding:4px 10px}
.derived div{border-radius:var(--r); border-color:transparent; background:rgba(0,0,0,.25)}
.derived span{font:500 12px/1 var(--font-body)}
.m-top{font:500 12px/1 var(--font-body)}
.bar{border-radius:999px; border:0; background:rgba(0,0,0,.45)}
.fill{border-radius:999px}
.note{border:0; border-left:2px solid var(--line-2); background:transparent; padding:4px 0 4px 12px; font-size:16px}
.note > i{display:none}
.tip{border:0; border-radius:10px; background:rgba(63,107,43,.13); padding:14px 16px}
.gate,.item,.tt-row,.minion,.corpse,.unit,.gslot,.tw-row{border-radius:8px}
.gate{background:var(--panel-2); border-color:transparent}
.gate h3{font:600 21px/1.15 var(--font-head)}
.gate .meta{font:400 13px/1.45 var(--font-body); color:var(--mute)}
.gate .meta b{font-weight:600; color:var(--bone)}
.danger-easy{color:var(--mute)}
.danger-fair{color:var(--ok)}
.danger-hard{color:var(--ember)}
.danger-deadly{color:var(--blood-text)}
.gate .meta .rec-lv{color:var(--bone)}
.armor-tag{border-bottom:1px dotted currentColor}
.kit{color:#e0b878; border-bottom:1px dotted currentColor}
.kit.unk{color:var(--mute)}
.kit-st{font-size:.85em; color:var(--mute)}
.dt-tag{border-bottom:1px dotted currentColor}
.dt{font-weight:600}
.dt-phys{color:#c9b28a}
.dt-shad{color:#8a7a76}
.dt-frost{color:#eef6f4}
.dt-fire{color:#e25a24}
.dt-rot{color:#dde27a}
.sg-fres svg,.sg-fdmg svg{color:#ff8a4c}
.sg-frres svg,.sg-frdmg svg{color:#8fd0ff}
.sg-rres svg,.sg-rdmg svg{color:#a8d05a}
.sg-sres svg,.sg-sdmg svg{color:#b48cf0}
.u-tag,.i-tag{font:500 12px/1.2 var(--font-body)}
.u-name{font-weight:600}
.trait{border-radius:999px; font:500 11.5px/1.2 var(--font-body); padding:2px 8px}
.tt-row{background:var(--panel-2); border-color:transparent}
.tt-row.on{background:rgba(211,166,77,.07); border-color:rgba(211,166,77,.35)}
.log{border-radius:8px; font:400 13.5px/1.5 var(--font-body)}
.danger-zone{border-radius:8px}
.codebox{border-radius:var(--r)}
.i-stats .roll{color:var(--ok)}
.cmp{font:400 12px/1.4 var(--font-data); color:var(--mute); display:flex; flex-wrap:wrap; gap:2px 10px}
.cmp .up{color:var(--ok)}
.cmp .down{color:var(--blood-text)}
.bag-tools{display:flex; flex-wrap:wrap; gap:6px 14px; font:500 13px/1.2 var(--font-body); color:var(--mute)}
.bag-tools .linkbtn[aria-pressed="true"]{color:var(--bone)}
.event-box{border-radius:10px; background:rgba(211,166,77,.07); border:1px solid rgba(211,166,77,.3); padding:14px 16px; display:grid; gap:8px}
.event-box h4{font:600 19px/1.2 var(--font-head); color:var(--gold)}
.event-box p{font:400 16px/1.4 var(--font-lore)}
.curse-line{display:block; color:#ff9a78}
.farm-line{font-size:13px}
.pstrip{display:none}
.pt{flex:1 1 0; max-width:44px; min-width:0; background:rgba(0,0,0,.55); border:1px solid var(--line)}
.pt b{display:block; height:100%; background:var(--soul)}
.pt.low b{background:var(--blood)}
.pt.down{opacity:.3}
.a-dens{display:inline-flex; gap:10px; margin-left:auto}
.a-dens .linkbtn.on{color:var(--bone); text-decoration:none}
.army.compact{gap:4px}
.mrow{display:grid; grid-template-columns:auto auto minmax(0,1fr) auto auto; gap:3px 8px; padding:5px 8px; min-width:0; border:1px solid rgba(63,107,43,.5); background:var(--panel-2); font:500 13px/1.3 var(--font-body)}
.mr-name{min-width:0}
.mr-mk{display:inline-block; padding:0 4px; border:1px solid rgba(211,166,77,.55); color:var(--gold); font:600 10px/1.4 var(--font-head)}
.mr-hp{display:flex; gap:6px; min-width:0; font-size:13px}
.mr-hp .bar{flex:1; min-width:40px; height:5px}
.mr-hp.low .num{color:var(--blood-text)}
.mr-acts{display:flex; flex-wrap:wrap; gap:4px; justify-content:flex-end; min-width:0}
.mr-acts .btn.small{padding:4px 7px; font-size:11px}
.curse-line b{color:#ffb59c!important}
.dot-t{color:#e58c6e}
.dot-t.poison{color:#9fd47a}
.pills{display:flex; flex-wrap:wrap; gap:3px}
.pill{font:600 10.5px/1.3 var(--font-body); padding:0 5px; border-radius:7px; border:1px solid rgba(232,220,200,.22); background:rgba(10,8,6,.55); color:#d9cfbf}
.pill.p-poison{color:#9fd47a; border-color:rgba(159,212,122,.4)}
.pill.p-blight{color:#b9b46a; border-color:rgba(185,180,106,.45); background:rgba(40,38,14,.6)}
.pill.p-frozen{color:#dfe6e2; border-color:rgba(223,230,226,.4)}
.pill.p-cursed{color:#ff8a6a; border-color:rgba(255,138,106,.4)}
.pill.p-sundered{color:#d08a52; border-color:rgba(208,138,82,.45)}
.pill.p-hexed{color:#b8a48c; border-color:rgba(184,164,140,.45); background:rgba(30,22,18,.65)}
.pill.p-hasted{color:#e8c66a; border-color:rgba(232,198,106,.45)}
.pill.p-shield{color:#e8dcc8; border-color:rgba(232,220,200,.35)}
.free-t{color:var(--ok)}
.cond.up{color:var(--ok)}
.cond.down{color:#ffb59c}
.aff{color:#ffb59c}
.phase-t{color:#ff8a6a}
.dust-n{font:600 13px/1 var(--font-data); color:var(--bone)}
.b-row{display:grid; grid-template-columns:1fr auto; gap:4px 8px; padding:6px 0; border-bottom:1px solid rgba(255,255,255,.05)}
.b-row .u-sub{grid-column:1/-1}
.b-row.claimed{opacity:.55}
.ench{display:flex; flex-wrap:wrap; gap:4px}
.sub-nav{gap:6px}
.step-n{display:inline-grid; width:22px; height:22px; border-radius:50%; border:1px solid var(--line-2); font-size:13px; color:var(--mute)}
.step.on .step-n{border-color:var(--ok); color:var(--ok)}
.spend-strip{display:none}
.souls{display:inline-flex; gap:4px; font:600 12px/1 var(--font-body); color:var(--mute)}
.soul{width:11px; height:11px; border-radius:50%; border:1px solid var(--soul-dim)}
.soul.on{background:var(--soul)}
.btn.ult.primary{background:linear-gradient(180deg,#3d5a2a,#2a3f1d); border-color:var(--soul)}
.ico.secret{color:#e8564a}
.nm-mark{font:600 11px/1 var(--font-body); color:#e8564a; margin-left:6px}
.sec-k{font:600 12px/1.3 var(--font-body); color:#e8564a}
.sec-list{display:flex; flex-wrap:wrap; gap:6px 14px}
.heat{display:flex; flex-wrap:wrap; gap:5px; font-size:14px; color:var(--mute)}
.chip-btn{background:var(--well); color:var(--bone); border:1px solid var(--line-2); border-radius:999px; padding:3px 10px; font:600 12px/1.2 var(--font-body)}
.chip-btn.on{border-color:#c8642c; color:#ffb38a; background:rgba(200,100,44,.12)}
.heat-note{font-size:13.5px}
.b-now{color:var(--bone)}
.chip-lv{font-weight:400; font-size:12px; opacity:.7; margin-left:1px}
.chip-btn.on .chip-lv{opacity:.9}
.omen-line{border:1px solid #6b2a1e; background:linear-gradient(90deg,rgba(120,30,20,.25),transparent); padding:8px 12px; border-radius:6px; font:13px/1.4 var(--font-body)}
.faith-l{font:600 12px/1.2 var(--font-body)}
.faith-l.hon{color:#e8d9a8}
.faith-l.dis{color:#e8564a}
.faith-l.vesh{color:#a8d8e8}
.faith-l.ulm{color:#b9b46a}
.faith-l.choir{color:#b8a4d8}
ol.boons{font-size:12px}
ol.boons li.dim{opacity:.55}
.rec-v{font:600 14px/1.2 var(--font-body); text-align:right}
.sr-only{width:1px; height:1px; padding:0; border:0}
.moments{display:grid; gap:6px; width:min(92vw,420px)}
.moment{text-align:center; padding:9px 14px; border-radius:8px; background:rgba(10,9,8,.94); border:1px solid var(--soul-dim); color:var(--ok); font:600 15px/1.25 var(--font-head)}
.moment.bad{border-color:#a8452e; color:#ff9a78}
.moment.gold{border-color:var(--gold); color:var(--gold)}
.gain{display:block; color:var(--ok); font-size:12.5px}
.sr{width:1px; height:1px}
.setl.uset{color:#e8c98a}
.setl.uset b{color:var(--gold)}
.m-links{display:flex; gap:14px}
.m-det{display:grid; gap:4px; padding:8px 10px; background:rgba(0,0,0,.25); border-radius:6px; font-size:14px}
.m-det div{display:grid; grid-template-columns:96px minmax(0,1fr); gap:8px}
.m-det b{color:var(--mute); font-weight:600}
.rn-row{display:flex; gap:6px}
.rn-in{flex:1; min-width:0; background:var(--well); color:var(--bone); border:1px solid var(--line-2); border-radius:6px; padding:6px 8px; font:inherit}
.fold{margin-left:auto; background:none; border:1px solid var(--line); border-radius:6px; color:var(--mute); font:600 12px/1 var(--font-body); padding:4px 8px}
.fold-sum{display:none; color:var(--mute); font-weight:400}
.win.folded{gap:0}
.win.folded>:not(.win-h){display:none!important}
.win.folded .fold-sum{display:inline}
.mini-hp{display:none}
.cx-row{grid-template-columns:minmax(0,1fr)}
.cx-row .u-sub b{color:var(--bone); font-weight:600}
.life{display:grid; grid-template-columns:repeat(auto-fill,minmax(120px,1fr)); gap:8px}
.life div{background:rgba(0,0,0,.25); border-radius:var(--r); padding:8px 10px; display:grid; gap:2px}
.life span{font:500 12px/1 var(--font-body); color:var(--mute)}
.life b{font:600 18px/1.1 var(--font-data); color:var(--bone)}
.hist{width:100%; font:400 13.5px/1.35 var(--font-body)}
.hist th{text-align:left; font-weight:600; color:var(--mute); padding:6px 8px; border-bottom:1px solid var(--line)}
.hist td{padding:6px 8px; border-bottom:1px solid rgba(255,255,255,.04)}
.hist .num{text-align:right}
.doors{display:grid; grid-template-columns:repeat(auto-fit,minmax(190px,1fr)); gap:8px}
.door{display:grid; gap:4px; text-align:left; border-radius:10px; border:1px solid var(--line-2); background:var(--panel-2); color:var(--bone); padding:12px 14px; font:400 13px/1.4 var(--font-body)}
.door b{font:600 17px/1.2 var(--font-head)}
.door span{color:var(--mute)}
.dl{display:flex; flex-wrap:wrap; gap:4px 6px; border-top:1px solid var(--line-2)}
.dl .dlh,.dl .dlb{color:var(--bone); font-weight:600}
.door .df{color:var(--bone)}
.df small{margin-left:4px; color:var(--mute)}
.door .df.el{color:#ee8f6f}
.setl{font:400 12px/1.4 var(--font-body); color:var(--mute)}
.setl .on{color:var(--ok)}
.cmd-l{font:500 13px/1.2 var(--font-body); color:var(--mute)}
.log li.story,.note.story span{font:400 16px/1.5 var(--font-lore); color:var(--gold)}
.note.down i{color:var(--gold)}
.down-t{color:var(--gold)}
.log li.boss{font:400 14.5px/1.4 var(--font-lore); color:#ffb59c}
.chron{border-radius:8px; background:var(--panel-2); padding:8px 12px}
.chron summary{font:600 16px/1.3 var(--font-head); color:var(--bone)}
.chron p{font:400 16px/1.5 var(--font-lore); color:var(--bone)}
.filebtn input{opacity:0; font-size:0}
body.compact .top{gap:8px 14px}
body.compact .sigil{width:38px; height:38px}
body.compact h1{font-size:clamp(20px,5vw,30px)}
body.compact .tag{display:none}
body.compact .layout{gap:12px}
body.compact .win{padding:12px 11px 11px; gap:9px}
body.compact .win-title{font-size:20.5px}
body.compact .lede{font-size:15px}
body.compact .group-h{font-size:14.5px}
body.compact .tabs{flex-wrap:nowrap; gap:0 16px}
body.compact .tab{flex:0 0 auto; font-size:15.5px}
body.compact .btn{padding:8px 11px; font-size:14px}
body.compact .btn.small{padding:6px 9px; font-size:13px}
body.compact .btns{gap:6px}
body.compact .items{gap:6px}
body.compact .item,body.compact .tt-row{padding:7px 9px; gap:9px}
body.compact .tt-row h4{font-size:15.5px}
body.compact .u-sub{font-size:13.5px}
body.compact .note{font-size:14.5px}
body.compact .ico{width:44px; height:44px}
body.compact .ico svg{width:38px; height:38px}
body.compact .ico.boss{width:52px; height:52px}
body.compact .ico.boss svg{width:46px; height:46px}
body.compact .item .ico{width:40px; height:40px}
body.compact .item .ico svg{width:34px; height:34px}
body.compact .g-head{height:64px}
body.compact .g-por{width:52px; height:52px}
body.compact .g-por .ico,body.compact .g-por.unknown svg{width:46px; height:46px}
body.compact .gate p{display:none}
body.compact .minion,body.compact .corpse{padding:8px 10px; gap:8px}
body.compact .row{gap:6px}
body.compact .unit{padding:7px; gap:4px}
body.compact .unit .ico{width:32px; height:32px}
body.compact .unit .ico svg{width:27px; height:27px}
body.compact .log{font-size:13px; padding:7px 9px}
body.compact .stat{padding:5px 0}
body.compact .q-row{font-size:14px}
body.compact .meter{gap:2px}
body.compact .b-row{padding:4px 0}
#bossbg{opacity:0; --bb1:#000; --bb2:#333}
body.bossfight #bossbg{opacity:.75}
body.gatefight #bossbg{opacity:.32}
body.nobg #bossbg{display:none}
body.hc{--mute:#cfc6b6; --line:#5a5048; --line-2:#7a6c5f}
body.hc .fill.hp{background:#ff5a46}
body.hc .fill.mp{background:#9cc6ff}
body.hc .fill.xp{background:#ffd36b}
body.hc .bar{background:#000}
body.hc .u-sub,body.hc .q-note,body.hc .lede{color:#e6ddcc}
:root{--r:2px; --soul:#86b46a; --ok:#8fbf72; --soul-dim:#3a5a2c; --bone:#e2d8c2; --grain:url("data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='180' height='180'><filter id='n'><feTurbulence type='fractalNoise' baseFrequency='.9' numOctaves='3' stitchTiles='stitch'/><feColorMatrix values='0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 .5 -.12'/></filter><rect width='100%25' height='100%25' filter='url(%23n)'/></svg>"); --grime:url("data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='600' height='600'><filter id='g'><feTurbulence type='fractalNoise' baseFrequency='.012' numOctaves='4' seed='11'/><feColorMatrix values='0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 .9 -.35'/></filter><rect width='100%25' height='100%25' filter='url(%23g)'/></svg>")}
body{background:var(--grain),radial-gradient(1200px 700px at 50% 40%,transparent 40%,rgba(0,0,0,.65) 100%),radial-gradient(900px 420px at 50% 112%,rgba(63,90,43,.22),transparent 70%),var(--ground)}
.win{border-radius:3px; border:1px solid #2a241f; background:var(--grain),var(--grime),linear-gradient(180deg,rgba(226,216,194,.035),rgba(0,0,0,.18) 70%),var(--panel)}
.btn{border-radius:2px; background:linear-gradient(180deg,#2a2420,#1a1714); border-color:#3e352d}
.btn.primary{background:linear-gradient(180deg,#46612f,#2b3f1d); border-color:#5b7a3f}
.unit,.minion,.corpse,.item,.gate,.door,.tt-row,.raid-row{border-radius:2px}
.gate{background:var(--grain),linear-gradient(100deg,color-mix(in srgb,var(--g1,#000) 60%,transparent),transparent 65%),var(--panel-2)}
.bar{border-radius:1px}
.ico{border-radius:2px; border-color:color-mix(in srgb,currentColor 55%,#000); background:radial-gradient(circle at 40% 30%,rgba(255,236,205,.10),rgba(0,0,0,0) 60%),radial-gradient(circle at 50% 50%,#1d1a17,#070605 80%)}
.ico svg .m{opacity:1}
.r1{color:#8fb06f}
.r2{color:#c49a4c}
.r3{color:#c97d3e}
.r4{color:#c95744}
.r5{color:#e6d6a2}
.r0{color:#9a9183}
svg.gate-mark{color:var(--g2)}
.tab{border-radius:2px}
#scene{opacity:0}
#scene.on{opacity:.95}
body.fight #scene.on{opacity:.85}
body.nobg #scene{display:none}
#scene svg{width:100%; height:100%}
.tabs kbd{margin-left:10px; font-size:9.5px}
.tabs .keyhint{min-width:34px}
.keys-ov{background:rgba(0,0,0,.62); display:flex; justify-content:center; padding:16px}
.keys-win{max-width:440px; width:100%}
.keys-win .kh{display:flex; justify-content:space-between; gap:10px}
.keys-win h3{font-size:14px; color:var(--gold)}
.raid-odds{font:500 12px/1.3 var(--font-body); color:var(--gold)}
body.gatefight #bossbg{opacity:0}
body.arena #bossbg{opacity:0}
body.arena #scene.on{opacity:1}
.win{background:var(--grain),var(--grime),linear-gradient(180deg,rgba(226,216,194,.035),rgba(0,0,0,.18) 70%),color-mix(in srgb,var(--panel) 84%,transparent)}
.unit .ico{width:64px; height:64px}
.unit .ico svg{width:56px; height:56px}
.unit .ico.boss{width:72px; height:72px}
.unit .ico.boss svg{width:64px; height:64px}
.unit.mini .ico{width:38px; height:38px}
.unit.mini .ico svg{width:32px; height:32px}
.rb{width:16px; height:16px}
.rb svg{width:10px!important; height:10px!important}
.unit .rb{width:14px; height:14px}
.unit .rb svg{width:8px!important; height:8px!important}
.army .mrow .ico{width:28px; height:28px}
.army .mrow .ico svg{width:24px; height:24px}
.mrow .ico .rb{display:none}
.notes{padding:10px 14px; border:1px solid #2a241f; border-radius:3px; background:var(--grain),var(--grime),linear-gradient(180deg,rgba(226,216,194,.035),rgba(0,0,0,.18) 70%),color-mix(in srgb,var(--panel) 84%,transparent)}
.tip{background:linear-gradient(90deg,rgba(63,107,43,.18),rgba(63,107,43,.06)),color-mix(in srgb,var(--panel) 88%,transparent)}
body.compact .unit .ico,body.compact .unit .ico.boss{width:34px; height:34px}
body.compact .unit .ico svg,body.compact .unit .ico.boss svg{width:29px; height:29px}
body.compact .unit.mini .ico{width:34px; height:34px}
body.compact .unit.mini .ico svg{width:30px; height:30px}
.army.compact .mrow{grid-template-columns:auto auto minmax(0,1fr) auto}
.army .mrow .ico .rb{display:grid; width:14px; height:14px}
.army.compact .mr-role{display:none}
.mr-st{font-size:13px}
.village{display:flex; gap:6px; padding:56px 10px 8px; border:1px solid var(--line); background:#14110d}
.vb{flex:1 0 112px; display:flex; flex-direction:column; gap:1px; padding:4px 4px 6px; border:1px solid transparent; border-radius:3px; background:none; color:var(--bone); font:13px/1.25 var(--font-body); text-align:center}
.vb[aria-pressed="true"]{background:linear-gradient(180deg,transparent,rgba(0,0,0,.6)); border-color:var(--brass)}
.vb-svg{width:92px; height:83px}
.vb:not(.built) .vb-svg{opacity:.8}
.village.listed .vb{opacity:.92}
.siege-warn{border:1px solid #7a4a1e; background:linear-gradient(90deg,rgba(140,70,20,.22),rgba(40,20,10,.1) 70%,transparent); padding:9px 12px; border-radius:6px; font:13px/1.45 var(--font-body)}
.siege-warn b{color:#e0a060}
.siege-dmg{border-left:3px solid #8a3a22}
.tt-row.b-dmg{opacity:.78; border-left:3px solid #8a3a22}
.b-siege{color:#c8955a}
.siege-perks{font:14px/1.5 var(--font-body)}
.siege-intro .win-title,.siege-lost .win-title{color:#d89a5a}
.mem-list{display:flex; flex-direction:column; gap:6px; min-width:0}
.mem-row{display:grid; grid-template-columns:auto auto minmax(0,1fr) auto; gap:4px 8px; padding:6px 8px; min-width:0; border:1px solid var(--line); background:var(--well); color:var(--mute)}
.mem-row .rk{opacity:.7}
.mem-row b{color:var(--ward); font-weight:600}
.mem-t{min-width:0}
.mem-tr{opacity:.8}
.mem-hon b{color:var(--bone)}
.chip.mem-buff{border-color:var(--brass); color:var(--gold)}
.mem-b{display:flex; flex-direction:column; gap:4px}
.mem-hs{color:var(--bone)}
.mem-av{color:#d77ad0}
.nem-strip{display:flex; flex-wrap:wrap; gap:6px}
.nem-c{display:inline-flex; flex-direction:column; padding:4px 8px; border:1px solid #6b3b68; border-radius:6px; background:rgba(120,50,110,.12); max-width:100%}
.nem-c.arch{border-color:#d77ad0}
.nem-c small{color:var(--dim,#9a8f80); font-size:.8em}
.lo-slot{display:flex; flex-direction:column; gap:4px; min-width:0; padding:8px; border:1px solid var(--line-2); background:var(--well)}
.lo-slot .rn-row{flex-wrap:wrap}
.lo-slot .rn-in{min-width:0; width:100%}
.rival-line{border:1px solid #5c2a22; border-left:3px solid #b0402c; background:linear-gradient(90deg,rgba(92,42,34,.3),transparent); padding:8px 12px; border-radius:6px; font:13px/1.4 var(--font-body)}
.rival-line b{color:#e0806a}
.rival-card{display:flex; gap:12px}
.rival-card .ico{width:56px; height:56px}
.rival-name{color:#e0806a; font:600 15px/1.2 var(--font-body)}
.corpse.taken{opacity:.45}
.corpse.taken .rival-took{color:#c8705a}
.badge.rival-b{color:#e0806a}
.chron.borrowed summary{color:var(--dim,#8a8070)}
.as-bar{display:block; height:6px; background:rgba(0,0,0,.55); border:1px solid var(--line)}
.as-bar i{display:block; height:100%; background:var(--brass)}
.army-filter>.u-tag{flex:none}
.army-cols{display:grid; grid-template-columns:repeat(auto-fit,minmax(min(100%,380px),1fr)); gap:12px}
.army-cols>.army-col{min-width:0}
.army-cols>.reserve{border-top:0; border-left:1px dashed var(--line-2)}
.g-stars{display:flex; flex-wrap:wrap; gap:4px}
.g-star{font:500 11px/1 var(--font-data); padding:3px 6px; border:1px solid var(--line); color:var(--mute); background:rgba(0,0,0,.3)}
.g-star.on{color:var(--gold); border-color:var(--brass)}
.g-star.h3.on{color:#e8564a; border-color:#7a2a22}
.g-best{font:500 11px/1 var(--font-data); padding:3px 6px; color:var(--bone); border:1px solid var(--line-2)}
.gate .curse-line{padding:5px 8px; border-left:3px solid var(--blood); background:rgba(120,30,20,.22)}
.g-det{display:grid; grid-template-columns:auto minmax(0,1fr); gap:10px; padding:8px; border:1px solid var(--line); background:rgba(0,0,0,.35)}
.g-boss .ico{width:56px; height:56px}
.g-boss.unknown{display:grid; width:56px; height:56px; border:1px dashed var(--line-2); background:#0b0a09; color:var(--mute); font:600 26px/1 var(--font-head)}
.g-rows{display:flex; flex-direction:column; gap:3px; font-size:14px}
.g-rows>div{display:grid; grid-template-columns:88px minmax(0,1fr); gap:8px}
.g-rows b{color:var(--mute); font-weight:600}
.g-star i{font-style:normal}
.h-det{font-size:.88em}
.h-det summary{color:var(--mute)}
.h-det>div{display:flex; flex-wrap:wrap; gap:4px; padding:1px 0}
.gate-army{display:flex; flex-wrap:nowrap; gap:6px 14px; padding:6px 10px; border:1px solid var(--line); border-left:3px solid var(--brass); background:linear-gradient(90deg,rgba(0,0,0,.45),rgba(0,0,0,.15)); font:13px/1.3 var(--font-body)}
.gate-army>span{display:inline-flex; gap:6px; min-width:0}
.gate-army .ga-n b{font-weight:600; color:var(--bone)}
.gate-army .ga-bar{width:70px; height:5px}
.gate-army .ga-bar.low i{background:var(--blood)}
.gate-army .ga-down{color:var(--blood-text)}
.gate-army .ga-hurt{color:var(--ember)}
.gate-army .ga-ok{color:var(--mute)}
.gate-army .ga-raid{display:block; color:var(--gold)}
.gate-army .ga-wait{color:var(--blood-text); font-weight:600}
.gate-army .ga-go{margin-left:auto}
.goal-list{padding:0; display:grid; gap:8px}
.goal-list li{display:grid; grid-template-columns:minmax(0,1fr) auto; gap:10px; font-size:15px; padding:6px 0 6px 10px; border-left:2px solid var(--brass)}
.next-obj{display:grid; grid-template-columns:minmax(0,1fr) auto; gap:2px 10px; width:100%; padding:9px 10px; text-align:left; font:inherit; color:var(--bone); background:var(--well); border:1px solid var(--brass); border-left:3px solid var(--gold); border-radius:4px}
.next-obj b{grid-column:1/-1; font:700 11px/1.3 var(--font-data); text-transform:uppercase; color:var(--gold)}
.next-obj span{font-size:15px}
.cx-new{margin-left:6px; padding:0 4px; font:700 9.5px/1.4 var(--font-data); text-transform:uppercase; color:var(--gold); border:1px solid rgba(211,166,77,.5); border-radius:3px}
.ico svg.tmark{width:auto!important; height:7px!important}
.pg{width:.85em; height:.85em; opacity:.92}
.sg{display:inline-flex; width:1.05em; height:1.05em; color:var(--mute)}
.sg svg{width:100%; height:100%; opacity:.9}
.mcost{display:inline-flex; gap:1px}
.sg-hp{color:#b8483a}
.sg-atk,.sg-pierce,.sg-matk{color:#b9b0a0}
.sg-crit{color:#d9a24c}
.sg-siph{color:#a9c98a}
.sg-raise,.sg-heal{color:#8fbf72}
.sg-mana,.sg-regen{color:#6f9fe0}
.sg-ward,.sg-constitution,.sg-mpow{color:#d6ccb2}
.sg-strength{color:#c4825a}
.sg-intelligence{color:#b9a27a}
.sg-will{color:#e08a3c}
.sg-slot,.sg-dr{color:#9a8f81}
.sg-skill{color:#d3a64d}
.trait.bond{border-color:var(--gold); color:var(--gold)}
.trait.mood-v{border-color:var(--blood); color:var(--blood-text)}
.trait.mood-g{border-color:var(--line); color:var(--mute)}
.row-l{display:block; font:600 9.5px/1 var(--font-head); text-transform:uppercase; color:var(--mute); opacity:.8}
.felled{padding:8px 12px; border-left:3px solid var(--blood); background:rgba(0,0,0,.25)}
.felled-1{font-weight:700; color:var(--blood-text)}
.trait.mark{border-color:var(--brass); color:var(--bone)}
.trait.mark-pend{border-color:var(--ok); color:var(--ok)}
:root{--font-data:'Alegreya Sans',system-ui,sans-serif; --trim:#5d4b34; --trim-hi:#a8843f; --c-tl:url("data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='22' height='22'><path d='M1 21V1h20' fill='none' stroke='%237a6038' stroke-width='2'/><path d='M5 17V5h12' fill='none' stroke='%237a6038' stroke-opacity='.45'/><path d='M5 1.5 8.5 5 5 8.5 1.5 5z' fill='%23c9a14f'/></svg>"); --c-tr:url("data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='22' height='22'><g transform='matrix(-1 0 0 1 22 0)'><path d='M1 21V1h20' fill='none' stroke='%237a6038' stroke-width='2'/><path d='M5 17V5h12' fill='none' stroke='%237a6038' stroke-opacity='.45'/><path d='M5 1.5 8.5 5 5 8.5 1.5 5z' fill='%23c9a14f'/></g></svg>"); --c-bl:url("data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='22' height='22'><g transform='matrix(1 0 0 -1 0 22)'><path d='M1 21V1h20' fill='none' stroke='%237a6038' stroke-width='2'/><path d='M5 17V5h12' fill='none' stroke='%237a6038' stroke-opacity='.45'/><path d='M5 1.5 8.5 5 5 8.5 1.5 5z' fill='%23c9a14f'/></g></svg>"); --c-br:url("data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='22' height='22'><g transform='matrix(-1 0 0 -1 22 22)'><path d='M1 21V1h20' fill='none' stroke='%237a6038' stroke-width='2'/><path d='M5 17V5h12' fill='none' stroke='%237a6038' stroke-opacity='.45'/><path d='M5 1.5 8.5 5 5 8.5 1.5 5z' fill='%23c9a14f'/></g></svg>")}
body{font-family:var(--font-lore); font-size:17.5px}
.win{border:1px solid #3a3027; border-radius:0; background:var(--c-tl) top left/22px no-repeat,var(--c-tr) top right/22px no-repeat,var(--c-bl) bottom left/22px no-repeat,var(--c-br) bottom right/22px no-repeat, var(--grain),var(--grime),linear-gradient(180deg,rgba(226,216,194,.035),rgba(0,0,0,.2) 70%),color-mix(in srgb,var(--panel) 88%,transparent); padding:22px 20px 20px}
.win-h{font:600 15px/1.2 var(--font-head); font-variant:small-caps; text-transform:none; color:#c8a565; gap:10px}
.win-h{flex-wrap:wrap}
.win-title{font:600 26px/1.15 var(--font-head)}
.tip{border:1px solid var(--trim); border-radius:0; background:var(--grain),linear-gradient(180deg,#1b1611,#100d0a)}
.note,.goal-list li,.kn-exe{border-left:0}
.next-obj,.gate-army,.felled,.rival-line,.curse-line,.siege-dmg,.tt-row.b-dmg,.charge{border-left:1px solid var(--line)}
.tabs{gap:0 22px; padding:0 16px; border:1px solid #3a3027; background:var(--grain),linear-gradient(180deg,#18140f,#0d0b09)}
.tabs .tab kbd{display:none}
.tab{font:600 17px/1.1 var(--font-head); font-variant:small-caps; padding:12px 2px 10px}
.tab[aria-selected="true"]{color:#e4c98f}
.btn{border-radius:0; font:600 15px/1.1 var(--font-head); font-variant:small-caps; text-transform:none; color:#e6d8b8; background:linear-gradient(180deg,#30281f,#1b1612 55%,#120e0b); border:1px solid var(--trim)}
.btn.small{font-size:15px}
.btn.primary,.btn.ult.primary{color:#f0d79a; border-color:var(--trim-hi); background:linear-gradient(180deg,#3d2f18,#231a0e 55%,#170f08)}
.item{border:1px solid color-mix(in srgb,var(--tc) 42%,#0a0806); border-radius:0; background:linear-gradient(180deg,color-mix(in srgb,var(--tc) 13%,transparent),transparent 46px),var(--grain),#110e0c}
.i-name{font:600 17px/1.2 var(--font-head)}
.item.t5 .i-name{background:none; color:var(--t5)}
.i-stats{font-family:var(--font-data)}
.stat b{font-variant:small-caps}
.stat .val,.derived b,.life b{font-family:var(--font-head); font-weight:600; color:#ecdcb6}
.chip,.trait,.chip-btn,.rival-line{border-radius:0}
.bar,.fill{border-radius:0}
.ico>svg,.ico.boss>svg{width:84%; height:84%}
.ico{border:1px solid #050403; border-radius:0; background:radial-gradient(circle at 50% 36%,color-mix(in srgb,currentColor 16%,transparent),rgba(0,0,0,.88) 72%),var(--grain),#0a0807}
.rb{border-radius:0; background:#0d0b09; border:1px solid var(--trim-hi)}
.ico.r0,.ico.r1,.ico.r2,.ico.r3,.ico.r4,.ico.r5{background:radial-gradient(46% 12% at 50% 88%,rgba(0,0,0,.8),transparent 75%), radial-gradient(75% 34% at 50% 100%,color-mix(in srgb,currentColor 20%,transparent),transparent 75%), url("data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'><path d='M10 64V30a22 22 0 0 1 44 0v34' fill='none' stroke='%23e8dcc0' stroke-opacity='.07' stroke-width='3'/><path d='M14 64V31a18 18 0 0 1 36 0v33' fill='none' stroke='%23000' stroke-opacity='.35'/><path d='M18 13l3 4M44 13l-3 4M32 8v4' stroke='%23e8dcc0' stroke-opacity='.06'/></svg>") center/100% 100% no-repeat, radial-gradient(circle at 50% 34%,color-mix(in srgb,currentColor 14%,transparent),rgba(0,0,0,.9) 72%),var(--grain),#0a0807}
.ico.t0,.ico.t1,.ico.t2,.ico.t3,.ico.t4,.ico.t5{background:radial-gradient(circle at 50% 40%,color-mix(in srgb,currentColor 18%,transparent),rgba(0,0,0,.86) 74%), repeating-linear-gradient(45deg,rgba(255,240,210,.035) 0 1px,transparent 1px 4px), repeating-linear-gradient(-45deg,rgba(0,0,0,.35) 0 1px,transparent 1px 4px),var(--grain),#13100d}
.q-note.bad,.u-sub.bad{color:var(--blood-text)}
.stage{width:100%; border:1px solid var(--line); border-radius:3px; background-color:#0b0a09}
.stage canvas{display:block}
.strip{display:flex; flex-wrap:wrap; gap:4px}
.strip .unit.chip{flex-direction:row; flex-wrap:wrap; gap:2px 6px; width:auto; padding:3px 8px; background:rgba(10,8,7,.62); border-radius:3px}
.rub{display:none; font:600 10.5px/1 var(--font-head); text-transform:uppercase; color:var(--gold); opacity:.85}
.cgrp{display:flex; flex-direction:column; gap:10px}
.bat,.bat-main,.bat-cmd{display:flex; flex-direction:column; gap:12px; min-width:0}
body.fight .wrap{max-width:1400px}
.bat{display:grid; grid-template-columns:minmax(0,1fr) minmax(260px,300px); gap:16px}
.bat-cmd .actbar{gap:14px; padding:12px; border:1px solid var(--line-2); border-radius:3px; background:linear-gradient(180deg,rgba(28,22,17,.92),rgba(14,11,9,.95))}
.bat-cmd .rub{display:block; border-bottom:1px solid var(--line)}
.bat-cmd .cgrp{gap:6px}
.bat-cmd .btns{flex-direction:column; flex-wrap:nowrap; gap:5px}
.bat-cmd .btns .btn{width:100%; display:flex; justify-content:flex-start; text-align:left; padding:8px 10px}
.bat-cmd .btns .btn kbd{margin-left:auto}
.bat-cmd .cmd-l{display:none}
.corpses.staged{gap:6px}
.corpses.staged .corpse{padding:6px 10px; gap:8px}
.corpses.staged .corpse .ico{width:34px; height:34px}
.corpses.staged .corpse .ico svg{width:28px; height:28px}
.corpses.staged .corpse .u-name{font-size:16px}
.corpses.staged .corpse .u-sub{font-size:13px}
.loot-fly{display:flex; flex-wrap:wrap; gap:8px; padding:6px 10px; border:1px solid var(--line); border-radius:3px; background:rgba(10,8,7,.55)}
.loot-fly .gold-n{font-size:18.5px}
.loot-fly .ico{width:34px; height:34px}
.loot-fly .ico svg{width:28px; height:28px}
.lf-bag{margin-left:auto; color:var(--bone); display:inline-grid}
.lf-bag b{min-width:16px; padding:0 3px; border-radius:8px; background:#0a0806; border:1px solid var(--gold); color:var(--gold); font:700 10px/14px var(--font-data); text-align:center}
.loot-fly.done .lf-i{display:none}
.moment.big{padding:14px 26px; border:1px solid var(--gold); border-radius:2px; background:linear-gradient(180deg,rgba(40,30,18,.97),rgba(12,9,7,.97)); color:var(--gold); font:600 22px/1.2 var(--font-head)}
details.brief>summary{display:inline-flex; gap:5px}
details.brief>summary .more-l,details.brief>summary .more-h{margin-left:0}
details.brief[open]>.more-b{font:400 14px/1.45 var(--font-lore); color:var(--mute); max-width:62ch}
.facts{display:flex; flex-wrap:wrap; gap:6px}
.facts>span{font:600 12px/1.2 var(--font-body); padding:4px 9px; border:1px solid var(--line-2); background:var(--well); color:var(--bone)}
.facts>span.ok{color:var(--ok); border-color:color-mix(in srgb,var(--ok) 45%,transparent)}
.facts>span.bad{color:var(--blood-text); border-color:color-mix(in srgb,var(--blood-text) 45%,transparent)}
.gate .curse-line{display:flex; flex-wrap:wrap; gap:2px 6px; padding:3px 8px; font-size:12.5px}
.curse-tag{font:600 10.5px/1.2 var(--font-head); text-transform:uppercase; padding:2px 6px; border:1px solid var(--blood); background:rgba(120,30,20,.35)}
.curse-tag i{font-style:normal}
.heat-note b.bad i{font-style:normal}
.tip{padding:8px 12px}
.key-slots{display:grid; grid-template-columns:repeat(auto-fit,minmax(160px,1fr)); gap:8px}
.key-slot{border:1px solid var(--line); padding:6px 8px; background:rgba(5,4,3,.4)}
.key-slot.on{border-color:var(--gold)}
.key-slot ul{padding:0; font-size:12px}
.key-slot li.ok{color:var(--good,#8fbf7a)}
.gate.abbey-door{opacity:.85}
.script-pg{border:1px solid var(--line); padding:8px 10px; background:rgba(10,9,7,.5)}
.script-row{display:flex; flex-wrap:wrap; gap:8px; padding:4px 0; border-top:1px solid var(--line)}
.script-nm{font-weight:600; min-width:7em}
.script-row .btn{margin-left:auto}
.u-name.echo,.echo-nm{color:#e3c46a; font-style:italic}
.last-page .lp-choices{display:grid; grid-template-columns:repeat(auto-fit,minmax(240px,1fr)); gap:12px}
.lp-choice{border:1px solid var(--line); padding:12px; background:rgba(10,9,7,.55)}
.lp-choice h4{color:var(--gold)}
.lp-line{font-style:italic}
.lp-text{max-width:62ch}
.insc-list{display:flex; flex-direction:column; gap:6px}
.lp-banner{display:flex; gap:8px; flex-wrap:wrap}
.lp-banner .btn{margin-left:auto}
.i-hf{font-size:12px; color:#e0a060}
.i-mk{font:400 15px/1.3 var(--font-lore); color:var(--gold)}
.i-rb{font-size:12px; color:#9a8cff}
.rw-line .rw-tag{color:#c9a3ff}
.siege-plan{border-left:2px solid #7a4a1e; padding:2px 0 4px 10px}
.siege-waves{padding:0; font-size:12.5px}
.siege-works .tt-row h4 .ok{font-weight:400}
.army-bn{opacity:.88}
.seals{display:flex; gap:3px}
.seal{display:inline-grid; width:15px; height:15px; border-radius:50%; background:#5a1e18; color:#e8dcc0; font-size:9px; font-weight:700}
.cos-pv{display:inline-block; width:40px; height:40px; border-radius:4px; background:rgba(0,0,0,.25); text-align:center}
.cos-night i{background:rgba(10,20,48,.5)}
body.cv-leather .win{border-color:#6a4a2e}
body.cv-iron .win{border-color:#5a6068}
body.cv-vellum .win{border-color:#cbbd98}
body.cv-skin .win{border-color:#9a7a66}
.fx .dtg{width:11px; height:11px}
.fx.neg.wk{font-size:18px}
.fx.wkt,.fx.rst{font-size:11px; text-transform:uppercase}
.fx.wkt{color:var(--gold)}
.fx.rst{color:#8a8580}
.unit.mini .fx.wkt,.unit.mini .fx.rst{font-size:10px}
.thr-t{padding:1px 6px; font:700 10px/1.4 var(--font-data); text-transform:uppercase; color:#f4e6d0; background:#7a2418; border:1px solid #c9402c}
.ktg{width:10px; height:10px}
.ico .motes circle{opacity:.8}
.title-screen{display:grid; background:#070908}
.mvol{min-width:44px; text-align:center}
.cx-ln{display:inline-flex; justify-content:center; width:18px; height:18px; padding:0; border:1px dotted var(--line); border-radius:50%; background:none; color:var(--mute); font:600 11px/1 var(--font-body); text-transform:none; flex:none}
.lost{padding:10px 12px; border:1px solid var(--line); border-radius:8px; background:rgba(0,0,0,.18)}
.lost-q{display:grid; grid-template-columns:max-content 1fr; gap:4px 12px}
.lost-q dt{color:var(--gold); font-weight:600}
.lost-turns>li{padding:4px 0; border-top:1px solid var(--line)}
.lost-turns ul{font-size:.92em}
.lost-turns .bad{color:var(--bad,#e5776a)}
.lost-turns .ok{color:var(--ok,#9fd47a)}
.lost-list{padding:0}
.lost-list>li{display:flex; flex-wrap:wrap; gap:8px; justify-content:space-between; padding:6px 0; border-top:1px solid var(--line)}
.map-plan{display:flex; flex-wrap:wrap; gap:6px 16px; font-size:13px; color:var(--mute)}
.map-plan .pip{display:inline-block; width:9px; height:9px; margin-left:3px; border:1px solid var(--gold)}
.map-plan .pip.on{background:var(--gold)}
.vmap-wrap{border:1px solid var(--line); border-radius:8px; background:#17120d}
.vmap{display:block; width:100%; height:auto}
.vmap .v-road.faint{opacity:.3}
.vmap .v-steps{font:600 2.2px/1 var(--font-body)}
.vmap .v-fog{opacity:.55}
.vmap .v-node.rest,.vmap .v-name.rest{opacity:.55}
.vmap .v-name{font:600 2.3px/1 var(--font-body)}
.vmap .v-fog.scout ellipse{opacity:.7}
.vmap .v-q{font:700 2.4px/1 var(--font-body)}
.vmap .v-siege{opacity:.9}
.v-opts .btn.danger{border-color:rgba(184,58,42,.6); color:#f0b8a8}
.v-ally{padding:0; font-size:.92em}
.v-stand{display:flex; gap:10px; flex-wrap:wrap}
.v-stand .bar{flex:1; min-width:120px; height:6px; border-radius:3px; background:#2a221a}
.v-stand .bar i{display:block; height:100%; background:linear-gradient(90deg,#b3261e,#c9a565 50%,#7aa86a)}
.vmap .v-enc text{font:700 2.2px/1 var(--font-body)}
.v-opts{flex-wrap:wrap}
.v-enc-card{border-color:#d8a24a}
.v-card{padding:10px 12px; border:1px solid var(--line); border-radius:8px; background:rgba(0,0,0,.2)}
.ph-row{display:flex; gap:8px}
.ink-stain{color:#9a63b8; flex:none}
.ph-v{color:var(--gold,#c9a14a)}
.ph-form,.ph-fcard{border:1px solid rgba(154,99,184,.35); border-radius:6px; padding:6px 8px}
.ph-fcard.dim{opacity:.6}
.ws-card{border:1px solid rgba(190,170,140,.25); border-radius:6px; padding:8px 10px; background:rgba(120,100,70,.08)}
.gdn-bar{grid-column:1/-1; height:4px}
.gdn .btns{grid-column:1/-1}
.gdn-bar .fill{background:#7a9a5a}
.gdn-bar .fill.bad{background:#8a5a3a}
.wx-chip{font-size:.85em; opacity:.85; padding:0 .4em; border:1px solid rgba(255,255,255,.15); border-radius:3px}
.wx-rain,.wx-snow{color:#9ab8d0}
.wx-heat{color:#d0a060}
.wx-storm{color:#c0b0e0}
.wx-fog{color:#a0a8a0}
.wx-bloodrain{color:#c06060}
.wx-fest{color:#e0c070; margin-left:.3em}
.i-so{font-size:12px; color:var(--ok,#8fc79a)}
.so-gem{display:inline-block; width:9px; height:9px; border-radius:50%; background:radial-gradient(circle at 35% 35%,#d8f4ff,#4a9cc4 60%,#1d3f55)}
.so-gem.boss{background:radial-gradient(circle at 35% 35%,#ffe9c2,#d08a2c 60%,#5a3412)}
.lantern{display:inline-block; font-size:12px; padding:2px 8px; border-radius:10px; border:1px solid currentColor; opacity:.85}
.chip.scar{border-color:#7a3a30; color:#e0b0a0}
.chip.scar.deep{border-color:#a04030; color:#f0c0a8}
.chip.scar.rit{border-color:var(--brass); color:var(--gold)}
.crypt-map{display:flex; flex-wrap:wrap; gap:4px}
.crypt-map>span{color:var(--dim,#8a7a66)}
.tplan{display:block; width:100%; height:auto}
.village.tp-phone{display:none}
.cx-ask{display:grid; grid-template-columns:repeat(auto-fill,minmax(260px,1fr)); gap:4px 18px}
.dawn-plan{display:grid; grid-template-columns:repeat(auto-fill,minmax(160px,1fr)); gap:10px}
.dawn-plan label{display:flex; gap:8px}
.dawn-plan label>span{display:inline-block; font:600 17.5px/1 var(--font-head); color:var(--gold)}
.dawn-due>span{font:400 15px/1.45 var(--font-lore); color:var(--bone)}
"""
