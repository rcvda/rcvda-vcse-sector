=== RCVDA VCSE Sector ===
Contributors: RCVDA
Requires at least: 6.0
Tested up to: 6.6
Stable tag: 0.5.53
License: MIT

"State of the Sector" — a living, weekly-updated dashboard of the registered VCSE sector size across the five Tees Valley authorities.

== Description ==
Renders the Tees Valley registered-VCSE sector as a weekly-updated time series via the
[rcvda_vcse_sector] shortcode: KPI tiles, two over-time line charts (sector size by authority,
and the four segments — charities/CIOs, CICs, registered societies, CASCs) and a latest-snapshot
matrix. The headline measure is "based-in" (the organisation's registered office is in the borough).

Data is read live from the public open-data repo rcvda/tees-valley-vcse-sector over the jsDelivr CDN,
with a bundled copy inside the plugin as an automatic fallback. The repo is rebuilt weekly from Find
That Charity by a GitHub Actions runner, so new points appear without any change to the site.

Borough colours come from rcvda-core's shared Tees Valley colour tokens (so the scale is consistent
estate-wide and tracks dark mode). No external JavaScript libraries are used.

== Shortcode ==
[rcvda_vcse_sector]                      — the Tees Valley dashboard, live
[rcvda_vcse_sector source="bundled"]     — self-contained from the bundled copy (no external request)
[rcvda_vcse_sector ref="v1.0.0"]         — pin live data to a specific git ref
[rcvda_vcse_sector title="State of the Sector"]  — override the heading

== Changelog ==

= 0.5.53 =
* Glossary explanations near the right-hand edge now stay on screen on phones, and open above the floating buttons.


= 0.5.52 =
* Recorded Email card now shows its mail icon, and the two cards are reordered so Digital Presence (website) comes first.


= 0.5.51 =
* The charity-email figure now has its own Recorded Email card (donut + with/without), in the same form as Digital Presence and immediately to its left — a presentation refinement of the 0.5.50 feature; same data and definition.


= 0.5.50 =
* New: Digital Presence now shows registered charities with and without a recorded email (charities-denominated). Email is not carried by the weekly Find That Charity feed, so it is sourced from the Charity Commission monthly extract (charity_contact_email), refreshed when a new extract is filed; shown on recent captures only, like website presence.


= 0.5.49 =
* Fix: the Tees Valley line on the VCFSE Density panel now runs across the full series back to 2019, not just the recent weekly captures. The reconstructed historical anchors were being treated as partial points and dropped from the density line; they now plot like the count charts, with the reconstructed/weekly divider marking provenance.


= 0.5.48 =
* Organisation-type fills and sub-type shades now read the shared colour tokens from rcvda-core (one source of truth across the estate, light and dark); no visible change.


= 0.5.47 =
* New VCFSE Density per 10,000 panel: Tees Valley density over the weekly series against North East and England benchmark lines (same per-10,000 definition as the headline). NE/England read a new benchmark feed (england-vcse-density) with a bundled fallback; DESIGN.md colours; tooltips carry the active count and population.


= 0.5.46 =
* Bundled fallback data refreshed to current open-data: CIC legal-form split now across the full series (incl. reconstructed historical anchors), weekly captures through 2026-12-14, and the broken 2026-11-30 partial capture removed. Live jsDelivr reads were already current; this brings the offline fallback into line. Aligns the lagging version constant and Stable tag.


= 0.5.44 =
* Registered-charities KPI cards: when a borough is selected, the card is now filled with the borough colour and ringed in the charity blue (inverts the previous indigo fill + borough outline).


= 0.5.43 =
Latest Snapshot panel: when you step back through the snapshots the panel title now shows that snapshot’s date (e.g. “Snapshot · 8 September 2026”); the newest still reads “Latest Snapshot”. The date no longer doubles up in the subtitle.

