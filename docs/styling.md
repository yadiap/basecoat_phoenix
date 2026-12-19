# Styling

How Basecoat's CSS is put together, which file owns what, and where your own
changes belong. The library never edits `priv/basecoat/`; everything you change
goes into your app's CSS.

## What the installer writes

After `mix basecoat.install`, `assets/css/app.css` looks like this:

```css
@import "tailwindcss";
@import "../vendor/basecoat/basecoat.css";
@import "../vendor/basecoat/flash.css";
@import "../vendor/basecoat/skins.css";
@import "./theme.css";
```

Order matters. Everything after `basecoat.css` overrides it, so `theme.css` is
the place for your rules. `--typeset` adds `typeset.css` right after the
Basecoat CSS; `--style` picks the style pack.

## The vendored tree

`mix basecoat.install` copies this tree into `assets/vendor/basecoat/`.

| File | Owns |
| --- | --- |
| `basecoat.css` | The entry point you import. A copy of `basecoat-<pack>.css`. |
| `basecoat-base.css` | Imports `base/base.css`, then every `components/*.css`. |
| `basecoat-components.css` | The list of component files Basecoat ships. |
| `base/base.css` | Design tokens, the `dark` variant, element defaults, scrollbar tokens. |
| `base/*.css` | Shared primitives: `otp-invalid`, `scroll-fade`, `transition-details`. |
| `components/*.css` | One file per component: structure and layout only. |
| `styles/<pack>.css` | One file per style pack: the visuals of every component. |
| `styles/shared/calendar.css` | Calendar CSS every style pack imports. |
| `flash.css` | Library-owned toast placement for flash messages. |
| `skins.css` | Library-owned palette file, selected with `data-skin`. |
| `basecoat.js`, `basecoat_live.js` | Basecoat's runtime and the LiveView bridge. |

Two layers do the work:

- `components/*.css` is structure. It is the same for every style pack.
- `styles/<pack>.css` is visuals. It sets color, radius, borders, and focus
  rings per component, using the tokens from `base/base.css`.

So one component's look lives in two places, and you rarely need to touch
either: change a token instead.

## Tokens

`base/base.css` defines shadcn/ui tokens in `:root` and `.dark`:

```css
:root {
  --radius: 0.625rem;
  --primary: oklch(0.205 0 0);
  --muted: oklch(0.97 0 0);
  --border: oklch(0.922 0 0);
  /* ...colors, chart colors, sidebar tokens */
}
```

Dark mode is the `html.dark` class, which is exactly what a `.dark` block
expects. Overriding a token restyles every component that reads it:

```css
/* assets/css/theme.css */
:root {
  --primary: oklch(0.6 0.2 250);
  --radius: 0.25rem;
}
```

The installer creates `theme.css` once and never overwrites it. Fonts named by
a theme are not bundled; load them yourself.

Scrollbar appearance has its own tokens in `base/base.css`:
`--scrollbar-width`, `--scrollbar-sm-width`, `--scrollbar-thumb`,
`--scrollbar-track`, `--scrollbar-radius`.

## Markup contract

Basecoat's runtime adds attributes to the elements you render. They are not
styling hooks; do not target them from your CSS.

| Attribute | Meaning |
| --- | --- |
| `class` | The component's own classes, e.g. `card`, `btn`, `tabs`. |
| `data-variant`, `data-size` | Style and size Basecoat reads off the element. |
| `data-side`, `data-align` | Placement for overlays and tooltips. |
| `data-state` | Upload or processing state on attachments. |
| `inert`, `aria-hidden`, `aria-expanded` | Accessibility state the runtime keeps in sync. |
| `data-basecoat-component`, `data-<name>-initialized` | Marks an initialized component. |

The library renders these; your CSS should style the class names and the
tokens, not the runtime attributes.

## Recipes

### Change the palette

Override tokens in `theme.css`, or paste a shadcn/ui or tweakcn theme into it.
To switch the style pack entirely, reinstall:

```bash
mix basecoat.install --style nova
```

Packs: `vega` (default), `nova`, `maia`, `lyra`, `mira`, `luma`, `sera`, `rhea`.

### Restyle one component

Target the class in `theme.css`. The class names come from
`assets/vendor/basecoat/components/<name>.css`:

```css
/* Rounder cards, tighter focus rings */
.card {
  border-radius: var(--radius);
}
```

### Add a palette

Palettes are pinned copies in `skins.css`. Select one with `data-skin` on
`<html>`, or switch at runtime with `data-basecoat-skin` on any element.
Scripts can call `window.basecoat.skin.set("vercel")` and
`window.basecoat.skin.current()`.

Palette selectors weigh the same as Basecoat's `:root` and `.dark`, so a theme
pasted into `theme.css` overrides a selected palette by import order. To
override just one token of a palette, target its selector there:

```css
html[data-skin="supabase"] {
  --primary: oklch(0.6 0.2 250);
}
```

### Adjust a scrollbar

```css
:root {
  --scrollbar-thumb: var(--primary);
  --scrollbar-width: 0.5rem;
}
```

## Rules

- Do not edit files under `assets/vendor/basecoat/` or `priv/basecoat/`. A
  reinstall overwrites them.
- Put overrides after the Basecoat imports. Anything before them loses.
- Do not invent classes. Pass `class` to a component and style what it renders.
- Prefer tokens over component rules. A token change reaches every component
  that reads it; a component rule is one component at a time.
- Re-run `mix basecoat.install` after upgrading the library. It copies the new
  tree and leaves `theme.css` and `skins.css` alone.

## Where to look

| Question | File |
| --- | --- |
| What colors exist? | `assets/vendor/basecoat/base/base.css` |
| What does this component render? | `assets/vendor/basecoat/components/<name>.css` |
| Why does it look like this? | `assets/vendor/basecoat/styles/<pack>.css` |
| What does the runtime do? | `assets/vendor/basecoat/basecoat_live.js` |
| How do I change any of it? | `assets/css/theme.css` |

`docs/examples.md` documents every component and its attributes;
`docs/recipes.md` shows whole pages.