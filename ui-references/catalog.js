// Auto-generated from ui-references/catalog.json by scripts/sync-docs.sh
window.__UI_CATALOG__ = {
  "references": [
    {
      "id": 1,
      "title": "WAI-ARIA Authoring Practices Guide — Accordion Pattern",
      "url": "https://www.w3.org/WAI/ARIA/apg/patterns/accordion/",
      "sourceDoc": "W3C WAI-ARIA APG"
    },
    {
      "id": 2,
      "title": "WAI-ARIA Authoring Practices Guide — Radio Group Pattern",
      "url": "https://www.w3.org/WAI/ARIA/apg/patterns/radio/",
      "sourceDoc": "W3C WAI-ARIA APG"
    },
    {
      "id": 3,
      "title": "MDN Web Docs — The Details Disclosure Element",
      "url": "https://developer.mozilla.org/en-US/docs/Web/HTML/Element/details",
      "sourceDoc": "MDN Web Docs"
    },
    {
      "id": 4,
      "title": "web.dev — Building accessible segmented & switch controls",
      "url": "https://web.dev/articles/building/a-switch-component",
      "sourceDoc": "web.dev Components"
    }
  ],
  "components": [
    {
      "id": "accordion-wai-aria-apg",
      "name": "WAI-ARIA APG Accordion (Exact Pattern)",
      "category": "Accordion",
      "version": "1.1.0",
      "referenceId": 1,
      "tags": [
        "accessible",
        "aria-expanded",
        "keyboard-nav",
        "light-theme",
        "chevron"
      ],
      "summary": "Exact W3C WAI-ARIA APG accordion with heading buttons, aria-expanded, rotating chevron, and full arrow-key navigation.",
      "a11y": "h3 > button[aria-expanded][aria-controls], role=region, ArrowUp/ArrowDown/Home/End keyboard navigation, #005fcc focus ring.",
      "previewHtml": "<style>.accordion{border:1px solid #ccc;border-radius:4px;font-family:Arial,sans-serif;background:#fff;color:#111}html[data-theme='dark'] .accordion{background:#1e293b;color:#f8fafc;border-color:#475569}.accordion h3{margin:0;font-size:1rem}.accordion-trigger{display:flex;justify-content:space-between;align-items:center;width:100%;padding:12px 16px;background:#f7f7f7;color:inherit;border:0;border-bottom:1px solid #ccc;text-align:left;font-size:1rem;font-weight:700;cursor:pointer}html[data-theme='dark'] .accordion-trigger{background:#0f172a;border-color:#475569}.accordion-trigger:hover,.accordion-trigger:focus{background:#eee}html[data-theme='dark'] .accordion-trigger:hover,html[data-theme='dark'] .accordion-trigger:focus{background:#334155}.accordion-trigger:focus-visible{outline:2px solid #005fcc;outline-offset:-2px}.accordion-icon{display:inline-block;transition:transform .2s ease-in-out;font-size:.85rem}.accordion-trigger[aria-expanded='true'] .accordion-icon{transform:rotate(180deg)}.accordion-panel{padding:16px;border-bottom:1px solid #ccc;font-size:.92rem;line-height:1.5}.accordion-panel[hidden]{display:none}.accordion-panel:last-child{border-bottom:0}</style><div class='accordion' id='apg-acc'><h3><button type='button' id='acc-b1' aria-expanded='true' aria-controls='acc-p1' class='accordion-trigger'><span>Personal Information</span><span class='accordion-icon' aria-hidden='true'>&#9660;</span></button></h3><div id='acc-p1' role='region' aria-labelledby='acc-b1' class='accordion-panel'>Name, email, and billing contact details.</div><h3><button type='button' id='acc-b2' aria-expanded='false' aria-controls='acc-p2' class='accordion-trigger'><span>Billing Address</span><span class='accordion-icon' aria-hidden='true'>&#9660;</span></button></h3><div id='acc-p2' role='region' aria-labelledby='acc-b2' class='accordion-panel' hidden>Street, city, and postal code details.</div></div><script>(function(){var btns=[].slice.call(document.querySelectorAll('#apg-acc .accordion-trigger'));btns.forEach(function(btn,idx){btn.addEventListener('click',function(){var open=btn.getAttribute('aria-expanded')==='true';btn.setAttribute('aria-expanded',String(!open));var p=document.getElementById(btn.getAttribute('aria-controls'));if(open)p.setAttribute('hidden','');else p.removeAttribute('hidden');});btn.addEventListener('keydown',function(e){if(e.key==='ArrowDown'){e.preventDefault();btns[(idx+1)%btns.length].focus();}else if(e.key==='ArrowUp'){e.preventDefault();btns[(idx-1+btns.length)%btns.length].focus();}else if(e.key==='Home'){e.preventDefault();btns[0].focus();}else if(e.key==='End'){e.preventDefault();btns[btns.length-1].focus();}});});})();</script>",
      "aiPrompt": "Build an exact W3C WAI-ARIA APG Accordion: wrap each trigger <button type='button' aria-expanded aria-controls> inside an <h3>, pair with <div role='region' aria-labelledby> panels, use #f7f7f7 trigger background, #ccc 1px borders, #005fcc focus-visible outline, 0.2s ease-in-out chevron rotation, and ArrowUp/ArrowDown/Home/End keyboard navigation. Reference [1]."
    },
    {
      "id": "accordion-mdn-details",
      "name": "MDN Native <details> Disclosure (Exact)",
      "category": "Accordion",
      "version": "1.1.0",
      "referenceId": 3,
      "tags": [
        "minimal",
        "accessible",
        "native-html",
        "light-theme",
        "compact"
      ],
      "summary": "Exact MDN live-example styling for native <details>/<summary> with #aaaaaa border and 4px radius.",
      "a11y": "Native HTML5 <details>/<summary> disclosure with built-in Enter/Space keyboard toggling.",
      "previewHtml": "<style>details{border:1px solid #aaaaaa;border-radius:4px;padding:.5em .5em 0;font-family:system-ui,sans-serif;font-size:.95rem}summary{font-weight:700;margin:-.5em -.5em 0;padding:.5em;cursor:pointer}details[open]{padding:.5em}details[open] summary{border-bottom:1px solid #aaaaaa;margin-bottom:.5em}</style><details open><summary>Details</summary>Something small enough to escape casual notice.</details>",
      "aiPrompt": "Build the exact MDN <details> disclosure box: 1px solid #aaaaaa border, 4px border-radius, padding 0.5em 0.5em 0, bold <summary> with negative margin -0.5em -0.5em 0 and padding 0.5em, and when details[open] add bottom border 1px solid #aaaaaa on summary. Reference [3]."
    },
    {
      "id": "radio-wai-aria-apg",
      "name": "WAI-ARIA APG Radio Group (Exact Pattern)",
      "category": "Radio Button",
      "version": "1.1.0",
      "referenceId": 2,
      "tags": [
        "accessible",
        "keyboard-nav",
        "roving-tabindex",
        "light-theme",
        "form"
      ],
      "summary": "Exact W3C APG role='radiogroup' with roving tabindex, Space/Arrow selection, and classic focus ring.",
      "a11y": "role=radiogroup, role=radio, aria-checked, roving tabindex (0/-1), ArrowUp/Down/Left/Right & Space support.",
      "previewHtml": "<style>[role='radiogroup']{padding:0;margin:0;list-style:none;font-family:Arial,sans-serif}h3{margin:0 0 8px;font-size:1rem}[role='radio']{display:flex;align-items:center;gap:8px;padding:6px 10px;border:2px solid transparent;border-radius:5px;cursor:pointer;width:fit-content}[role='radio']:focus{outline:0;border-color:#005a9c;background:#def}[role='radio']::before{content:'';width:14px;height:14px;border-radius:50%;border:2px solid #005a9c;box-sizing:border-box;display:inline-block}[role='radio'][aria-checked='true']::before{background:radial-gradient(#005a9c 0%,#005a9c 45%,transparent 52%)}</style><h3 id='rg-label'>Pizza Crust</h3><ul role='radiogroup' aria-labelledby='rg-label' id='apg-rg'><li role='radio' aria-checked='true' tabindex='0'>Regular Crust</li><li role='radio' aria-checked='false' tabindex='-1'>Deep Dish</li><li role='radio' aria-checked='false' tabindex='-1'>Thin Crust</li></ul><script>(function(){var items=[].slice.call(document.querySelectorAll('#apg-rg [role=radio]'));function select(idx){items.forEach(function(el,i){var on=i===idx;el.setAttribute('aria-checked',String(on));el.tabIndex=on?0:-1;if(on)el.focus();});}items.forEach(function(el,idx){el.addEventListener('click',function(){select(idx);});el.addEventListener('keydown',function(e){if(e.key==='ArrowDown'||e.key==='ArrowRight'){e.preventDefault();select((idx+1)%items.length);}else if(e.key==='ArrowUp'||e.key==='ArrowLeft'){e.preventDefault();select((idx-1+items.length)%items.length);}else if(e.key===' '){e.preventDefault();select(idx);}});});})();</script>",
      "aiPrompt": "Build an exact W3C WAI-ARIA APG Radio Group using role='radiogroup' and role='radio' items with aria-checked, roving tabindex (0 for checked, -1 for others), #005a9c focus border & #def highlight, and full ArrowUp/Down/Left/Right + Space selection. Reference [2]."
    },
    {
      "id": "radio-card-selection",
      "name": "Selectable Card Radio Group",
      "category": "Radio Button",
      "version": "1.0.0",
      "referenceId": 2,
      "tags": [
        "card-style",
        "accessible",
        "form",
        "light-theme",
        "pricing"
      ],
      "summary": "Rich radio options styled as selectable cards with title, helper text, and smooth border transition.",
      "a11y": "Native <input type='radio'> inside <fieldset>/<legend>, arrow-key navigation, 4.5:1+ contrast.",
      "previewHtml": "<style>fieldset{border:0;padding:0;margin:0;display:grid;gap:8px}legend{font-weight:700;margin-bottom:6px;font-size:.92rem}label{display:flex;gap:10px;align-items:flex-start;padding:10px 12px;border:1.5px solid #cbd5e1;border-radius:10px;cursor:pointer;transition:border-color .15s,background .15s}label:has(input:checked){border-color:#2563eb;background:rgba(37,99,235,.08)}strong{display:block;font-size:.92rem}span{display:block;font-size:.82rem;opacity:.8}</style><fieldset><legend>Sync Mode</legend><label><input type='radio' name='sync' checked><div><strong>Zero-Token Action</strong><span>Deterministic GitHub Action sync</span></div></label><label><input type='radio' name='sync'><div><strong>Local Hook Only</strong><span>Validate commits &amp; docs locally</span></div></label></fieldset>",
      "aiPrompt": "Build a Selectable Card Radio Group using <fieldset>, <legend>, and native <input type='radio'> controls wrapped in <label>. Style checked cards with 1.5px #2563eb border, subtle tint, and 0.15s transition. Reference [2]."
    },
    {
      "id": "radio-webdev-segmented",
      "name": "web.dev Animated Segmented Pill Radio",
      "category": "Radio Button",
      "version": "1.1.0",
      "referenceId": 4,
      "tags": [
        "pill",
        "animated",
        "minimal",
        "accessible",
        "dark-ready"
      ],
      "summary": "Smoothly animated horizontal segmented pill control inspired by web.dev CSS custom-property transitions.",
      "a11y": "Visually-hidden native radio inputs preserve screen-reader semantics, arrow keys, and focus-visible outline.",
      "previewHtml": "<style>.seg{display:inline-flex;padding:4px;border-radius:999px;background:#e2e8f0;gap:4px}html[data-theme='dark'] .seg{background:#334155}label{position:relative;cursor:pointer}input{position:absolute;opacity:0;pointer-events:none}span{display:block;padding:6px 14px;border-radius:999px;font-size:.85rem;font-weight:600;transition:background .2s cubic-bezier(.4,0,.2,1),box-shadow .2s}input:checked+span{background:#fff;color:#0f172a;box-shadow:0 1px 3px rgba(0,0,0,.18)}html[data-theme='dark'] input:checked+span{background:#0f172a;color:#f8fafc}input:focus-visible+span{outline:2px solid #2563eb;outline-offset:2px}</style><div class='seg' role='radiogroup' aria-label='Density'><label><input type='radio' name='dens' checked><span>Compact</span></label><label><input type='radio' name='dens'><span>Cozy</span></label><label><input type='radio' name='dens'><span>Spacious</span></label></div>",
      "aiPrompt": "Build a smoothly animated Segmented Pill Radio Group using native <input type='radio'> inside role='radiogroup', with 0.2s cubic-bezier background/shadow transition, focus-visible outline, and dark-theme support. Reference [4]."
    }
  ]
};