= 0.5.42 =
"VCSE" is now used across the dashboard labels (over-time and by-authority chart titles, the headline/measure labels) to match the opening title; the visible sector name drops "Faith" for the moment, as agreed with TVCA (the glossary term is unchanged). Sector Size Over Time now opens on the full "All" range rather than the last 3 months, so the whole series shows by default. The Latest Snapshot panel gains its own back/forward arrows — it opens on the newest capture and steps independently through the seven snapshots, without moving the rest of the dashboard. Fix: the Active Sector by Type glossary roll-overs were being clipped by the label cell again; the label now lets the hover card overflow when it carries a glossary term.

= 0.5.41 =
Opening title: the masthead now describes the registered Voluntary, Community and Social-Enterprise (VCSE) sector (was VCFSE) — "Faith" removed from the lede and the eyebrow for the moment, as agreed with TVCA. Masthead text only; no data, runner or behaviour change.

= 0.5.40 =
Registered-society breakdown reclassified from the FCA Mutuals Public Register: societies are now shown by registering Act and, within the Co-operative and Community Benefit Societies Act 2014, by their co-operative vs community-benefit basis (Co-operative, Community Benefit, Credit Unions, Working Men's Clubs & Friendly Societies, Building Societies). The former catch-all "Other Registered Societies" is gone; a small "basis not recorded" line remains only for deregistered societies in the earliest snapshots. The weekly runner now classifies from the register (fca_society_types.json cache) rather than Find That Charity.

= 0.5.39 =
The "NAVCA model" reference in the whole-sector footnote now links to NAVCA's published evidence base (Understanding the VCSE sector: a shared language for thriving communities).

= 0.5.38 =
Maintenance release; no functional change from 0.5.37.

= 0.5.37 =
Snapshot Browser restyled as a collapsed calendar picker: a small date button sits on the far right of the authority filter row and opens a month-grid date-picker on click, instead of the always-visible pill band. Year chips (2019/2022/2024/2026) jump across the timeline, month arrows step through, captured snapshot dates are highlighted and selectable (dashed = reconstructed archive anchors), and all other dates are disabled. Picking a date re-renders the whole dashboard as at that capture; the archive-reconstruction note shows inside the picker.

= 0.5.36 =
Glossary tooltips in the Sector-by-Type labels no longer clipped: the bar-row label cell lets the hover popover overflow when it carries a glossary term.

= 0.5.35 =
Snapshot Browser: step through the seven full captures (2019, 2022, 2024, March 2026, plus the recent weekly snapshots) with pills or the arrows; the whole dashboard re-renders as at the chosen date. The four historical anchors are reconstructed from the statutory registers — registered counts, when the sector was founded, charity income, workforce (employees and volunteers) and legal structure — with each panel marking "not captured" where a measure cannot be reached that far back (digital presence only). The over-time charts mark the reconstruction / weekly-data method boundary. Historical spine anchors corrected to located (placed) counts; ResizeObserver re-render debounced to clear a console warning.
= 0.3.0 =
New masthead intro and VCFSE house terminology across the dashboard. The KPI strip is rebuilt as two data-basis groups — "All VCFSE · whole registered sector" (active count + NAVCA whole-sector estimate) as white grey-edged tiles, and "Registered charities only" (turnover, median income, top-10 share, website) as filled charity-indigo tiles, with a caption explaining that income and websites exist only on the Charity Commission register. The website figure is now charities-denominated (declared a website divided by registered charities) rather than diluted across the non-charity segments. No change to the data spine, over-time charts or snapshot-detail sections.

= 0.2.1 =
Light-mode fix: panels now read as white cards. The card fill is a --card token that resolves to the theme's own `base` in light and `surface` in dark, instead of using the light-blue `surface` tint for every panel. `surface` is kept for the single callout note. Bar rails repointed to `divider` so they stay visible on the white cards. No data or behaviour change.

= 0.2.0 =
Added the full current-snapshot analysis beside the over-time trends (type, legal structure, decade founded, income/turnover, size, concentration, digital, NAVCA projection, ten largest, glossary), read from a second living dataset (aggregates JSON) with a bundled fallback.

= 0.1.0 =
Initial release.
