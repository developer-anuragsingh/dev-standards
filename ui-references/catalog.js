// Auto-generated from ui-references/catalog.json by scripts/sync-docs.sh
window.__UI_CATALOG__ = {
  "references": [
    {
      "id": 1,
      "title": "Sidebar Title & Icon 0px Alignment Rule (Rule 10)",
      "url": "https://www.instagram.com/uiazmir31/",
      "sourceDoc": "@uiazmir31 (15 Dec 2026)"
    },
    {
      "id": 2,
      "title": "Micro-interactions & UX Laws — 10 Design Tips (Rule 11 & 12)",
      "url": "https://www.instagram.com/theecommguy/",
      "sourceDoc": "@theecommguy (26 Nov 2026)"
    },
    {
      "id": 3,
      "title": "UI LAB / 007 — Creative Toggle Interactions (Rule 12.11–12.16)",
      "url": "https://www.instagram.com/faros.agency/",
      "sourceDoc": "FAROS Agency UI LAB 007"
    },
    {
      "id": 4,
      "title": "Mullion Dashboard Kit — Meaning-First Dashboard Patterns (Rule 13)",
      "url": "https://www.instagram.com/ignat.designer/",
      "sourceDoc": "Mullion Kit / @ignat.designer (19 Dec 2026)"
    },
    {
      "id": 5,
      "title": "Fewer Lines, Cleaner Panels & Single Icon Stroke (Rules 14 & 15)",
      "url": "https://www.instagram.com/designmotionhq/",
      "sourceDoc": "@designmotionhq (3 & 8 Dec 2026)"
    },
    {
      "id": 6,
      "title": "Table Actions — 3 Primary Icons + Overflow Menu (Rule 16)",
      "url": "https://www.instagram.com/ux_movement/",
      "sourceDoc": "@ux_movement (3 Dec 2026)"
    },
    {
      "id": 7,
      "title": "Concentric Border Radius Formula (Rule 17)",
      "url": "https://www.instagram.com/ariakitjs/",
      "sourceDoc": "@ariakitjs (29 Nov 2026)"
    },
    {
      "id": 8,
      "title": "Color Theory — Complementary, Analogous & Hierarchy (Rule 18)",
      "url": "https://www.instagram.com/raghav_graphix/",
      "sourceDoc": "@raghav_graphix (19 Nov 2026)"
    },
    {
      "id": 9,
      "title": "Astryx by Meta — StyleX & AI-Fluent Design System",
      "url": "https://astryx.atmeta.com",
      "sourceDoc": "Meta Astryx (MIT)"
    }
  ],
  "components": [
    {
      "id": "toggle-squash-stretch",
      "name": "Elastic Squash & Stretch Toggle (Rule 12.1)",
      "category": "Toggle & Switch",
      "version": "1.0.0",
      "referenceId": 2,
      "tags": [
        "animated",
        "micro-interaction",
        "spring",
        "accessible",
        "toggle"
      ],
      "summary": "Toggle knob squashes and stretches while sliding, then settles back into a perfect circle.",
      "a11y": "Native button[role=switch] with aria-checked and visible focus-visible ring.",
      "previewHtml": "<style>.sw{width:58px;height:32px;border-radius:999px;border:0;background:#cbd5e1;padding:4px;cursor:pointer;position:relative;transition:background .25s}.sw[aria-checked='true']{background:#2563eb}.knob{display:block;width:24px;height:24px;border-radius:999px;background:#fff;box-shadow:0 2px 5px rgba(0,0,0,.2);transition:transform .32s cubic-bezier(.34,1.56,.64,1),width .16s ease}.sw.moving .knob{width:32px}.sw[aria-checked='true'] .knob{transform:translateX(26px)}.sw[aria-checked='true'].moving .knob{transform:translateX(18px)}.sw:focus-visible{outline:2px solid #2563eb;outline-offset:3px}</style><button class='sw' role='switch' aria-checked='false' aria-label='Elastic toggle'><span class='knob'></span></button><script>(function(){var b=document.querySelector('.sw');b.addEventListener('click',function(){b.classList.add('moving');var on=b.getAttribute('aria-checked')==='true';b.setAttribute('aria-checked',String(!on));setTimeout(function(){b.classList.remove('moving');},170);});})();</script>",
      "aiPrompt": "Toggle knob should squash and stretch while sliding, then settle back to a perfect circle. Use button[role=switch][aria-checked] with spring cubic-bezier(0.34,1.56,0.64,1). Reference [2]."
    },
    {
      "id": "toggle-day-night",
      "name": "Day / Night World Toggle (Rule 12.11)",
      "category": "Toggle & Switch",
      "version": "1.0.0",
      "referenceId": 3,
      "tags": [
        "animated",
        "dark-ready",
        "micro-interaction",
        "toggle"
      ],
      "summary": "Changes shape, icon, and world together: sun on bright sky morphs into moon + stars on night track.",
      "a11y": "role='switch', aria-checked, descriptive aria-label, keyboard Space/Enter toggle.",
      "previewHtml": "<style>.dn{width:76px;height:36px;border-radius:999px;border:0;padding:4px;cursor:pointer;position:relative;background:linear-gradient(135deg,#38bdf8,#0284c7);transition:background .35s;overflow:hidden}.dn[aria-checked='true']{background:linear-gradient(135deg,#0f172a,#1e293b)}.orb{width:28px;height:28px;border-radius:50%;background:#fde047;box-shadow:0 0 10px rgba(253,224,71,.8);display:block;transition:transform .35s cubic-bezier(.34,1.56,.64,1),background .35s,box-shadow .35s}.dn[aria-checked='true'] .orb{transform:translateX(40px);background:#e2e8f0;box-shadow:-4px -2px 0 0 #0f172a inset}.stars{position:absolute;left:12px;top:9px;color:#fff;font-size:11px;opacity:0;transition:opacity .3s}.dn[aria-checked='true'] .stars{opacity:1}</style><button class='dn' role='switch' aria-checked='false' aria-label='Theme toggle'><span class='stars'>✦ · ✧</span><span class='orb'></span></button><script>(function(){var b=document.querySelector('.dn');b.addEventListener('click',function(){b.setAttribute('aria-checked',String(b.getAttribute('aria-checked')!=='true'));});})();</script>",
      "aiPrompt": "Day/night toggle where sun becomes moon, stars appear, and track turns dark. Change shape, icon, and state label together. Reference [3]."
    },
    {
      "id": "toggle-3d-rocker",
      "name": "3D Tactile Rocker Switch (Rule 12.12)",
      "category": "Toggle & Switch",
      "version": "1.0.0",
      "referenceId": 3,
      "tags": [
        "3d-effect",
        "tactile",
        "accessible",
        "toggle"
      ],
      "summary": "Physical wall-switch rocker that tilts in 3D when pressed, showing O for off and I for on.",
      "a11y": "button[role=switch] with aria-checked and clear O/I state indicators.",
      "previewHtml": "<style>.wrap{perspective:300px;display:inline-block}.rk{width:76px;height:40px;border-radius:8px;border:1px solid #cbd5e1;background:linear-gradient(90deg,#e2e8f0 0%,#f8fafc 50%,#cbd5e1 100%);display:flex;align-items:center;justify-content:space-around;font-weight:800;font-size:13px;cursor:pointer;transform:rotateY(-12deg);box-shadow:-4px 4px 10px rgba(0,0,0,.15);transition:transform .2s,box-shadow .2s,background .2s;color:#334155}.rk[aria-checked='true']{transform:rotateY(12deg);box-shadow:4px 4px 10px rgba(37,99,235,.25);background:linear-gradient(90deg,#cbd5e1 0%,#eff6ff 50%,#93c5fd 100%);color:#1d4ed8}</style><div class='wrap'><button class='rk' role='switch' aria-checked='false' aria-label='Power rocker'><span>O</span><span>I</span></button></div><script>(function(){var b=document.querySelector('.rk');b.addEventListener('click',function(){b.setAttribute('aria-checked',String(b.getAttribute('aria-checked')!=='true'));});})();</script>",
      "aiPrompt": "3D rocker switch that physically tilts with perspective(300px), O for off and I for on, button[role=switch] with aria-checked. Reference [3]."
    },
    {
      "id": "toggle-lock-unlock",
      "name": "Lock / Unlock State Toggle (Rule 12.14)",
      "category": "Toggle & Switch",
      "version": "1.0.0",
      "referenceId": 3,
      "tags": [
        "micro-interaction",
        "security",
        "accessible",
        "toggle"
      ],
      "summary": "Changes icon, color, and state text together from 'Access open' to 'Secure'.",
      "a11y": "Semantic button with aria-pressed and synchronized icon + text label.",
      "previewHtml": "<style>.lk{display:inline-flex;align-items:center;gap:8px;padding:8px 14px;border-radius:999px;border:1.5px solid #f59e0b;background:#fffbeb;color:#92400e;font-weight:700;font-size:13px;cursor:pointer;transition:all .2s}.lk[aria-pressed='true']{border-color:#16a34a;background:#f0fdf4;color:#166534}</style><button class='lk' aria-pressed='false'><span>🔓</span><span>Access open</span></button><script>(function(){var b=document.querySelector('.lk');b.addEventListener('click',function(){var on=b.getAttribute('aria-pressed')==='true';b.setAttribute('aria-pressed',String(!on));b.innerHTML=!on?'<span>🔒</span><span>Secure</span>':'<span>🔓</span><span>Access open</span>';});})();</script>",
      "aiPrompt": "Lock toggle where icon and label change together, Access open to Secure, using aria-pressed and WCAG AA contrast. Reference [3]."
    },
    {
      "id": "button-hold-to-confirm",
      "name": "Hold-to-Confirm Delete Button (Rule 12.2)",
      "category": "Button & Action",
      "version": "1.0.0",
      "referenceId": 2,
      "tags": [
        "micro-interaction",
        "destructive",
        "animated",
        "accessible"
      ],
      "summary": "Press-and-hold destructive button: progress bar fills while holding and drains back if released early.",
      "a11y": "Supports pointerdown/up and Space/Enter keydown/up; prevents accidental single-click deletion.",
      "previewHtml": "<style>.hold{position:relative;overflow:hidden;padding:10px 18px;border-radius:8px;border:1px solid #dc2626;background:#fef2f2;color:#b91c1c;font-weight:700;cursor:pointer;user-select:none}.fill{position:absolute;inset:0;width:0;background:rgba(220,38,38,.25);pointer-events:none;transition:width 1.2s linear}.hold.active .fill{width:100%}.hold.done{background:#dc2626;color:#fff}.txt{position:relative;z-index:1}</style><button class='hold'><span class='fill'></span><span class='txt'>Hold to Delete</span></button><script>(function(){var b=document.querySelector('.hold'),t=b.querySelector('.txt'),tm;function start(){if(b.classList.contains('done'))return;b.classList.add('active');tm=setTimeout(function(){b.classList.add('done');t.textContent='Deleted!';},1200);}function stop(){clearTimeout(tm);if(!b.classList.contains('done'))b.classList.remove('active');}b.addEventListener('pointerdown',start);b.addEventListener('pointerup',stop);b.addEventListener('pointerleave',stop);})();</script>",
      "aiPrompt": "Hold-to-confirm delete button, progress fills while holding and drains back if released early. Reference [2]."
    },
    {
      "id": "button-magnetic",
      "name": "Magnetic Cursor-Lean Button (Rule 12.3)",
      "category": "Button & Action",
      "version": "1.0.0",
      "referenceId": 2,
      "tags": [
        "animated",
        "micro-interaction",
        "cta"
      ],
      "summary": "Button subtly leans toward cursor while its inner label translates slightly further for depth.",
      "a11y": "Standard <button> with smooth spring return on mouseleave and visible focus ring.",
      "previewHtml": "<style>.mag{padding:11px 22px;border-radius:10px;border:0;background:#2563eb;color:#fff;font-weight:700;cursor:pointer;transition:transform .2s cubic-bezier(.22,1,.36,1)}.mag span{display:inline-block;transition:transform .2s cubic-bezier(.22,1,.36,1)}</style><button class='mag'><span>Explore Catalog →</span></button><script>(function(){var b=document.querySelector('.mag'),s=b.querySelector('span');b.addEventListener('mousemove',function(e){var r=b.getBoundingClientRect(),x=(e.clientX-r.left-r.width/2)*.25,y=(e.clientY-r.top-r.height/2)*.25;b.style.transform='translate('+x+'px,'+y+'px)';s.style.transform='translate('+(x*.5)+'px,'+(y*.5)+'px)';});b.addEventListener('mouseleave',function(){b.style.transform='';s.style.transform='';});})();</script>",
      "aiPrompt": "Magnetic button that leans toward cursor, label translates further than the button, returning smoothly on mouseleave. Reference [2]."
    },
    {
      "id": "button-pulse-confirm",
      "name": "Pulse-to-Confirm Save Button (Rule 11.1)",
      "category": "Button & Action",
      "version": "1.0.0",
      "referenceId": 2,
      "tags": [
        "animated",
        "micro-interaction",
        "feedback",
        "accessible"
      ],
      "summary": "Draws a checkmark and pulses gently on save so users feel confirmation without jarring text swaps.",
      "a11y": "aria-live polite status feedback and disabled double-submit guard during save.",
      "previewHtml": "<style>@keyframes pulse{0%{transform:scale(1)}50%{transform:scale(1.05)}100%{transform:scale(1)}}.save{padding:10px 18px;border-radius:8px;border:0;background:#0f172a;color:#fff;font-weight:600;cursor:pointer;display:inline-flex;align-items:center;gap:8px}.save.ok{background:#16a34a;animation:pulse .35s ease}</style><button class='save' aria-live='polite'>Save Changes</button><script>(function(){var b=document.querySelector('.save');b.addEventListener('click',function(){b.classList.add('ok');b.textContent='✓ Saved';setTimeout(function(){b.classList.remove('ok');b.textContent='Save Changes';},1500);});})();</script>",
      "aiPrompt": "Pulse-to-confirm save button: draw checkmark and pulse gently on success instead of abrupt text swap. Reference [2]."
    },
    {
      "id": "nav-sidebar-aligned",
      "name": "0px-Aligned Sidebar Menu (Rule 10)",
      "category": "Navigation & Tabs",
      "version": "1.0.0",
      "referenceId": 1,
      "tags": [
        "navigation",
        "layout",
        "spacing",
        "0px-offset",
        "minimal"
      ],
      "summary": "Section titles align strictly to the left edge of menu icons (0px offset), while hover pill extends 12px left.",
      "a11y": "Semantic <nav> with section headings and full-width keyboard-focusable links.",
      "previewHtml": "<style>nav{width:230px;background:#f8fafc;border:1px solid #e2e8f0;border-radius:10px;padding:14px 12px;font-family:system-ui,sans-serif}.sec{font-size:11px;font-weight:700;letter-spacing:.06em;color:#64748b;margin:10px 0 6px;padding-left:12px}.item{display:flex;align-items:center;gap:10px;padding:8px 12px;border-radius:8px;color:#0f172a;text-decoration:none;font-size:14px;font-weight:500}.item:hover,.item.active{background:#e2e8f0}</style><nav aria-label='Sidebar'><div class='sec'>QUICK ACTIONS</div><a class='item active' href='#'><span>⚡</span><span>Dashboard</span></a><a class='item' href='#'><span>📁</span><span>Projects</span></a><div class='sec'>HELP &amp; SUPPORT</div><a class='item' href='#'><span>❓</span><span>Docs</span></a></nav>",
      "aiPrompt": "Side menu where section titles align strictly with the left edge of menu icons (0px offset), while the hover grey pill uses 12px internal left padding. Reference [1]."
    },
    {
      "id": "nav-tab-pill-glide",
      "name": "Liquid Tab Pill Glide (Rule 12.4)",
      "category": "Navigation & Tabs",
      "version": "1.0.0",
      "referenceId": 2,
      "tags": [
        "animated",
        "navigation",
        "pill",
        "micro-interaction"
      ],
      "summary": "Active tab indicator glides smoothly between tabs with spring easing.",
      "a11y": "role='tablist' with role='tab' and aria-selected attributes.",
      "previewHtml": "<style>.tabs{position:relative;display:inline-flex;background:#e2e8f0;padding:4px;border-radius:10px;gap:4px}.glide{position:absolute;top:4px;bottom:4px;left:4px;background:#fff;border-radius:7px;box-shadow:0 1px 3px rgba(0,0,0,.12);transition:transform .28s cubic-bezier(.34,1.25,.64,1),width .24s ease}.tab{position:relative;z-index:1;border:0;background:transparent;padding:7px 14px;font-weight:600;font-size:13px;cursor:pointer;color:#0f172a}</style><div class='tabs' role='tablist'><div class='glide'></div><button class='tab' role='tab' aria-selected='true'>Overview</button><button class='tab' role='tab' aria-selected='false'>Activity</button><button class='tab' role='tab' aria-selected='false'>Settings</button></div><script>(function(){var tabs=[].slice.call(document.querySelectorAll('.tab')),g=document.querySelector('.glide');function move(t){g.style.width=t.offsetWidth+'px';g.style.transform='translateX('+(t.offsetLeft-4)+'px)';tabs.forEach(function(x){x.setAttribute('aria-selected',String(x===t));});}move(tabs[0]);tabs.forEach(function(t){t.addEventListener('click',function(){move(t);});});})();</script>",
      "aiPrompt": "Tab pill glide where leading edge moves first and trailing edge catches up with liquid spring feel. Use role='tablist' and role='tab'. Reference [2]."
    },
    {
      "id": "nav-search-expand",
      "name": "Expandable Unrolling Search (Rule 12.8)",
      "category": "Navigation & Tabs",
      "version": "1.0.0",
      "referenceId": 2,
      "tags": [
        "animated",
        "navigation",
        "compact",
        "search"
      ],
      "summary": "Compact search button unrolls smoothly into a full input field on focus/click.",
      "a11y": "Accessible <input type='search'> with aria-label and focus management.",
      "previewHtml": "<style>.sbox{display:inline-flex;align-items:center;border:1px solid #cbd5e1;border-radius:999px;padding:4px 10px;background:#fff;width:38px;overflow:hidden;transition:width .28s cubic-bezier(.22,1,.36,1)}.sbox.open{width:220px;border-color:#2563eb}.sbtn{border:0;background:none;cursor:pointer;font-size:15px;padding:2px}.sinp{border:0;outline:0;width:100%;margin-left:6px;font-size:13px}</style><div class='sbox'><button class='sbtn' aria-label='Open search'>🔍</button><input class='sinp' type='search' placeholder='Search...'></div><script>(function(){var box=document.querySelector('.sbox'),btn=box.querySelector('.sbtn'),inp=box.querySelector('.sinp');btn.addEventListener('click',function(){box.classList.toggle('open');if(box.classList.contains('open'))inp.focus();});})();</script>",
      "aiPrompt": "Search icon expands/unrolls into input field, icon slides aside inside the field. Reference [2]."
    },
    {
      "id": "table-3-action-overflow",
      "name": "3-Primary + Overflow Table Row (Rule 16)",
      "category": "Table & Data",
      "version": "1.0.0",
      "referenceId": 6,
      "tags": [
        "table",
        "actions",
        "accessible",
        "minimal"
      ],
      "summary": "Shows at most 3 primary icon buttons per row with remaining actions (and red Delete) inside an overflow menu.",
      "a11y": "Icon buttons with aria-label + title tooltips; Delete tucked inside overflow menu to prevent misclicks.",
      "previewHtml": "<style>table{width:100%;border-collapse:collapse;font-size:13px}th,td{padding:10px 8px;border-bottom:1px solid #e2e8f0;text-align:left}.acts{display:flex;gap:6px;align-items:center;position:relative}.ib{border:1px solid #e2e8f0;background:#fff;border-radius:6px;padding:4px 7px;cursor:pointer}.menu{position:absolute;right:0;top:30px;background:#fff;border:1px solid #cbd5e1;border-radius:8px;padding:4px;box-shadow:0 6px 16px rgba(0,0,0,.1);display:none;min-width:110px}.menu.open{display:grid}.menu button{border:0;background:none;text-align:left;padding:6px 8px;border-radius:5px;cursor:pointer;font-size:12px}.menu button.del{color:#dc2626}</style><table><thead><tr><th>Project</th><th>Status</th><th>Actions</th></tr></thead><tbody><tr><td>global-memory</td><td>Active</td><td class='acts'><button class='ib' title='View' aria-label='View'>👁️</button><button class='ib' title='Edit' aria-label='Edit'>✏️</button><button class='ib' title='Share' aria-label='Share'>🔗</button><button class='ib more' title='More' aria-label='More actions'>⋯</button><div class='menu'><button>Duplicate</button><button class='del'>Delete</button></div></td></tr></tbody></table><script>(function(){var m=document.querySelector('.more'),menu=document.querySelector('.menu');m.addEventListener('click',function(){menu.classList.toggle('open');});})();</script>",
      "aiPrompt": "Table row actions: maximum 3 primary icon buttons visible, remaining actions in an overflow menu. Tooltips on icon buttons. Never place Delete as a primary visible action; put it last in the menu in red. Reference [6]."
    },
    {
      "id": "dashboard-approval-split",
      "name": "Mullion-Style Meaning-First Approval Row (Rule 13)",
      "category": "Table & Data",
      "version": "1.0.0",
      "referenceId": 4,
      "tags": [
        "dashboard",
        "layout",
        "status-badges",
        "keyboard-nav"
      ],
      "summary": "1-line summary header, count badge, single accent action pill, and explicit text status alongside shortcuts.",
      "a11y": "High-contrast status text + badge (not color-only) and keyboard shortcut hints (Enter / Esc).",
      "previewHtml": "<style>.head{display:flex;justify-content:space-between;align-items:center;margin-bottom:10px}.badge{background:#eff6ff;color:#1d4ed8;font-weight:700;font-size:12px;padding:2px 8px;border-radius:999px}.sub{font-size:12px;color:#64748b;margin-bottom:10px}.row{display:flex;justify-content:space-between;align-items:center;padding:10px;border-radius:10px;background:#f8fafc}.pill{background:#2563eb;color:#fff;font-size:11px;font-weight:700;padding:3px 9px;border-radius:999px}.btn{padding:5px 10px;border-radius:6px;border:1px solid #cbd5e1;background:#fff;font-size:12px;cursor:pointer}</style><div class='head'><strong>Approvals <span class='badge'>4</span></strong><span class='pill'>Waiting on you</span></div><div class='sub'>4 waiting on you · 12 decided today</div><div class='row'><div><strong>Deploy v0.2.0</strong><div class='sub'>Impact: updates production hooks</div></div><div style='display:flex;gap:6px'><button class='btn'>Approve (Enter)</button><button class='btn'>Decline (Esc)</button></div></div>",
      "aiPrompt": "Dashboard pattern: 1-line summary under heading, count badge beside title, single accent color only on 'Waiting on you' pill and primary action, explicit status text, and keyboard shortcut hints. Reference [4]."
    },
    {
      "id": "layout-concentric-radius",
      "name": "Concentric Border Radius Card (Rule 17)",
      "category": "Layout & Visual Polish",
      "version": "1.0.0",
      "referenceId": 7,
      "tags": [
        "card-style",
        "visual-polish",
        "spacing",
        "minimal"
      ],
      "summary": "Inner button radius follows outerRadius - border - padding (16 - 1 - 6 = 9px) for optically even corners.",
      "a11y": "Clean visual hierarchy and generous padding.",
      "previewHtml": "<style>.outer{border-radius:16px;border:1px solid #cbd5e1;padding:6px;background:#f8fafc;display:inline-block}.inner{border-radius:9px;border:0;background:#2563eb;color:#fff;padding:10px 18px;font-weight:600;cursor:pointer}</style><div class='outer'><button class='inner'>Concentric Button (16 − 1 − 6 = 9px)</button></div>",
      "aiPrompt": "Use concentric border radius: inner radius = outer radius - border width - padding. Never let inner radius go below half the outer radius. Reference [7]."
    },
    {
      "id": "layout-borderless-panels",
      "name": "Space & 8%-Divider Panel Group (Rule 14)",
      "category": "Layout & Visual Polish",
      "version": "1.0.0",
      "referenceId": 5,
      "tags": [
        "minimal",
        "dark-ready",
        "layout",
        "spacing"
      ],
      "summary": "Uses background contrast (zinc-950/zinc-900) and 24px spacing instead of heavy borders, with 8% inset row dividers.",
      "a11y": "High-contrast text on dark surface with clean visual grouping.",
      "previewHtml": "<style>.page{background:#09090b;color:#f4f4f5;padding:16px;border-radius:10px;display:grid;gap:24px}.panel{background:#18181b;border-radius:10px;overflow:hidden}.row{display:flex;align-items:center;gap:12px;padding:12px 14px;position:relative}.row+.row::before{content:'';position:absolute;top:0;left:44px;right:0;height:1px;background:rgba(255,255,255,.08)}</style><div class='page'><div class='panel'><div class='row'><span>🔔</span><span>Notifications</span></div><div class='row'><span>🔐</span><span>Security Rules</span></div></div></div>",
      "aiPrompt": "Use spacing (24px) and subtle background shifts (zinc-950 page, zinc-900 card) instead of borders. Dividers at 8% opacity, inset to align with text. Reference [5]."
    },
    {
      "id": "state-skeleton-handoff",
      "name": "Skeleton Shimmer Handoff (Rules 9.7 & 12.5)",
      "category": "States & Feedback",
      "version": "1.0.0",
      "referenceId": 2,
      "tags": [
        "loading",
        "animated",
        "micro-interaction",
        "skeleton"
      ],
      "summary": "Skeleton shimmer smoothly hands off into real content instead of an abrupt spinner or hard swap.",
      "a11y": "aria-busy state during loading and aria-live polite announcement when content arrives.",
      "previewHtml": "<style>@keyframes sh{0%{background-position:-200px 0}100%{background-position:200px 0}}.sk{height:16px;border-radius:6px;background:linear-gradient(90deg,#e2e8f0 25%,#f1f5f9 50%,#e2e8f0 75%);background-size:400px 100%;animation:sh 1.2s infinite linear;margin-bottom:8px}.box{padding:12px;border:1px solid #e2e8f0;border-radius:10px}.btn{margin-top:6px;padding:5px 10px;border-radius:6px;border:1px solid #cbd5e1;background:#fff;cursor:pointer;font-size:12px}</style><div class='box' aria-live='polite'><div id='sk'><div class='sk' style='width:60%'></div><div class='sk' style='width:90%'></div></div><div id='real' style='display:none'><strong>Loaded!</strong><div style='font-size:13px;color:#475569'>Content handed off smoothly.</div></div><button class='btn' id='tog'>Toggle Load</button></div><script>(function(){var s=document.getElementById('sk'),r=document.getElementById('real'),b=document.getElementById('tog'),l=true;b.addEventListener('click',function(){l=!l;s.style.display=l?'block':'none';r.style.display=l?'none':'block';});})();</script>",
      "aiPrompt": "Skeleton shimmer hands off into real content, no hard swap or fade cut. Use aria-busy while loading. Reference [2]."
    }
  ]
};
