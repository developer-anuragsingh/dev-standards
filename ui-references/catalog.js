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
      "title": "web.dev — Building accessible segmented & card controls",
      "url": "https://web.dev/articles/building/a-switch-component",
      "sourceDoc": "web.dev Components"
    }
  ],
  "components": [
    {
      "id": "accordion-minimal-faq",
      "name": "Minimal Bordered FAQ Accordion",
      "category": "Accordion",
      "version": "1.0.0",
      "referenceId": 1,
      "tags": [
        "minimal",
        "accessible",
        "faq",
        "light-theme",
        "keyboard-nav"
      ],
      "summary": "Clean single-column FAQ accordion using native <details> with smooth chevron rotation.",
      "a11y": "Native <details>/<summary> keyboard support (Enter/Space), visible focus ring, WCAG AA contrast.",
      "previewHtml": "<style>:host{display:block;font-family:system-ui,sans-serif}.acc{border:1px solid var(--border,#e2e8f0);border-radius:10px;overflow:hidden;background:var(--bg,#fff);color:var(--fg,#0f172a)}details+details{border-top:1px solid var(--border,#e2e8f0)}summary{padding:12px 16px;font-weight:600;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center}summary::-webkit-details-marker{display:none}summary::after{content:'+';font-size:1.1rem;transition:transform .2s}details[open] summary::after{content:'−'}.body{padding:0 16px 14px;font-size:.9rem;line-height:1.5;opacity:.85}</style><div class='acc'><details open><summary>How does auto-sync work?</summary><div class='body'>GitHub Actions runs a zero-token script on merge to keep docs and references updated.</div></details><details><summary>Is a local server required?</summary><div class='body'>No. Open index.html directly in any browser.</div></details></div>",
      "aiPrompt": "Build a Minimal Bordered FAQ Accordion component using semantic <details> and <summary> elements. Requirements: 1px solid border, 10px border-radius, +/- indicator on the right, full keyboard navigation (Enter/Space), visible focus-visible outline, and WCAG AA color contrast in both light and dark themes. Reference: W3C WAI-ARIA APG Accordion Pattern [1]."
    },
    {
      "id": "accordion-flush-accent",
      "name": "Flush Accent-Bar Accordion",
      "category": "Accordion",
      "version": "1.0.0",
      "referenceId": 3,
      "tags": [
        "flush",
        "accent-bar",
        "accessible",
        "dark-ready",
        "compact"
      ],
      "summary": "Borderless flush accordion with a left accent indicator on the active/open item.",
      "a11y": "Semantic disclosure elements with high-contrast left accent bar and 44px+ touch target.",
      "previewHtml": "<style>:host{display:block;font-family:system-ui,sans-serif}.list{display:grid;gap:6px;color:var(--fg,#0f172a)}details{border-left:3px solid transparent;padding-left:12px;transition:border-color .15s}details[open]{border-left-color:#3b82f6}summary{padding:10px 4px;font-weight:600;cursor:pointer;list-style:none}summary::-webkit-details-marker{display:none}.body{padding:0 4px 10px;font-size:.9rem;opacity:.85}</style><div class='list'><details open><summary>1. Select a Category</summary><div class='body'>Enable any component category to inspect all grouped variants side by side.</div></details><details><summary>2. Filter by Pattern Tag</summary><div class='body'>Click any tag pill to view matching components across all categories.</div></details></div>",
      "aiPrompt": "Build a Flush Accent-Bar Accordion using semantic <details>/<summary> with zero outer borders, a 3px left accent bar (#3b82f6) when open, minimum 44px touch target height on summary, and WCAG AA contrast. Reference: MDN Details Disclosure Element [3]."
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
      "summary": "Rich radio options styled as selectable cards with title, helper text, and checked badge.",
      "a11y": "Native <input type='radio'> inside <fieldset>/<legend>, arrow-key navigation, 4.5:1+ contrast.",
      "previewHtml": "<style>:host{display:block;font-family:system-ui,sans-serif}fieldset{border:0;padding:0;margin:0;display:grid;gap:8px;color:var(--fg,#0f172a)}legend{font-weight:600;margin-bottom:6px;font-size:.9rem}label{display:flex;gap:10px;align-items:flex-start;padding:10px 12px;border:1.5px solid var(--border,#cbd5e1);border-radius:10px;cursor:pointer;background:var(--bg,#fff)}label:has(input:checked){border-color:#2563eb;background:rgba(37,99,235,.08)}strong{display:block;font-size:.92rem}span{font-size:.82rem;opacity:.8}</style><fieldset><legend>Sync Mode</legend><label><input type='radio' name='sync' checked><div><strong>Zero-Token Action</strong><span>Deterministic GitHub Action sync</span></div></label><label><input type='radio' name='sync'><div><strong>Local Hook Only</strong><span>Validate commits &amp; docs locally</span></div></label></fieldset>",
      "aiPrompt": "Build a Selectable Card Radio Group using <fieldset>, <legend>, and native <input type='radio'> controls wrapped in <label>. Style checked cards with a 1.5px #2563eb border and subtle tint. Ensure full arrow-key navigation, focus-visible ring, and WCAG AA contrast. Reference: W3C WAI-ARIA APG Radio Group [2]."
    },
    {
      "id": "radio-segmented-pill",
      "name": "Segmented Pill Radio Group",
      "category": "Radio Button",
      "version": "1.0.0",
      "referenceId": 4,
      "tags": [
        "pill",
        "compact",
        "minimal",
        "accessible",
        "dark-ready"
      ],
      "summary": "Compact horizontal segmented pill control backed by native radio inputs.",
      "a11y": "Visually-hidden native radio inputs preserve screen-reader semantics and arrow-key support.",
      "previewHtml": "<style>:host{display:block;font-family:system-ui,sans-serif}.seg{display:inline-flex;padding:4px;border-radius:999px;background:var(--border,#e2e8f0);gap:4px}label{position:relative;cursor:pointer}input{position:absolute;opacity:0;pointer-events:none}span{display:block;padding:6px 14px;border-radius:999px;font-size:.85rem;font-weight:600;color:var(--fg,#0f172a)}input:checked+span{background:var(--bg,#fff);box-shadow:0 1px 3px rgba(0,0,0,.15)}input:focus-visible+span{outline:2px solid #2563eb;outline-offset:2px}</style><div class='seg' role='radiogroup' aria-label='Density'><label><input type='radio' name='dens' checked><span>Compact</span></label><label><input type='radio' name='dens'><span>Cozy</span></label><label><input type='radio' name='dens'><span>Spacious</span></label></div>",
      "aiPrompt": "Build a Segmented Pill Radio Group using native <input type='radio'> elements inside a role='radiogroup' container. Visually hide the radio input while keeping focus-visible outlines and arrow-key navigation intact. Reference: web.dev Switch & Segmented Controls [4]."
    },
    {
      "id": "radio-inline-minimal",
      "name": "Inline Minimal Radio List",
      "category": "Radio Button",
      "version": "1.0.0",
      "referenceId": 2,
      "tags": [
        "minimal",
        "form",
        "inline",
        "accessible",
        "light-theme"
      ],
      "summary": "Lightweight horizontal radio options for compact settings bars and filters.",
      "a11y": "Native radio inputs with explicit labels and generous spacing between tap targets.",
      "previewHtml": "<style>:host{display:block;font-family:system-ui,sans-serif}.row{display:flex;flex-wrap:wrap;gap:16px;color:var(--fg,#0f172a)}label{display:inline-flex;align-items:center;gap:6px;font-size:.9rem;cursor:pointer}</style><div class='row' role='radiogroup' aria-label='Visibility'><label><input type='radio' name='vis' checked> Public</label><label><input type='radio' name='vis'> Internal</label><label><input type='radio' name='vis'> Private</label></div>",
      "aiPrompt": "Build an Inline Minimal Radio List using native <input type='radio'> with flex-wrap and 16px gap, accessible role='radiogroup' with aria-label, and WCAG AA contrast. Reference: W3C WAI-ARIA APG Radio Group [2]."
    }
  ]
};
