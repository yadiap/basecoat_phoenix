# AGENTS.md

Guidance for AI agents working in this repository. For using the library from a
Phoenix app, read `llms.txt`.

## What this is

`basecoat_phoenix` wraps [Basecoat](https://basecoatui.com) as `bc_*` Phoenix
function components. The Basecoat CSS and JS are vendored under
`priv/basecoat/` (pinned release in `priv/basecoat/VERSION`); no npm or network
is needed at install time. The library is pre-1.0 and not on Hex.

## Layout

- `lib/basecoat_phoenix/components/*.ex` — one module per upstream page. Public
  functions are the `bc_*` API; the module is not imported by users directly.
- `lib/basecoat_phoenix/components.ex` — `__using__/1` imports every component
  module. Add new wrappers here or users cannot call them.
- `lib/basecoat_phoenix/components/semantic.ex` — `defsemantic/3` helper for
  subcomponents that render one upstream tag with an optional class.
- `lib/basecoat_phoenix/field.ex` — turns an Ecto field into id, name, value,
  and invalid state for form components.
- `lib/basecoat_phoenix/installer.ex`, `lib/mix/tasks/basecoat.install.ex` —
  the `mix basecoat.install` task.
- `lib/basecoat_phoenix/catalog.ex`, `lib/mix/tasks/basecoat.catalog.ex` —
  generates `docs/components.json` from Phoenix's attr and slot metadata.
- `priv/basecoat/` — vendored upstream tree. Never hand-edit.
- `docs/examples.md` — the user-facing reference for every component.
- `docs/recipes.md` — whole-page compositions that combine components.
- `docs/styling.md` — the vendored CSS tree, tokens, and override rules.
- `test/` — ExUnit; `test/support/component_case.ex` renders components and
  asserts markup.

## Commands

```bash
mix test
mix format
mix format --check-formatted
mix docs
mix basecoat.catalog
mix basecoat.catalog --check
```

There is no JS build and no network access is required.

## Hard rules

1. **Do not edit `priv/basecoat/` by hand.** It is a byte-for-byte copy of the
   npm `basecoat-css` dist tree, minus `components/form.css` (upstream does not
   import it). To update, extract
   `https://registry.npmjs.org/basecoat-css/-/basecoat-css-<ver>.tgz`, copy
   `package/dist/{base,components,styles,*.css,js/all.min.js,js/date-picker.min.js}`
   and `package/LICENSE.md` into `priv/basecoat/LICENSE`, then write `VERSION`
   and regenerate `SHA256SUMS` for every file except itself, `flash.css`, and
   `skins.css` (those two are library-owned).
2. **Every `bc_*` function needs an example in `docs/examples.md` and every attr
   must be mentioned in that component's section.** `mix test` fails otherwise.
   See `test/basecoat_phoenix/examples_test.exs` for section aliases.
3. **Keep upstream markup.** Attributes, ARIA, `data-*` hooks, and element
   nesting come from Basecoat. Tests in
   `test/basecoat_phoenix/patterns_test.exs` and the `*_test.exs` files assert
   them. Do not add wrapper elements or rename classes.
4. **A new component module must be imported in
   `lib/basecoat_phoenix/components.ex`** and added to the loaded-module check in
   `test/basecoat_phoenix/smoke_test.exs`.
5. **`llms.txt` is the consumer catalog.** When you add, rename, or remove a
   `bc_*` function, update its entry there as well.
6. **Regenerate `docs/components.json` after any component change** with
   `mix basecoat.catalog`. A test fails when the file is stale. `mix
   basecoat.catalog --check` is the fast check.
7. **Everything between `<!-- basecoat:attrs:<name> begin -->` and `end -->`
   in `docs/examples.md` is generated.** Edit the `attr/3` or `slot/3` doc
   string instead, then run `mix basecoat.catalog --docs`.
8. **Component moduledocs keep this shape**: the summary paragraph first (it
   feeds the catalog `summary`), then `## Usage`, `## Notes` only where the
   behavior is not obvious, then the `docs/examples.md` link.
9. Do not bump `mix.exs` version or tags unless asked. Releases are tagged
   `vX.Y.Z`; a breaking component API change bumps the minor version while
   pre-1.0.

## Conventions

- `use Phoenix.Component`, `import BasecoatPhoenix.Components.Semantic, only: [classes: 1]`.
- Attrs use `attr/3` then `{:rest, :global}`; slots use `slot/3`. Declare slots
  and attrs before the `~H` body.
- Components accept `class` and merge it last, e.g.
  `class={classes(["card", @class])}`.
- Form controls accept `field: @form[:name]` through `Field.resolve/2`; keep the
  `id`/`name`/`aria-invalid` wiring working.
- Optional variants set `data-variant` / `data-size` only when non-default, so
  default markup stays clean.
- IDs follow upstream patterns (`ID-trigger`, `ID-popover`, `ID-value`). Accept
  a base `id` and derive the rest; do not invent a new scheme.
- Reuse the existing module for a component instead of creating a near-duplicate
  file. Upstream pages that are only utilities stay documented in
  `docs/examples.md`, with no module.

## Client behavior

`priv/basecoat/basecoat_live.js` is library-owned and wires Basecoat into
LiveView through `BasecoatHooks`. It snapshots server markup, re-applies
runtime attributes after a morph, and calls `window.basecoat.refresh()`. Changes
there need a browser check, not just a unit test; the checklist is
`docs/manual-verification.md`.