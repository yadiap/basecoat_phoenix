# Changelog

## 0.9.1 — 2026-12-24

### Fixed

- `BasecoatState` kept client attributes in a `Map` keyed by positional key, so
  duplicate siblings without ids overwrote each other. Restoring after a
  LiveView patch then applied the wrong node's attributes, corrupting sidebar
  header/footer markup and overlays. Entries stay in DOM order and are restored
  by captured node identity.

## 0.9.0 — 2026-12-24

Vendored Basecoat 1.5.2, up from 1.4.7. The Basecoat CSS and JavaScript are a
byte-for-byte copy of the npm `basecoat-css` dist; `priv/basecoat/VERSION` holds
the release and `priv/basecoat/SHA256SUMS` verifies every vendored file.

### Added

- Native `nav.tabs` link tabs (Basecoat 1.5.0), documented in
  `docs/examples.md` as markup; no `bc_*` wrapper.
- Style-pack calendar month and year controls with a muted chevron and
  consistent spacing above weekdays (1.5.1), and borderless month and year
  controls (1.5.2).
- Tooltips scale from the edge facing their trigger, including in right-to-left
  layouts (1.5.1).

### Changed

- `bc_sidebar` renders its open state as `aria-hidden` and `inert`, so a closed
  sidebar is not focusable before Basecoat boots; `bc_sidebar_trigger` sets
  `aria-controls` for the sidebar it toggles.
- `bc_sidebar_menu_sub` wraps its label in a `<span>`, so a long submenu label
  truncates like a menu button label instead of clipping.
- Sidebar docs and recipes wrap menu labels in a `<span>`, which is what
  Basecoat truncates.

### Fixed

- The server-rendered toast example places `bc_toast` inside `bc_toaster`.
  Outside it, the rendered `<li>` had no toast styling.
- `docs/components.json` regenerated for Basecoat 1.5.2.
