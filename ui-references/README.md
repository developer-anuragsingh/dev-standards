# Master UI/UX Reference List

Interactive viewer: open [`ui-references/index.html`](./index.html) directly in any browser (no server required).

## Button & Action

| Variant | Version | Tags | Ref | Summary |
| --- | --- | --- | --- | --- |
| Hold-to-Confirm Delete Button (Rule 12.2) | `v1.0.0` | `#micro-interaction` `#destructive` `#animated` `#accessible` | [[2]](#ref-2) | Press-and-hold destructive button: progress bar fills while holding and drains back if released early. |
| Magnetic Cursor-Lean Button (Rule 12.3) | `v1.0.0` | `#animated` `#micro-interaction` `#cta` | [[2]](#ref-2) | Button subtly leans toward cursor while its inner label translates slightly further for depth. |
| Pulse-to-Confirm Save Button (Rule 11.1) | `v1.0.0` | `#animated` `#micro-interaction` `#feedback` `#accessible` | [[2]](#ref-2) | Draws a checkmark and pulses gently on save so users feel confirmation without jarring text swaps. |

## Layout & Visual Polish

| Variant | Version | Tags | Ref | Summary |
| --- | --- | --- | --- | --- |
| Concentric Border Radius Card (Rule 17) | `v1.0.0` | `#card-style` `#visual-polish` `#spacing` `#minimal` | [[7]](#ref-7) | Inner button radius follows outerRadius - border - padding (16 - 1 - 6 = 9px) for optically even corners. |
| Space & 8%-Divider Panel Group (Rule 14) | `v1.0.0` | `#minimal` `#dark-ready` `#layout` `#spacing` | [[5]](#ref-5) | Uses background contrast (zinc-950/zinc-900) and 24px spacing instead of heavy borders, with 8% inset row dividers. |

## Navigation & Tabs

| Variant | Version | Tags | Ref | Summary |
| --- | --- | --- | --- | --- |
| 0px-Aligned Sidebar Menu (Rule 10) | `v1.0.0` | `#navigation` `#layout` `#spacing` `#0px-offset` `#minimal` | [[1]](#ref-1) | Section titles align strictly to the left edge of menu icons (0px offset), while hover pill extends 12px left. |
| Expandable Unrolling Search (Rule 12.8) | `v1.0.0` | `#animated` `#navigation` `#compact` `#search` | [[2]](#ref-2) | Compact search button unrolls smoothly into a full input field on focus/click. |
| Liquid Tab Pill Glide (Rule 12.4) | `v1.0.0` | `#animated` `#navigation` `#pill` `#micro-interaction` | [[2]](#ref-2) | Active tab indicator glides smoothly between tabs with spring easing. |

## States & Feedback

| Variant | Version | Tags | Ref | Summary |
| --- | --- | --- | --- | --- |
| Skeleton Shimmer Handoff (Rules 9.7 & 12.5) | `v1.0.0` | `#loading` `#animated` `#micro-interaction` `#skeleton` | [[2]](#ref-2) | Skeleton shimmer smoothly hands off into real content instead of an abrupt spinner or hard swap. |

## Table & Data

| Variant | Version | Tags | Ref | Summary |
| --- | --- | --- | --- | --- |
| 3-Primary + Overflow Table Row (Rule 16) | `v1.0.0` | `#table` `#actions` `#accessible` `#minimal` | [[6]](#ref-6) | Shows at most 3 primary icon buttons per row with remaining actions (and red Delete) inside an overflow menu. |
| Mullion-Style Meaning-First Approval Row (Rule 13) | `v1.0.0` | `#dashboard` `#layout` `#status-badges` `#keyboard-nav` | [[4]](#ref-4) | 1-line summary header, count badge, single accent action pill, and explicit text status alongside shortcuts. |

## Toggle & Switch

| Variant | Version | Tags | Ref | Summary |
| --- | --- | --- | --- | --- |
| 3D Tactile Rocker Switch (Rule 12.12) | `v1.0.0` | `#3d-effect` `#tactile` `#accessible` `#toggle` | [[3]](#ref-3) | Physical wall-switch rocker that tilts in 3D when pressed, showing O for off and I for on. |
| Day / Night World Toggle (Rule 12.11) | `v1.0.0` | `#animated` `#dark-ready` `#micro-interaction` `#toggle` | [[3]](#ref-3) | Changes shape, icon, and world together: sun on bright sky morphs into moon + stars on night track. |
| Elastic Squash & Stretch Toggle (Rule 12.1) | `v1.0.0` | `#animated` `#micro-interaction` `#spring` `#accessible` `#toggle` | [[2]](#ref-2) | Toggle knob squashes and stretches while sliding, then settles back into a perfect circle. |
| Lock / Unlock State Toggle (Rule 12.14) | `v1.0.0` | `#micro-interaction` `#security` `#accessible` `#toggle` | [[3]](#ref-3) | Changes icon, color, and state text together from 'Access open' to 'Secure'. |

## References

<a id="ref-1"></a>**[1]** @uiazmir31 (15 Dec 2026) — [Sidebar Title & Icon 0px Alignment Rule (Rule 10)](https://www.instagram.com/uiazmir31/)

<a id="ref-2"></a>**[2]** @theecommguy (26 Nov 2026) — [Micro-interactions & UX Laws — 10 Design Tips (Rule 11 & 12)](https://www.instagram.com/theecommguy/)

<a id="ref-3"></a>**[3]** FAROS Agency UI LAB 007 — [UI LAB / 007 — Creative Toggle Interactions (Rule 12.11–12.16)](https://www.instagram.com/faros.agency/)

<a id="ref-4"></a>**[4]** Mullion Kit / @ignat.designer (19 Dec 2026) — [Mullion Dashboard Kit — Meaning-First Dashboard Patterns (Rule 13)](https://www.instagram.com/ignat.designer/)

<a id="ref-5"></a>**[5]** @designmotionhq (3 & 8 Dec 2026) — [Fewer Lines, Cleaner Panels & Single Icon Stroke (Rules 14 & 15)](https://www.instagram.com/designmotionhq/)

<a id="ref-6"></a>**[6]** @ux_movement (3 Dec 2026) — [Table Actions — 3 Primary Icons + Overflow Menu (Rule 16)](https://www.instagram.com/ux_movement/)

<a id="ref-7"></a>**[7]** @ariakitjs (29 Nov 2026) — [Concentric Border Radius Formula (Rule 17)](https://www.instagram.com/ariakitjs/)

<a id="ref-8"></a>**[8]** @raghav_graphix (19 Nov 2026) — [Color Theory — Complementary, Analogous & Hierarchy (Rule 18)](https://www.instagram.com/raghav_graphix/)

<a id="ref-9"></a>**[9]** Meta Astryx (MIT) — [Astryx by Meta — StyleX & AI-Fluent Design System](https://astryx.atmeta.com)
