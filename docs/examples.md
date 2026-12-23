# Basecoat Phoenix examples

Copy-paste examples for every component. Each snippet names only components and
attributes this library ships; the assigns (`@rows`, `@form`, `@type`) come from
the enclosing LiveView.

## Before you start

`use BasecoatPhoenix.Components` in `html_helpers` (see the README), then render
from a LiveView or a template:

```elixir
defmodule MyAppWeb.DemoLive do
  use MyAppWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, name: "Ada", volume: 30)}
  end

  def render(assigns) do
    ~H"""
    <.bc_button phx-click="save">Save</.bc_button>
    """
  end
end
```

The examples below are template fragments: drop them into `render/1`.

## How to read this page

- Every component accepts `class` and passes unknown attributes to its root
  element, so `id`, `phx-click`, `phx-change`, `aria-*`, and `data-*` work
  without a dedicated attribute. The one exception is `bc_collapsible_content`:
  it renders no wrapper, because upstream has none.
- Each section lists its own attributes in an **Attrs** line. Parenthesized
  values are the accepted values; the default follows the name.
- Each section also ends with a generated attrs and slots table, so the exact
  types, defaults, and required flags are always next to the examples.
- Basecoat owns client state: open menus, the active tab, the selected value,
  drawer visibility. Templates render initial state only. An unrelated LiveView
  update keeps the client state (see [Client state](../README.md#client-state)).
- Icons are inline SVGs. The library ships the icons it needs (chevron, close,
  check, loader, sun/moon). `bc_alert`, `bc_marker`, `bc_toast`, and
  `bc_trace_line` also take an `:icon` slot; everywhere else, put the SVG in the
  default slot.

## Contents

Foundations:
[Button](#button), [Button group](#button-group), [Badge](#badge),
[Kbd](#kbd), [Separator](#separator), [Skeleton](#skeleton),
[Spinner](#spinner), [Progress](#progress), [Avatar](#avatar), [Card](#card),
[Alert](#alert), [Item](#item), [Empty](#empty)

Layout and navigation:
[Sidebar](#sidebar), [Breadcrumb](#breadcrumb), [Pagination](#pagination),
[Tabs](#tabs), [Dropdown menu](#dropdown-menu), [Context menu](#context-menu),
[Menubar](#menubar), [Navigation menu](#navigation-menu), [Command](#command),
[Theme switcher](#theme-switcher), [Themes](#themes)

Overlays:
[Dialog](#dialog), [Alert dialog](#alert-dialog), [Drawer](#drawer),
[Sheet](#sheet), [Popover](#popover), [Hover card](#hover-card),
[Resizable](#resizable), [Toast](#toast), [Flash](#flash)

Data display:
[Scroll area](#scroll-area), [Table](#table), [Code block](#code-block),
[Chart](#chart), [Carousel](#carousel), [Collapsible](#collapsible),
[Accordion](#accordion)

Forms:
[Label, input, textarea](#label-input-textarea),
[Fieldset](#fieldset), [Native select](#native-select), [Select](#select),
[Combobox](#combobox), [Calendar](#calendar), [Date picker](#date-picker),
[Checkbox](#checkbox), [Radio group](#radio-group), [Switch](#switch),
[Toggle](#toggle), [Toggle group](#toggle-group), [Slider](#slider),
[Input group](#input-group), [Input OTP](#input-otp),
[Ecto changeset fields](#ecto-changeset-fields), [Questionnaire](#questionnaire)

Messaging:
[Bubble](#bubble-1), [Message](#message), [Message scroller](#message-scroller),
[Marker](#marker), [Attachment](#attachment), [Trace](#trace)

Utilities:
[Utilities](#utilities), [Patterns without components](#patterns-without-components)

Every component has a generated attrs and slots table at the end of its section,
and the same data ships as [`components.json`](components.json).

---

## Button

A clickable action. `href` turns it into a link; every other case is a `<button>`.

```heex
<.bc_button>Save</.bc_button>
<.bc_button variant="secondary">Secondary</.bc_button>
<.bc_button variant="outline">Outline</.bc_button>
<.bc_button variant="ghost">Ghost</.bc_button>
<.bc_button variant="link">Link</.bc_button>
<.bc_button variant="destructive" phx-click="delete">Delete</.bc_button>
```

Omit `variant` for the primary style. Sizes:

```heex
<.bc_button size="xs">Extra small</.bc_button>
<.bc_button size="sm">Small</.bc_button>
<.bc_button size="lg">Large</.bc_button>
```

Icon sizes take an icon and an `aria-label` instead of text:

```heex
<.bc_button variant="outline" size="icon" aria-label="Settings">
  <svg class="lucide lucide-settings" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M9.671 4.136a2.34 2.34 0 0 1 4.659 0 2.34 2.34 0 0 0 3.319 1.915 2.34 2.34 0 0 1 2.33 4.033 2.34 2.34 0 0 0 0 3.831 2.34 2.34 0 0 1-2.33 4.033 2.34 2.34 0 0 0-3.319 1.915 2.34 2.34 0 0 1-4.659 0 2.34 2.34 0 0 0-3.32-1.915 2.34 2.34 0 0 1-2.33-4.033 2.34 2.34 0 0 0 0-3.831A2.34 2.34 0 0 1 6.35 6.051a2.34 2.34 0 0 0 3.319-1.915" /><circle cx="12" cy="12" r="3" /></svg>
</.bc_button>
```

`size="icon-xs"`, `"icon-sm"`, and `"icon-lg"` follow the same shape.

A link, a submit button, a disabled button, and an icon with text:

```heex
<.bc_button href="/settings" variant="ghost">Settings</.bc_button>
<.bc_button type="submit" phx-disable-with="Saving…">Save</.bc_button>
<.bc_button disabled>Disabled</.bc_button>
<.bc_button>
  <svg data-icon="inline-start" class="lucide lucide-plus" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M5 12h14" /><path d="M12 5v14" /></svg>
  New
</.bc_button>
```

`href` renders an `<a>`; otherwise a `<button type="button">`. `data-icon="inline-start"` or `"inline-end"` on an inline icon tightens the matching side padding. `disabled` applies to the `<button>` form only.

Attrs: `variant` (primary, secondary, outline, ghost, link, destructive; default primary), `size` (xs, sm, default, lg, icon, icon-xs, icon-sm, icon-lg; default default), `type` (default `"button"`), `href`, `disabled`, `class`.

<!-- basecoat:attrs:bc_button begin -->

#### bc_button

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `disabled` | boolean | no | false | Applies to the button form only. |
| `href` | string | no | — | Render an anchor instead of a button. |
| `rest` | global | no | — | — |
| `size` | string | no | — | Button size; icon sizes take an icon and an aria-label. |
| `type` | string | no | `button` | Native button type. Defaults to button. |
| `variant` | string | no | — | Visual style. Omit for the primary button. |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_button end -->

## Button group

Groups adjacent buttons so their borders join. `label` is the group's accessible name.

```heex
<.bc_button_group label="Zoom">
  <.bc_button variant="outline" size="sm" phx-click="zoom_out">−</.bc_button>
  <.bc_button variant="outline" size="sm" phx-click="zoom_in">+</.bc_button>
</.bc_button_group>
```

`label` becomes the group's accessible name. Children are plain buttons; the group only joins their borders.

Attrs: `label` (accessible name), `class`.

<!-- basecoat:attrs:bc_button_group begin -->

#### bc_button_group

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `label` | string | no | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_button_group end -->

## Badge

A small status label. Omit `variant` for the primary style.

```heex
<.bc_badge>New</.bc_badge>
<.bc_badge variant="secondary">Draft</.bc_badge>
<.bc_badge variant="destructive">Failed</.bc_badge>
<.bc_badge variant="outline">v1.3.0</.bc_badge>
<.bc_badge variant="ghost">Beta</.bc_badge>
<.bc_badge variant="link">Docs</.bc_badge>
```

Omit `variant` for the primary style. `link` uses the primary color with an underline on hover. `bc_badge` always renders a `<span>`; for a clickable badge, write `<a class="badge" href="…">` yourself and pass the same `data-variant`. Put `data-icon="inline-start"` or `data-icon="inline-end"` on an inline icon; Basecoat tightens the matching side padding so the icon sits flush with the edge:

```heex
<.bc_badge>
  <svg data-icon="inline-start" class="lucide lucide-check" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M20 6 9 17l-5-5" /></svg>
  Verified
</.bc_badge>
```

Attrs: `variant` (primary, secondary, destructive, outline, ghost, link; default primary), `class`.

<!-- basecoat:attrs:bc_badge begin -->

#### bc_badge

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `rest` | global | no | — | — |
| `variant` | string | no | — | Badge style; omit for the primary style. |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_badge end -->

## Kbd

A keyboard key. Renders a `<kbd>` for use inside instructions.

```heex
Press <.bc_kbd>⌘K</.bc_kbd> to search.
```

Attrs: none beyond `class`.

<!-- basecoat:attrs:bc_kbd begin -->

#### bc_kbd

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_kbd end -->

## Separator

A visual rule between content. `decorative` hides it from assistive technology.

```heex
<.bc_separator />
<.bc_separator orientation="vertical" class="h-6" />
<.bc_separator decorative />
```

Horizontal by default. `orientation="vertical"` needs a height from a class. `decorative` renders `role="none"` for a purely visual rule.

Attrs: `orientation` (horizontal, vertical), `decorative`.

<!-- basecoat:attrs:bc_separator begin -->

#### bc_separator

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `decorative` | boolean | no | false | Hide the rule from assistive technology. |
| `orientation` | string | no | — | Rule direction. |
| `rest` | global | no | — | — |
<!-- basecoat:attrs:bc_separator end -->

## Skeleton

A placeholder block while content loads. Sizing comes from utility classes.

```heex
<.bc_skeleton class="h-4 w-48" />
<.bc_skeleton class="h-24 w-full" />
```

Sizing comes from utility classes; the element carries no intrinsic size.

Attrs: `class`. Accepts an `inner_block` for a skeleton that wraps content.

<!-- basecoat:attrs:bc_skeleton begin -->

#### bc_skeleton

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | no | — |
<!-- basecoat:attrs:bc_skeleton end -->

## Spinner

A loading indicator. `label` adds visible text and the wrapper gets `role="status"`.

```heex
<.bc_spinner />
<.bc_spinner label="Saving" class="size-4" />
```

`label` renders visible text next to the spinner; the SVG is then `aria-hidden` and the wrapper carries `role="status"`. Without it the SVG keeps `aria-label="Loading"`.

Attrs: `label`, `class`.

<!-- basecoat:attrs:bc_spinner begin -->

#### bc_spinner

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `label` | string | no | — | visible text next to the spinner |
| `rest` | global | no | — | — |
<!-- basecoat:attrs:bc_spinner end -->

## Progress

A progress bar. `label` renders the labeled layout with the current percentage.

```heex
<.bc_progress value={30} label="Upload" />
<.bc_progress value={7} max={10} label="Steps" />
<.bc_progress value={66} />
<.bc_progress value={40} labelledby="storage-heading" />
```

`label` renders the upstream labeled layout: label and percentage above the bar. Omit it for a bare bar. `labelledby` names the bar from an element elsewhere on the page.

Attrs: `value` (required), `max` (default 100), `min` (default 0), `label`, `labelledby`, `class`.

<!-- basecoat:attrs:bc_progress begin -->

#### bc_progress

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `label` | string | no | — | visible label and accessible name |
| `labelledby` | string | no | — | — |
| `max` | any | no | 100 | — |
| `min` | any | no | 0 | — |
| `rest` | global | no | — | — |
| `value` | any | yes | — | — |
<!-- basecoat:attrs:bc_progress end -->

## Avatar

A user image with an initials fallback. Put the image first so the fallback shows through while it loads.

```heex
<.bc_avatar>
  <.bc_avatar_image src="/images/ada.jpg" alt="Ada Lovelace" />
</.bc_avatar>

<.bc_avatar>
  <.bc_avatar_fallback>AL</.bc_avatar_fallback>
</.bc_avatar>

<.bc_avatar size="lg">
  <.bc_avatar_image src="/images/ada.jpg" alt="Ada Lovelace" />
  <.bc_avatar_badge>3</.bc_avatar_badge>
</.bc_avatar>

<.bc_avatar_group>
  <.bc_avatar><.bc_avatar_fallback>AL</.bc_avatar_fallback></.bc_avatar>
  <.bc_avatar><.bc_avatar_fallback>GH</.bc_avatar_fallback></.bc_avatar>
</.bc_avatar_group>
```

Put the image first and the fallback after it: the fallback shows through while the image loads. `size="sm"` and `size="lg"` change the diameter.

Attrs: `bc_avatar` — `size` (sm, lg); `bc_avatar_image` — `src` (required), `alt`; `bc_avatar_badge` — `class`; `bc_avatar_group` — `class`.

<!-- basecoat:attrs:bc_avatar begin -->

#### bc_avatar

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `rest` | global | no | — | — |
| `size` | string | no | — | Avatar size; sm is smaller than the default. |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_avatar end -->
<!-- basecoat:attrs:bc_avatar_badge begin -->

#### bc_avatar_badge

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | no | — |
<!-- basecoat:attrs:bc_avatar_badge end -->
<!-- basecoat:attrs:bc_avatar_fallback begin -->

#### bc_avatar_fallback

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_avatar_fallback end -->
<!-- basecoat:attrs:bc_avatar_group begin -->

#### bc_avatar_group

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_avatar_group end -->
<!-- basecoat:attrs:bc_avatar_image begin -->

#### bc_avatar_image

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `alt` | string | no | — | — |
| `rest` | global | no | — | — |
| `src` | string | yes | — | — |
<!-- basecoat:attrs:bc_avatar_image end -->

## Card

A bounded surface with header, content, and footer. Skip the parts you do not need.

```heex
<.bc_card>
  <.bc_card_header>
    <.bc_card_title>Team</.bc_card_title>
    <.bc_card_description>Invite your teammates.</.bc_card_description>
    <.bc_card_action>
      <.bc_button variant="outline" size="sm">Edit</.bc_button>
    </.bc_card_action>
  </.bc_card_header>
  <.bc_card_content>No members yet.</.bc_card_content>
  <.bc_card_footer>
    <.bc_button phx-click="invite">Invite</.bc_button>
  </.bc_card_footer>
</.bc_card>
```

Each helper renders the upstream tag: `header`, `h2`, `p`, `div.card-action`, `section`, `footer`. Skip any part you do not need; the card works with content alone. `data-size="sm"` tightens the padding, as upstream.

Attrs: every card helper takes `class` only; `bc_card` takes `class` and a required `inner_block`.

<!-- basecoat:attrs:bc_card begin -->

#### bc_card

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_card end -->
<!-- basecoat:attrs:bc_card_action begin -->

#### bc_card_action

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_card_action end -->
<!-- basecoat:attrs:bc_card_content begin -->

#### bc_card_content

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_card_content end -->
<!-- basecoat:attrs:bc_card_description begin -->

#### bc_card_description

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_card_description end -->
<!-- basecoat:attrs:bc_card_footer begin -->

#### bc_card_footer

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_card_footer end -->
<!-- basecoat:attrs:bc_card_header begin -->

#### bc_card_header

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_card_header end -->
<!-- basecoat:attrs:bc_card_title begin -->

#### bc_card_title

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_card_title end -->

## Alert

A banner for an important message. The icon is a direct child SVG.

```heex
<.bc_alert>
  <.bc_alert_title>Heads up</.bc_alert_title>
  <.bc_alert_description>Your trial ends in three days.</.bc_alert_description>
</.bc_alert>

<.bc_alert variant="destructive">
  <:icon>
    <svg class="lucide lucide-circle-alert" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10" /><line x1="12" x2="12" y1="8" y2="12" /><line x1="12" x2="12.01" y1="16" y2="16" /></svg>
  </:icon>
  <.bc_alert_title>Something went wrong</.bc_alert_title>
  <.bc_alert_description>Retry, or contact support.</.bc_alert_description>
  <.bc_alert_actions>
    <.bc_button variant="outline" size="sm">Retry</.bc_button>
  </.bc_alert_actions>
</.bc_alert>
```

Default styling and `destructive` are the only variants. The `:icon` slot must hold a direct child SVG, which is how Basecoat positions it. `bc_alert_title` renders `h2` by default; `as` changes the tag.

Attrs: `bc_alert` — `variant` (destructive), `icon` slot, `class`; `bc_alert_title` — `as` (default `"h2"`); `bc_alert_description`, `bc_alert_actions` — `class`.

<!-- basecoat:attrs:bc_alert begin -->

#### bc_alert

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `rest` | global | no | — | — |
| `variant` | string | no | — | Upstream alert style; only destructive is documented. |

| Slot | Required | Notes |
| --- | --- | --- |
| `icon` | no | — |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_alert end -->
<!-- basecoat:attrs:bc_alert_actions begin -->

#### bc_alert_actions

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_alert_actions end -->
<!-- basecoat:attrs:bc_alert_description begin -->

#### bc_alert_description

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_alert_description end -->
<!-- basecoat:attrs:bc_alert_title begin -->

#### bc_alert_title

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `as` | string | no | `h2` | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_alert_title end -->

## Item

A display row with media, content, and actions. `href` renders it as a link.

```heex
<.bc_item_group>
  <.bc_item as="li">
    <.bc_item_media>
      <.bc_avatar><.bc_avatar_fallback>AL</.bc_avatar_fallback></.bc_avatar>
    </.bc_item_media>
    <.bc_item_content>
      <.bc_item_title>Ada Lovelace</.bc_item_title>
      <.bc_item_description>First programmer</.bc_item_description>
    </.bc_item_content>
    <.bc_item_actions>
      <.bc_button variant="outline" size="sm">Follow</.bc_button>
    </.bc_item_actions>
  </.bc_item>
</.bc_item_group>

<.bc_item href="/invoices/42" variant="outline" size="sm">
  <.bc_item_content>
    <.bc_item_title>Invoice 42</.bc_item_title>
    <.bc_item_description>Paid on Monday</.bc_item_description>
  </.bc_item_content>
</.bc_item>

<.bc_item variant="muted">
  <.bc_item_header>
    <.bc_item_title as="h4">Deploy</.bc_item_title>
  </.bc_item_header>
  <.bc_item_content>All checks passed.</.bc_item_content>
  <.bc_item_footer>
    <.bc_badge variant="secondary">2 minutes ago</.bc_badge>
  </.bc_item_footer>
</.bc_item>
```

`bc_item_group` renders `<ul role="list" class="item-group">`; give each row `as="li"`.
A linked row inside a group wraps the anchor in a list item so the row keeps its
list role: `<.bc_item_group><li><.bc_item href="...">…</.bc_item></li></.bc_item_group>`.
Standalone items render `<article class="item">`; `href` renders `<a class="item">` instead.
Variants: `outline` and `muted`; sizes: `sm` and `xs`. `bc_item_title` renders `h3` by
default, and `bc_item_actions` renders a `<div>`.

Attrs: `bc_item` — `href`, `as` (default `"article"`), `variant` (outline, muted), `size` (sm, xs), `class`; `bc_item_title` — `as` (default `"h3"`); the other helpers take `class`.

<!-- basecoat:attrs:bc_item begin -->

#### bc_item

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `as` | string | no | `article` | Root element for the row. |
| `class` | string | no | — | — |
| `href` | string | no | — | Render the row as a link. |
| `rest` | global | no | — | — |
| `size` | string | no | — | Tighten the row with sm or xs. |
| `variant` | string | no | — | Upstream row style. |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_item end -->
<!-- basecoat:attrs:bc_item_actions begin -->

#### bc_item_actions

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_item_actions end -->
<!-- basecoat:attrs:bc_item_content begin -->

#### bc_item_content

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_item_content end -->
<!-- basecoat:attrs:bc_item_description begin -->

#### bc_item_description

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_item_description end -->
<!-- basecoat:attrs:bc_item_footer begin -->

#### bc_item_footer

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_item_footer end -->
<!-- basecoat:attrs:bc_item_group begin -->

#### bc_item_group

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_item_group end -->
<!-- basecoat:attrs:bc_item_header begin -->

#### bc_item_header

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_item_header end -->
<!-- basecoat:attrs:bc_item_media begin -->

#### bc_item_media

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_item_media end -->
<!-- basecoat:attrs:bc_item_title begin -->

#### bc_item_title

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `as` | string | no | `h3` | Root element for the row. |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_item_title end -->

## Empty

An empty state with a title, description, and actions.

```heex
<.bc_empty>
  <.bc_empty_header>
    <.bc_empty_media>
      <.bc_spinner />
    </.bc_empty_media>
    <.bc_empty_title>No projects</.bc_empty_title>
    <.bc_empty_description>Create your first project to get started.</.bc_empty_description>
  </.bc_empty_header>
  <.bc_empty_content>Projects hold your files.</.bc_empty_content>
  <.bc_empty_footer>
    <.bc_button phx-click="new_project">New project</.bc_button>
  </.bc_empty_footer>
</.bc_empty>
```

Renders `<section class="empty">`. `bc_empty_title` renders `h3` by default; `as` changes the tag.

Attrs: `bc_empty` — `class`; `bc_empty_title` — `as` (default `"h3"`); the other helpers take `class`.

<!-- basecoat:attrs:bc_empty begin -->

#### bc_empty

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_empty end -->
<!-- basecoat:attrs:bc_empty_content begin -->

#### bc_empty_content

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_empty_content end -->
<!-- basecoat:attrs:bc_empty_description begin -->

#### bc_empty_description

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_empty_description end -->
<!-- basecoat:attrs:bc_empty_footer begin -->

#### bc_empty_footer

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_empty_footer end -->
<!-- basecoat:attrs:bc_empty_header begin -->

#### bc_empty_header

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_empty_header end -->
<!-- basecoat:attrs:bc_empty_media begin -->

#### bc_empty_media

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_empty_media end -->
<!-- basecoat:attrs:bc_empty_title begin -->

#### bc_empty_title

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `as` | string | no | `h3` | Tag for the title; h3 by default. |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_empty_title end -->

## Scroll area

A focusable scroller with Basecoat scrollbars. Give it a height and an overflow utility.

```heex
<.bc_scroll_area
  label="Release notes"
  class="h-72 w-48 overflow-y-auto rounded-md border"
  thin
>
  <ul class="p-4">
    <li>v1.2.0</li>
    <li>v1.1.0</li>
  </ul>
</.bc_scroll_area>
```

A focusable native scroller: `role="region"` and `tabindex="0"` so keyboard users can scroll it. Give it a height or width plus `overflow-y-auto` or `overflow-x-auto`. `thin` adds the compact `scrollbar-thin` style; pair it with `scroll-fade` or `scroll-fade-x` to fade the edges.

Attrs: `bc_scroll_area` — `label` (required), `thin`, `class`.

For a transcript, see [Message scroller](#message-scroller).

<!-- basecoat:attrs:bc_scroll_area begin -->

#### bc_scroll_area

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `label` | string | yes | — | — |
| `rest` | global | no | — | — |
| `thin` | boolean | no | false | Use the compact scrollbar width. |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_scroll_area end -->

## Table

A data table. Wrap it in `bc_table_container` so a wide table scrolls.

```heex
<.bc_table_container>
  <.bc_table>
    <.bc_table_caption>Invoices</.bc_table_caption>
    <.bc_table_header>
      <.bc_table_row>
        <.bc_table_head scope="col">Invoice</.bc_table_head>
        <.bc_table_head scope="col">Status</.bc_table_head>
        <.bc_table_head scope="col" class="text-end">Amount</.bc_table_head>
      </.bc_table_row>
    </.bc_table_header>
    <.bc_table_body>
      <.bc_table_row>
        <.bc_table_cell class="font-medium">INV001</.bc_table_cell>
        <.bc_table_cell>Paid</.bc_table_cell>
        <.bc_table_cell class="text-end">$250.00</.bc_table_cell>
      </.bc_table_row>
      <.bc_table_row>
        <.bc_table_cell>INV002</.bc_table_cell>
        <.bc_table_cell>Pending</.bc_table_cell>
        <.bc_table_cell class="text-end">$150.00</.bc_table_cell>
      </.bc_table_row>
    </.bc_table_body>
    <.bc_table_footer>
      <.bc_table_row>
        <.bc_table_cell colspan="2">Total</.bc_table_cell>
        <.bc_table_cell class="text-end">$400.00</.bc_table_cell>
      </.bc_table_row>
    </.bc_table_footer>
  </.bc_table>
</.bc_table_container>
```

Wrap the table in `bc_table_container` so a wide table scrolls instead of stretching the page. `scope` on a head cell ties it to its column or row.

Attrs: `bc_table_head` — `scope` (col, row), `colspan`, `rowspan`; `bc_table_cell` — `colspan`, `rowspan`; the rest take `class`.

<!-- basecoat:attrs:bc_table begin -->

#### bc_table

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_table end -->
<!-- basecoat:attrs:bc_table_body begin -->

#### bc_table_body

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_table_body end -->
<!-- basecoat:attrs:bc_table_caption begin -->

#### bc_table_caption

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_table_caption end -->
<!-- basecoat:attrs:bc_table_cell begin -->

#### bc_table_cell

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `colspan` | any | no | — | Cells this cell spans. |
| `rest` | global | no | — | — |
| `rowspan` | any | no | — | Rows this cell spans. |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_table_cell end -->
<!-- basecoat:attrs:bc_table_container begin -->

#### bc_table_container

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_table_container end -->
<!-- basecoat:attrs:bc_table_footer begin -->

#### bc_table_footer

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_table_footer end -->
<!-- basecoat:attrs:bc_table_head begin -->

#### bc_table_head

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `colspan` | any | no | — | Cells this cell spans. |
| `rest` | global | no | — | — |
| `rowspan` | any | no | — | Rows this cell spans. |
| `scope` | string | no | — | Tie the cell to its column or row. |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_table_head end -->
<!-- basecoat:attrs:bc_table_header begin -->

#### bc_table_header

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_table_header end -->
<!-- basecoat:attrs:bc_table_row begin -->

#### bc_table_row

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_table_row end -->

## Code block

A code block shell. The body is your own `<pre class="scrollbar">`.

```heex
<.bc_code_block size="sm">
  <.bc_code_block_header>
    <.bc_code_block_title>Terminal</.bc_code_block_title>
    <.bc_code_block_actions>
      <.bc_code_block_copy>Copy</.bc_code_block_copy>
    </.bc_code_block_actions>
  </.bc_code_block_header>
  <pre class="scrollbar" tabindex="0" aria-label="Terminal output"><code>mix phx.server</code></pre>
</.bc_code_block>
```

The code body is yours: put `data-line-numbers` on the `<pre>` to number lines, and add your own highlighter spans. `bc_code_block_copy` renders Basecoat's copy button, which copies the sibling `<pre>` text. `size="sm"` tightens the padding.

Attrs: `bc_code_block` — `size` (sm), `class`; `data-variant="destructive"` passes through `{@rest}` for the error styling. The header, title, actions, and copy helpers take `class`.

<!-- basecoat:attrs:bc_code_block begin -->

#### bc_code_block

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `rest` | global | no | — | — |
| `size` | string | no | — | Tighten the padding with sm. |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_code_block end -->
<!-- basecoat:attrs:bc_code_block_actions begin -->

#### bc_code_block_actions

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_code_block_actions end -->
<!-- basecoat:attrs:bc_code_block_copy begin -->

#### bc_code_block_copy

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_code_block_copy end -->
<!-- basecoat:attrs:bc_code_block_header begin -->

#### bc_code_block_header

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_code_block_header end -->
<!-- basecoat:attrs:bc_code_block_title begin -->

#### bc_code_block_title

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_code_block_title end -->

## Chart

Chart.js must be loaded by the app; `mix basecoat.install --chart` vendors it.

Every Chart.js type has a wrapper. Use `bc_chart` when the type is dynamic.

```heex
<.bc_chart id="visitors" type={@type} label_key="month" data={@rows} series={@series} />
```

Most snippets below reuse these two assigns:

```elixir
def mount(_params, _session, socket) do
  rows = [
    %{month: "Jan", desktop: 186, mobile: 80},
    %{month: "Feb", desktop: 305, mobile: 200},
    %{month: "Mar", desktop: 237, mobile: 120}
  ]

  sources = [
    %{source: "Direct", visitors: 320, color: "var(--chart-1)"},
    %{source: "Search", visitors: 240, color: "var(--chart-2)"},
    %{source: "Social", visitors: 130, color: "var(--chart-3)"}
  ]

  {:ok, assign(socket, rows: rows, sources: sources, type: "bar")}
end
```

`data` is a list of row maps. `label_key` names the field used for the axis or
slice labels; every other numeric field becomes a series. `series` maps a field
to its label, color, dataset overrides, and optional `surface`. A row may carry
`color` to color a pie or doughnut slice.

Attrs: `id` (required), `type` (bar, line, pie, doughnut, polarArea, radar, scatter, bubble), `label_key`, `legend`, `tooltip`, `data`, `series`, `options` (raw Chart.js options), `chart_data` (complete Chart.js data object), `class`. The wrappers take the same attrs without `type`.

<!-- basecoat:attrs:bc_chart begin -->

#### bc_chart

> Requires `mix basecoat.install --chart`.

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `chart_data` | map | no | — | complete Chart.js data object |
| `data` | any | no | — | Rows to chart; encoded into data-chart-data. |
| `id` | string | yes | — | — |
| `label_key` | string | no | — | Row key Basecoat reads as the axis label. |
| `legend` | boolean | no | — | Show the chart legend. |
| `options` | map | no | — | raw Chart.js options |
| `rest` | global | no | — | — |
| `series` | any | no | — | Per-series options; encoded into data-chart-series. |
| `tooltip` | boolean | no | — | Enable chart tooltips. |
| `type` | string | no | — | Chart.js chart type, for example bar or line. |
<!-- basecoat:attrs:bc_chart end -->

### Bar

A bar chart. See [Chart](#chart) for the data shape every chart shares.

```heex
<.bc_bar_chart
  id="visitors"
  label_key="month"
  legend
  data={@rows}
  series={%{
    desktop: %{label: "Desktop", color: "var(--chart-1)"},
    mobile: %{label: "Mobile", color: "var(--chart-2)"}
  }}
/>
```

Stack the series by giving each one the same `stack` and turning it on in the
options:

```heex
<.bc_bar_chart
  id="pipeline"
  label_key="month"
  legend
  data={@rows}
  series={%{
    desktop: %{label: "Desktop", color: "var(--chart-1)", dataset: %{stack: "visitors"}},
    mobile: %{label: "Mobile", color: "var(--chart-2)", dataset: %{stack: "visitors"}}
  }}
  options={%{scales: %{x: %{stacked: true}, y: %{stacked: true}}}}
/>
```

Turn the bars sideways with `indexAxis`:

```heex
<.bc_bar_chart
  id="tasks"
  label_key="month"
  data={@rows}
  series={%{desktop: %{label: "Desktop", color: "var(--chart-1)"}}}
  options={%{indexAxis: "y"}}
/>
```

<!-- basecoat:attrs:bc_bar_chart begin -->

#### bc_bar_chart

> Requires `mix basecoat.install --chart`.

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `chart_data` | map | no | — | complete Chart.js data object |
| `data` | any | no | — | Rows to chart; encoded into data-chart-data. |
| `id` | string | yes | — | — |
| `label_key` | string | no | — | Row key Basecoat reads as the axis label. |
| `legend` | boolean | no | — | Show the chart legend. |
| `options` | map | no | — | raw Chart.js options |
| `rest` | global | no | — | — |
| `series` | any | no | — | Per-series options; encoded into data-chart-series. |
| `tooltip` | boolean | no | — | Enable chart tooltips. |
<!-- basecoat:attrs:bc_bar_chart end -->

### Line

A line chart. A series with `surface` becomes an area chart.

```heex
<.bc_line_chart
  id="revenue"
  label_key="month"
  legend
  data={[
    %{month: "Jan", recurring: 320, new: 180},
    %{month: "Feb", recurring: 410, new: 220},
    %{month: "Mar", recurring: 390, new: 260}
  ]}
  series={%{
    recurring: %{label: "Recurring", color: "var(--chart-1)"},
    new: %{label: "New", color: "var(--chart-2)"}
  }}
/>
```

Step line: add `stepped` to the dataset.

```heex
<.bc_line_chart
  id="queue"
  label_key="month"
  data={@rows}
  series={%{open: %{label: "Open", color: "var(--chart-3)", dataset: %{stepped: true}}}}
/>
```

Area: give the series a surface and fill it.

```heex
<.bc_line_chart
  id="traffic"
  label_key="month"
  data={@rows}
  series={%{
    desktop: %{
      label: "Desktop",
      color: "var(--chart-1)",
      surface: "gradient",
      dataset: %{fill: true, tension: 0.35}
    }
  }}
/>
```

<!-- basecoat:attrs:bc_line_chart begin -->

#### bc_line_chart

> Requires `mix basecoat.install --chart`.

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `chart_data` | map | no | — | complete Chart.js data object |
| `data` | any | no | — | Rows to chart; encoded into data-chart-data. |
| `id` | string | yes | — | — |
| `label_key` | string | no | — | Row key Basecoat reads as the axis label. |
| `legend` | boolean | no | — | Show the chart legend. |
| `options` | map | no | — | raw Chart.js options |
| `rest` | global | no | — | — |
| `series` | any | no | — | Per-series options; encoded into data-chart-series. |
| `tooltip` | boolean | no | — | Enable chart tooltips. |
<!-- basecoat:attrs:bc_line_chart end -->

### Pie

A pie chart. One series key, colored per row.

Pie, doughnut, and polar area take one series key. Color each slice on the row.

```heex
<.bc_pie_chart
  id="traffic-pie"
  label_key="source"
  legend
  data={@sources}
  series={%{visitors: %{label: "Visitors"}}}
/>
```

<!-- basecoat:attrs:bc_pie_chart begin -->

#### bc_pie_chart

> Requires `mix basecoat.install --chart`.

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `chart_data` | map | no | — | complete Chart.js data object |
| `data` | any | no | — | Rows to chart; encoded into data-chart-data. |
| `id` | string | yes | — | — |
| `label_key` | string | no | — | Row key Basecoat reads as the axis label. |
| `legend` | boolean | no | — | Show the chart legend. |
| `options` | map | no | — | raw Chart.js options |
| `rest` | global | no | — | — |
| `series` | any | no | — | Per-series options; encoded into data-chart-series. |
| `tooltip` | boolean | no | — | Enable chart tooltips. |
<!-- basecoat:attrs:bc_pie_chart end -->

### Doughnut

A doughnut chart. Same shape as pie, with a hole in the middle.

```heex
<.bc_doughnut_chart
  id="traffic-doughnut"
  label_key="source"
  legend
  data={@sources}
  series={%{visitors: %{label: "Visitors"}}}
/>
```

<!-- basecoat:attrs:bc_doughnut_chart begin -->

#### bc_doughnut_chart

> Requires `mix basecoat.install --chart`.

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `chart_data` | map | no | — | complete Chart.js data object |
| `data` | any | no | — | Rows to chart; encoded into data-chart-data. |
| `id` | string | yes | — | — |
| `label_key` | string | no | — | Row key Basecoat reads as the axis label. |
| `legend` | boolean | no | — | Show the chart legend. |
| `options` | map | no | — | raw Chart.js options |
| `rest` | global | no | — | — |
| `series` | any | no | — | Per-series options; encoded into data-chart-series. |
| `tooltip` | boolean | no | — | Enable chart tooltips. |
<!-- basecoat:attrs:bc_doughnut_chart end -->

### Polar area

A polar area chart. One series key, colored per row.

```heex
<.bc_polar_area_chart
  id="channels"
  label_key="source"
  legend
  data={@sources}
  series={%{visitors: %{label: "Visitors"}}}
/>
```

<!-- basecoat:attrs:bc_polar_area_chart begin -->

#### bc_polar_area_chart

> Requires `mix basecoat.install --chart`.

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `chart_data` | map | no | — | complete Chart.js data object |
| `data` | any | no | — | Rows to chart; encoded into data-chart-data. |
| `id` | string | yes | — | — |
| `label_key` | string | no | — | Row key Basecoat reads as the axis label. |
| `legend` | boolean | no | — | Show the chart legend. |
| `options` | map | no | — | raw Chart.js options |
| `rest` | global | no | — | — |
| `series` | any | no | — | Per-series options; encoded into data-chart-series. |
| `tooltip` | boolean | no | — | Enable chart tooltips. |
<!-- basecoat:attrs:bc_polar_area_chart end -->

### Radar

A radar chart. One series key, colored per row.

```heex
<.bc_radar_chart
  id="channels-radar"
  label_key="channel"
  legend
  data={[
    %{channel: "Email", open: 120, click: 80},
    %{channel: "Ads", open: 90, click: 60},
    %{channel: "Social", open: 140, click: 110},
    %{channel: "Search", open: 100, click: 70}
  ]}
  series={%{
    open: %{label: "Open", color: "var(--chart-1)"},
    click: %{label: "Click", color: "var(--chart-2)"}
  }}
/>
```

<!-- basecoat:attrs:bc_radar_chart begin -->

#### bc_radar_chart

> Requires `mix basecoat.install --chart`.

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `chart_data` | map | no | — | complete Chart.js data object |
| `data` | any | no | — | Rows to chart; encoded into data-chart-data. |
| `id` | string | yes | — | — |
| `label_key` | string | no | — | Row key Basecoat reads as the axis label. |
| `legend` | boolean | no | — | Show the chart legend. |
| `options` | map | no | — | raw Chart.js options |
| `rest` | global | no | — | — |
| `series` | any | no | — | Per-series options; encoded into data-chart-series. |
| `tooltip` | boolean | no | — | Enable chart tooltips. |
<!-- basecoat:attrs:bc_radar_chart end -->

### Scatter

A scatter chart. Needs `chart_data` for its points.

Scatter and bubble take complete Chart.js data, because each point carries its
own `x` and `y`.

```heex
<.bc_scatter_chart
  id="samples"
  chart_data={%{
    datasets: [
      %{
        label: "Samples",
        data: [%{x: 1, y: 2}, %{x: 2, y: 5}, %{x: 3, y: 3}, %{x: 4, y: 6}],
        backgroundColor: "var(--chart-1)",
        borderColor: "var(--chart-1)"
      }
    ]
  }}
  options={%{scales: %{x: %{type: "linear"}}}}
/>
```

<!-- basecoat:attrs:bc_scatter_chart begin -->

#### bc_scatter_chart

> Requires `mix basecoat.install --chart`.

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `chart_data` | map | no | — | complete Chart.js data object |
| `data` | any | no | — | Rows to chart; encoded into data-chart-data. |
| `id` | string | yes | — | — |
| `label_key` | string | no | — | Row key Basecoat reads as the axis label. |
| `legend` | boolean | no | — | Show the chart legend. |
| `options` | map | no | — | raw Chart.js options |
| `rest` | global | no | — | — |
| `series` | any | no | — | Per-series options; encoded into data-chart-series. |
| `tooltip` | boolean | no | — | Enable chart tooltips. |
<!-- basecoat:attrs:bc_scatter_chart end -->

### Bubble

A chat bubble. `align="end"` is for outgoing messages.

Each bubble adds `r`, its radius.

```heex
<.bc_bubble_chart
  id="deals"
  chart_data={%{
    datasets: [
      %{
        label: "Deals",
        data: [%{x: 10, y: 20, r: 12}, %{x: 15, y: 10, r: 8}, %{x: 22, y: 18, r: 16}],
        backgroundColor: "color-mix(in oklab, var(--chart-2) 50%, transparent)",
        borderColor: "var(--chart-2)"
      }
    ]
  }}
  options={%{scales: %{x: %{type: "linear"}}}}
/>
```

### Mixed

A chart that mixes series types. Give each series its own `type`.

A series with its own `type` mixes chart types on one canvas.

```heex
<.bc_bar_chart
  id="mixed"
  label_key="month"
  legend
  data={@rows}
  series={%{
    desktop: %{label: "Desktop", color: "var(--chart-1)"},
    mobile: %{label: "Mobile", color: "var(--chart-2)", type: "line"}
  }}
/>
```

## Collapsible

A native `<details>` disclosure. `open` is initial state only.

```heex
<.bc_collapsible>
  <.bc_collapsible_trigger>Show details</.bc_collapsible_trigger>
  <.bc_collapsible_content>
    <p>Hidden until opened.</p>
  </.bc_collapsible_content>
</.bc_collapsible>

<.bc_collapsible open>
  <.bc_collapsible_trigger>Open by default</.bc_collapsible_trigger>
  <.bc_collapsible_content>Visible now.</.bc_collapsible_content>
</.bc_collapsible>
```

A native `<details>`, so it works without JavaScript. `open` is initial state only; after mount the browser owns it.

Attrs: `bc_collapsible` — `open`; the trigger and content take `class`.

<!-- basecoat:attrs:bc_collapsible begin -->

#### bc_collapsible

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `open` | boolean | no | false | Start the disclosure open. Native details state. |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_collapsible end -->
<!-- basecoat:attrs:bc_collapsible_content begin -->

#### bc_collapsible_content

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_collapsible_content end -->
<!-- basecoat:attrs:bc_collapsible_trigger begin -->

#### bc_collapsible_trigger

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_collapsible_trigger end -->

## Accordion

A list of disclosures where Basecoat closes the others. Add `multiple` to allow several.

```heex
<.bc_accordion>
  <.bc_accordion_item open>
    <.bc_accordion_trigger>Shipping</.bc_accordion_trigger>
    <.bc_accordion_content>Orders ship in 2 days.</.bc_accordion_content>
  </.bc_accordion_item>
  <.bc_accordion_item>
    <.bc_accordion_trigger>Returns</.bc_accordion_trigger>
    <.bc_accordion_content>30 days, no questions asked.</.bc_accordion_content>
  </.bc_accordion_item>
  <.bc_accordion_item disabled>
    <.bc_accordion_trigger>Warranty</.bc_accordion_trigger>
    <.bc_accordion_content>Unavailable on this plan.</.bc_accordion_content>
  </.bc_accordion_item>
</.bc_accordion>
```

Basecoat closes the other items when one opens. Add `multiple` to allow several open items at once. Items are native `<details>`, so `open` is initial state.

Attrs: `bc_accordion` — `multiple`; `bc_accordion_item` — `open`, `disabled`; the trigger and content take `class`.

<!-- basecoat:attrs:bc_accordion begin -->

#### bc_accordion

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `multiple` | boolean | no | false | Allow several items to stay open at once. |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_accordion end -->
<!-- basecoat:attrs:bc_accordion_content begin -->

#### bc_accordion_content

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_accordion_content end -->
<!-- basecoat:attrs:bc_accordion_item begin -->

#### bc_accordion_item

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `disabled` | boolean | no | false | Render the trigger inert and greyed out. |
| `open` | boolean | no | false | Start this item open. Basecoat owns the state after mount. |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_accordion_item end -->
<!-- basecoat:attrs:bc_accordion_trigger begin -->

#### bc_accordion_trigger

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_accordion_trigger end -->

## Sidebar

The app sidebar. Render it as a sibling before the content wrapper.

The sidebar must be a sibling of the content wrapper: the wrapper that
immediately follows it receives the desktop margin. Basecoat styles
`.sidebar > nav`, so keep the header, content, and footer inside
`bc_sidebar_nav`.

```heex
<.bc_sidebar id="app-sidebar" side="left">
  <.bc_sidebar_nav label="Main">
    <.bc_sidebar_header>
      <.bc_button href="/" variant="ghost">Acme</.bc_button>
    </.bc_sidebar_header>
    <.bc_sidebar_content>
      <.bc_sidebar_group id="projects-group" label="Projects">
        <.bc_sidebar_menu>
          <.bc_sidebar_menu_item>
            <.bc_sidebar_menu_button href="/projects" active><span>All projects</span></.bc_sidebar_menu_button>
          </.bc_sidebar_menu_item>
          <.bc_sidebar_menu_item>
            <.bc_sidebar_menu_button href="/projects/new"><span>New project</span></.bc_sidebar_menu_button>
          </.bc_sidebar_menu_item>
        </.bc_sidebar_menu>
      </.bc_sidebar_group>
      <.bc_sidebar_group id="team-group" label="Team">
        <.bc_sidebar_menu>
          <.bc_sidebar_menu_item>
            <.bc_sidebar_menu_sub id="members" label="Members">
              <.bc_sidebar_menu_item>
                <.bc_sidebar_menu_button href="/team/ada"><span>Ada</span></.bc_sidebar_menu_button>
              </.bc_sidebar_menu_item>
            </.bc_sidebar_menu_sub>
          </.bc_sidebar_menu_item>
        </.bc_sidebar_menu>
      </.bc_sidebar_group>
    </.bc_sidebar_content>
    <.bc_sidebar_footer>
      <.bc_theme_switcher />
    </.bc_sidebar_footer>
  </.bc_sidebar_nav>
</.bc_sidebar>

<main>
  <.bc_sidebar_trigger sidebar="app-sidebar">Menu</.bc_sidebar_trigger>
  <h1>Content</h1>
</main>
```

`side="right"` moves it; `initial_open` and `initial_mobile_open` set the state on mount; `breakpoint` overrides the mobile cutoff. A menu button with `href` is a link, otherwise a `<button>`; `active` marks the current page and `disabled` blocks it. `variant` is `default` or `outline`, `size` is `default`, `sm`, or `lg`.

A menu item truncates its last child `<span>`, so wrap the label. When a badge follows the label, add `truncate` to the label and `ms-auto` to the badge so the label ellipsizes and the badge keeps its width:

```heex
<.bc_sidebar_menu_item>
  <.bc_sidebar_menu_button href="/roles">
    <span class="truncate">Roles and permissions</span>
    <.bc_badge variant="outline" class="ms-auto">Pro</.bc_badge>
  </.bc_sidebar_menu_button>
</.bc_sidebar_menu_item>
```


Attrs: `bc_sidebar` — `id` (required), `side` (left, right; default left), `initial_open`, `initial_mobile_open`, `breakpoint`, `class`; `bc_sidebar_nav` — `label`; `bc_sidebar_group` — `id` (required), `label` (required), `as` (default `"h3"`); `bc_sidebar_menu_button` — `href`, `variant` (default, outline), `size` (default, sm, lg), `active`, `disabled`, `class`; `bc_sidebar_menu_sub` — `id` (required), `label` (required), `open`; `bc_sidebar_trigger` — `sidebar` (required), `variant` (default outline), `class`. The header, content, footer, menu, and menu item helpers take `class`.

<!-- basecoat:attrs:bc_sidebar begin -->

#### bc_sidebar

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `breakpoint` | any | no | — | Width below which the sidebar behaves as mobile. |
| `class` | string | no | — | — |
| `id` | string | yes | — | — |
| `initial_mobile_open` | string | no | — | Mobile state on mount. |
| `initial_open` | string | no | — | Desktop state on mount. |
| `rest` | global | no | — | — |
| `side` | string | no | `left` | Viewport edge the sidebar sits on. |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_sidebar end -->
<!-- basecoat:attrs:bc_sidebar_content begin -->

#### bc_sidebar_content

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_sidebar_content end -->
<!-- basecoat:attrs:bc_sidebar_footer begin -->

#### bc_sidebar_footer

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_sidebar_footer end -->
<!-- basecoat:attrs:bc_sidebar_group begin -->

#### bc_sidebar_group

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `as` | string | no | `h3` | — |
| `id` | string | yes | — | — |
| `label` | string | yes | — | Accessible name for the navigation. |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_sidebar_group end -->
<!-- basecoat:attrs:bc_sidebar_header begin -->

#### bc_sidebar_header

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_sidebar_header end -->
<!-- basecoat:attrs:bc_sidebar_menu begin -->

#### bc_sidebar_menu

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_sidebar_menu end -->
<!-- basecoat:attrs:bc_sidebar_menu_button begin -->

#### bc_sidebar_menu_button

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `active` | boolean | no | false | Mark the link as the current page. |
| `class` | string | no | — | — |
| `disabled` | boolean | no | false | — |
| `href` | string | no | — | — |
| `rest` | global | no | — | — |
| `size` | string | no | — | — |
| `variant` | string | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_sidebar_menu_button end -->
<!-- basecoat:attrs:bc_sidebar_menu_item begin -->

#### bc_sidebar_menu_item

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_sidebar_menu_item end -->
<!-- basecoat:attrs:bc_sidebar_menu_sub begin -->

#### bc_sidebar_menu_sub

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `id` | string | yes | — | — |
| `label` | string | yes | — | Accessible name for the navigation. |
| `open` | boolean | no | false | Start this menu expanded. |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_sidebar_menu_sub end -->
<!-- basecoat:attrs:bc_sidebar_nav begin -->

#### bc_sidebar_nav

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `label` | string | no | — | Accessible name for the navigation. |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_sidebar_nav end -->
<!-- basecoat:attrs:bc_sidebar_trigger begin -->

#### bc_sidebar_trigger

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `rest` | global | no | — | — |
| `sidebar` | string | yes | — | Id of the sidebar this trigger toggles. |
| `variant` | string | no | `outline` | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_sidebar_trigger end -->

## Breadcrumb

A trail of links back to parent pages.

```heex
<.bc_breadcrumb>
  <.bc_breadcrumb_list>
    <.bc_breadcrumb_item>
      <.bc_breadcrumb_link href="/">Home</.bc_breadcrumb_link>
    </.bc_breadcrumb_item>
    <.bc_breadcrumb_separator />
    <.bc_breadcrumb_ellipsis />
    <.bc_breadcrumb_separator />
    <.bc_breadcrumb_item>
      <.bc_breadcrumb_link href="/components">Components</.bc_breadcrumb_link>
    </.bc_breadcrumb_item>
    <.bc_breadcrumb_separator />
    <.bc_breadcrumb_item>
      <.bc_breadcrumb_page>Breadcrumb</.bc_breadcrumb_page>
    </.bc_breadcrumb_item>
  </.bc_breadcrumb_list>
</.bc_breadcrumb>
```

`bc_breadcrumb` renders `<nav>` with `aria-label`. `bc_breadcrumb_page` renders a `<span aria-current="page">`, or an `<a aria-current="page">` when it gets `href`. `bc_breadcrumb_separator` takes custom content; without it Basecoat draws its chevron. `bc_breadcrumb_ellipsis` collapses a long trail into one `…` item.

Attrs: `bc_breadcrumb` — `label` (default `"Breadcrumb"`); `bc_breadcrumb_link` — `href` (required); `bc_breadcrumb_page` — `href`; the list, item, separator, and ellipsis helpers take `class`.

<!-- basecoat:attrs:bc_breadcrumb begin -->

#### bc_breadcrumb

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `label` | string | no | `Breadcrumb` | Accessible name for the landmark. |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_breadcrumb end -->
<!-- basecoat:attrs:bc_breadcrumb_ellipsis begin -->

#### bc_breadcrumb_ellipsis

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |
<!-- basecoat:attrs:bc_breadcrumb_ellipsis end -->
<!-- basecoat:attrs:bc_breadcrumb_item begin -->

#### bc_breadcrumb_item

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_breadcrumb_item end -->
<!-- basecoat:attrs:bc_breadcrumb_link begin -->

#### bc_breadcrumb_link

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `href` | string | yes | — | Link target; required for links. |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_breadcrumb_link end -->
<!-- basecoat:attrs:bc_breadcrumb_list begin -->

#### bc_breadcrumb_list

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_breadcrumb_list end -->
<!-- basecoat:attrs:bc_breadcrumb_page begin -->

#### bc_breadcrumb_page

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `href` | string | no | — | Link target; required for links. |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_breadcrumb_page end -->
<!-- basecoat:attrs:bc_breadcrumb_separator begin -->

#### bc_breadcrumb_separator

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | no | — |
<!-- basecoat:attrs:bc_breadcrumb_separator end -->

## Pagination

Page navigation. `current` marks the active page.

```heex
<.bc_pagination>
  <.bc_pagination_list>
    <.bc_pagination_item>
      <.bc_pagination_previous href="/page/1" />
    </.bc_pagination_item>
    <.bc_pagination_item>
      <.bc_pagination_link href="/page/1">1</.bc_pagination_link>
    </.bc_pagination_item>
    <.bc_pagination_item>
      <.bc_pagination_link href="/page/2" current>2</.bc_pagination_link>
    </.bc_pagination_item>
    <.bc_pagination_item>
      <.bc_pagination_ellipsis />
    </.bc_pagination_item>
    <.bc_pagination_item>
      <.bc_pagination_next href="/page/3" />
    </.bc_pagination_item>
  </.bc_pagination_list>
</.bc_pagination>
```

`current` marks the active page and gives it the outline style. `bc_pagination_previous` and `bc_pagination_next` render the chevron plus their `label`, so translate the labels for other locales.

Attrs: `bc_pagination` — `label` (default `"pagination"`); `bc_pagination_link` — `href` (required), `current`; `bc_pagination_previous` — `href` (required), `label` (default `"Previous"`); `bc_pagination_next` — `href` (required), `label` (default `"Next"`); the list, item, and ellipsis helpers take `class`.

<!-- basecoat:attrs:bc_pagination begin -->

#### bc_pagination

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `label` | string | no | `pagination` | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_pagination end -->
<!-- basecoat:attrs:bc_pagination_ellipsis begin -->

#### bc_pagination_ellipsis

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `rest` | global | no | — | — |
<!-- basecoat:attrs:bc_pagination_ellipsis end -->
<!-- basecoat:attrs:bc_pagination_item begin -->

#### bc_pagination_item

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_pagination_item end -->
<!-- basecoat:attrs:bc_pagination_link begin -->

#### bc_pagination_link

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `current` | boolean | no | false | Mark the active page and give it the outline style. |
| `href` | string | yes | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_pagination_link end -->
<!-- basecoat:attrs:bc_pagination_list begin -->

#### bc_pagination_list

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_pagination_list end -->
<!-- basecoat:attrs:bc_pagination_next begin -->

#### bc_pagination_next

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `href` | string | yes | — | — |
| `label` | string | no | `Next` | — |
| `rest` | global | no | — | — |
<!-- basecoat:attrs:bc_pagination_next end -->
<!-- basecoat:attrs:bc_pagination_previous begin -->

#### bc_pagination_previous

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `href` | string | yes | — | — |
| `label` | string | no | `Previous` | — |
| `rest` | global | no | — | — |
<!-- basecoat:attrs:bc_pagination_previous end -->

## Tabs

Tabbed panels. The caller pairs each tab with its panel and marks one `selected`.

```heex
<.bc_tabs id="settings">
  <.bc_tab_list variant="line">
    <.bc_tab id="settings-tab-account" panel="settings-panel-account" selected>
      Account
    </.bc_tab>
    <.bc_tab id="settings-tab-password" panel="settings-panel-password">Password</.bc_tab>
    <.bc_tab id="settings-tab-billing" panel="settings-panel-billing" disabled>Billing</.bc_tab>
  </.bc_tab_list>
  <.bc_tab_panel id="settings-panel-account" labelledby="settings-tab-account">
    Account settings.
  </.bc_tab_panel>
  <.bc_tab_panel id="settings-panel-password" labelledby="settings-tab-password" hidden>
    Password settings.
  </.bc_tab_panel>
  <.bc_tab_panel id="settings-panel-billing" labelledby="settings-tab-billing" hidden>
    Billing settings.
  </.bc_tab_panel>
</.bc_tabs>
```

Vertical tabs:

```heex
<.bc_tabs id="settings-vertical">
  <.bc_tab_list orientation="vertical">
    <.bc_tab id="v-tab-account" panel="v-panel-account" selected>Account</.bc_tab>
    <.bc_tab id="v-tab-password" panel="v-panel-password">Password</.bc_tab>
  </.bc_tab_list>
  <.bc_tab_panel id="v-panel-account" labelledby="v-tab-account">Account settings.</.bc_tab_panel>
  <.bc_tab_panel id="v-panel-password" labelledby="v-tab-password" hidden>Password settings.</.bc_tab_panel>
</.bc_tabs>
```

Upstream markup is a flat tablist plus sibling panels, so the caller owns the pairing: `bc_tab` names its panel with `panel`, and `bc_tab_panel` names its tab with `labelledby`. Mark exactly one tab `selected` and give every other panel `hidden`. Basecoat keeps the selection from there.

Basecoat 1.5.0 also styles link-style tabs as plain markup: a `<nav class="tabs">` holding `<a aria-current="page">` children. The vendored CSS covers it; there is no `bc_*` wrapper for that variant.

Attrs: `bc_tabs` — `id` (required); `bc_tab_list` — `orientation` (horizontal, vertical; default horizontal), `variant` (line); `bc_tab` — `id` (required), `panel` (required), `selected`, `disabled`, `class`; `bc_tab_panel` — `id` (required), `labelledby` (required), `hidden`, `class`.

For site navigation, see [Navigation menu](#navigation-menu).

<!-- basecoat:attrs:bc_tab begin -->

#### bc_tab

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `disabled` | boolean | no | false | — |
| `id` | string | yes | — | — |
| `panel` | string | yes | — | Id of the panel this tab controls. |
| `rest` | global | no | — | — |
| `selected` | boolean | no | false | This tab is the active one. |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_tab end -->
<!-- basecoat:attrs:bc_tab_list begin -->

#### bc_tab_list

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `orientation` | string | no | `horizontal` | Tab list direction. |
| `rest` | global | no | — | — |
| `variant` | string | no | — | Upstream tab list style; line is the documented one. |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_tab_list end -->
<!-- basecoat:attrs:bc_tab_panel begin -->

#### bc_tab_panel

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `hidden` | boolean | no | false | Remove the panel from the tab order. |
| `id` | string | yes | — | — |
| `labelledby` | string | yes | — | Id of the tab this panel belongs to. |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_tab_panel end -->
<!-- basecoat:attrs:bc_tabs begin -->

#### bc_tabs

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `id` | string | yes | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_tabs end -->

## Dropdown menu

A menu button with an inline popover. Basecoat owns the open state.

```heex
<.bc_dropdown_menu id="account-menu">
  <.bc_dropdown_menu_trigger id="account-menu">Open</.bc_dropdown_menu_trigger>
  <.bc_dropdown_menu_content id="account-menu" class="w-40">
    <.bc_dropdown_menu_group id="account-menu-profile" label="My Account">
      <.bc_dropdown_menu_item>
        <span>Profile</span>
        <.bc_dropdown_menu_shortcut>⇧⌘P</.bc_dropdown_menu_shortcut>
      </.bc_dropdown_menu_item>
      <.bc_dropdown_menu_item phx-click="billing">Billing</.bc_dropdown_menu_item>
      <.bc_dropdown_menu_checkbox_item checked>Status bar</.bc_dropdown_menu_checkbox_item>
      <.bc_dropdown_menu_radio_item checked>Bottom</.bc_dropdown_menu_radio_item>
    </.bc_dropdown_menu_group>
    <.bc_dropdown_menu_separator />
    <.bc_dropdown_menu_group id="account-menu-more">
      <.bc_dropdown_menu_label id="account-menu-more-label">More</.bc_dropdown_menu_label>
      <.bc_dropdown_menu_item>Help</.bc_dropdown_menu_item>
    </.bc_dropdown_menu_group>
    <.bc_dropdown_menu_separator />
    <.bc_dropdown_menu_item disabled>API</.bc_dropdown_menu_item>
    <.bc_dropdown_menu_item variant="destructive" phx-click="logout">Log out</.bc_dropdown_menu_item>
  </.bc_dropdown_menu_content>
</.bc_dropdown_menu>
```

Placement and a custom trigger:

```heex
<.bc_dropdown_menu id="filters">
  <.bc_dropdown_menu_trigger id="filters" variant="ghost" size="sm">Filter</.bc_dropdown_menu_trigger>
  <.bc_dropdown_menu_content id="filters" side="top" align="end">
    <.bc_dropdown_menu_item>Newest</.bc_dropdown_menu_item>
    <.bc_dropdown_menu_item>Oldest</.bc_dropdown_menu_item>
  </.bc_dropdown_menu_content>
</.bc_dropdown_menu>
```

The menu opens under the trigger by default. When open it takes focus, typing jumps to a matching item, and Tab closes it and moves focus to the next control in the tab order. `variant="destructive"` on an item styles a dangerous action; `disabled` skips it in keyboard navigation.

Attrs: `bc_dropdown_menu` — `id` (required); `bc_dropdown_menu_trigger` — `id` (required), `variant` (default outline), `size` (default, sm, lg, icon, icon-xs, icon-sm, icon-lg); `bc_dropdown_menu_content` — `id` (required), `side` (top, bottom, left, right), `align` (start, center, end); `bc_dropdown_menu_group` — `id`, `label`; `bc_dropdown_menu_label` — `id`; `bc_dropdown_menu_item` — `disabled`, `variant` (destructive); `bc_dropdown_menu_checkbox_item`, `bc_dropdown_menu_radio_item` — `checked`, `disabled`; `bc_dropdown_menu_shortcut` — `class`. All take `class`.

For right-click, see [Context menu](#context-menu); for application menus, [Menubar](#menubar).

<!-- basecoat:attrs:bc_dropdown_menu begin -->

#### bc_dropdown_menu

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `id` | string | yes | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_dropdown_menu end -->
<!-- basecoat:attrs:bc_dropdown_menu_checkbox_item begin -->

#### bc_dropdown_menu_checkbox_item

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `checked` | boolean | no | false | Mark the item as selected. |
| `disabled` | boolean | no | false | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_dropdown_menu_checkbox_item end -->
<!-- basecoat:attrs:bc_dropdown_menu_content begin -->

#### bc_dropdown_menu_content

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `align` | string | no | — | Alignment relative to the trigger. |
| `class` | string | no | — | — |
| `id` | string | yes | — | — |
| `rest` | global | no | — | — |
| `side` | string | no | — | Placement relative to the trigger. |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_dropdown_menu_content end -->
<!-- basecoat:attrs:bc_dropdown_menu_group begin -->

#### bc_dropdown_menu_group

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `id` | string | no | — | — |
| `label` | string | no | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_dropdown_menu_group end -->
<!-- basecoat:attrs:bc_dropdown_menu_item begin -->

#### bc_dropdown_menu_item

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `disabled` | boolean | no | false | — |
| `rest` | global | no | — | — |
| `variant` | string | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_dropdown_menu_item end -->
<!-- basecoat:attrs:bc_dropdown_menu_label begin -->

#### bc_dropdown_menu_label

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `id` | string | no | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_dropdown_menu_label end -->
<!-- basecoat:attrs:bc_dropdown_menu_radio_item begin -->

#### bc_dropdown_menu_radio_item

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `checked` | boolean | no | false | Mark the item as selected. |
| `disabled` | boolean | no | false | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_dropdown_menu_radio_item end -->
<!-- basecoat:attrs:bc_dropdown_menu_separator begin -->

#### bc_dropdown_menu_separator

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |
<!-- basecoat:attrs:bc_dropdown_menu_separator end -->
<!-- basecoat:attrs:bc_dropdown_menu_shortcut begin -->

#### bc_dropdown_menu_shortcut

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_dropdown_menu_shortcut end -->
<!-- basecoat:attrs:bc_dropdown_menu_trigger begin -->

#### bc_dropdown_menu_trigger

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `id` | string | yes | — | — |
| `rest` | global | no | — | — |
| `size` | string | no | — | — |
| `variant` | string | no | `outline` | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_dropdown_menu_trigger end -->

## Context menu

A menu that opens on right-click, Shift+F10, or the Menu key.

```heex
<.bc_context_menu id="canvas">
  <.bc_context_menu_target id="canvas" class="flex h-40 items-center justify-center rounded-xl border border-dashed">
    Right click here
  </.bc_context_menu_target>
  <.bc_context_menu_content id="canvas" class="w-40">
    <.bc_context_menu_group>
      <.bc_context_menu_item>
        <span>Back</span>
        <.bc_context_menu_shortcut>⌘[</.bc_context_menu_shortcut>
      </.bc_context_menu_item>
      <.bc_context_menu_item disabled>Forward</.bc_context_menu_item>
    </.bc_context_menu_group>
    <.bc_context_menu_separator />
    <.bc_context_menu_group id="canvas-people" label="People">
      <.bc_context_menu_checkbox_item checked>Show Bookmarks Bar</.bc_context_menu_checkbox_item>
      <.bc_context_menu_radio_item checked>Andy</.bc_context_menu_radio_item>
      <.bc_context_menu_item variant="destructive" data-inset phx-click="delete">Delete</.bc_context_menu_item>
    </.bc_context_menu_group>
  </.bc_context_menu_content>
</.bc_context_menu>
```

The menu opens at the pointer on right-click, or beside the target on Shift+F10 and the Menu key. It is a native `popover="manual"` panel: it takes focus, arrow keys move between items, and Escape closes it and returns focus to the target. Radio items in separate groups are independent. `data-inset` on an item (via `{@rest}`) aligns its label with checkbox and radio labels.

Attrs: `bc_context_menu` — `id` (required), `class`; `bc_context_menu_target` — `id` (required), `class`; `bc_context_menu_content` — `id` (required), `class`; `bc_context_menu_group` — `id`, `label`; `bc_context_menu_item` — `disabled`, `variant` (destructive); `bc_context_menu_checkbox_item`, `bc_context_menu_radio_item` — `checked`, `disabled`; `bc_context_menu_separator`, `bc_context_menu_shortcut` — `class`. All take `class`.

For a click-triggered menu, see [Dropdown menu](#dropdown-menu).

<!-- basecoat:attrs:bc_context_menu begin -->

#### bc_context_menu

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `id` | string | yes | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_context_menu end -->
<!-- basecoat:attrs:bc_context_menu_checkbox_item begin -->

#### bc_context_menu_checkbox_item

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `checked` | boolean | no | false | — |
| `disabled` | boolean | no | false | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_context_menu_checkbox_item end -->
<!-- basecoat:attrs:bc_context_menu_content begin -->

#### bc_context_menu_content

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `id` | string | yes | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_context_menu_content end -->
<!-- basecoat:attrs:bc_context_menu_group begin -->

#### bc_context_menu_group

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `id` | string | no | — | — |
| `label` | string | no | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_context_menu_group end -->
<!-- basecoat:attrs:bc_context_menu_item begin -->

#### bc_context_menu_item

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `disabled` | boolean | no | false | — |
| `rest` | global | no | — | — |
| `variant` | string | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_context_menu_item end -->
<!-- basecoat:attrs:bc_context_menu_radio_item begin -->

#### bc_context_menu_radio_item

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `checked` | boolean | no | false | — |
| `disabled` | boolean | no | false | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_context_menu_radio_item end -->
<!-- basecoat:attrs:bc_context_menu_separator begin -->

#### bc_context_menu_separator

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |
<!-- basecoat:attrs:bc_context_menu_separator end -->
<!-- basecoat:attrs:bc_context_menu_shortcut begin -->

#### bc_context_menu_shortcut

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_context_menu_shortcut end -->
<!-- basecoat:attrs:bc_context_menu_target begin -->

#### bc_context_menu_target

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `id` | string | yes | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_context_menu_target end -->

## Menubar

A row of application menus with a single Tab stop.

```heex
<.bc_menubar id="app-menu" label="Application menu">
  <.bc_menubar_item id="file" label="File">
    <.bc_menubar_item_action>
      <span>New Tab</span>
      <.bc_menubar_shortcut>⌘T</.bc_menubar_shortcut>
    </.bc_menubar_item_action>
    <.bc_menubar_separator />
    <.bc_menubar_item_action disabled>Print…</.bc_menubar_item_action>
  </.bc_menubar_item>
  <.bc_menubar_item id="view" label="View" align="end" class="w-44">
    <.bc_menubar_item_checkbox checked>Full URLs</.bc_menubar_item_checkbox>
    <.bc_menubar_item_radio checked>Light</.bc_menubar_item_radio>
  </.bc_menubar_item>
</.bc_menubar>
```

A row of application menus with a single Tab stop. The runtime manages trigger tab stops, expanded state, and panel `inert`; Left and Right move between triggers and switch an open panel, and hover switches menus once one is open. Nested submenus are not supported. Panels align to the start of their trigger by default; `align="end"` flips a panel near the opposite edge. `class` on `bc_menubar_item` sizes the panel.

Attrs: `bc_menubar` — `id` (required), `label` (required), `class`; `bc_menubar_item` — `id` (required), `label` (required), `align` (end), `class`; `bc_menubar_item_action` — `disabled`, `variant` (destructive); `bc_menubar_item_checkbox`, `bc_menubar_item_radio` — `checked`, `disabled`; `bc_menubar_separator`, `bc_menubar_shortcut` — `class`. All take `class`.

<!-- basecoat:attrs:bc_menubar begin -->

#### bc_menubar

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `id` | string | yes | — | — |
| `label` | string | yes | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_menubar end -->
<!-- basecoat:attrs:bc_menubar_item begin -->

#### bc_menubar_item

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `align` | string | no | — | Align the panel with the end of its trigger. |
| `class` | string | no | — | — |
| `id` | string | yes | — | — |
| `label` | string | yes | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_menubar_item end -->
<!-- basecoat:attrs:bc_menubar_item_action begin -->

#### bc_menubar_item_action

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `disabled` | boolean | no | false | — |
| `rest` | global | no | — | — |
| `variant` | string | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_menubar_item_action end -->
<!-- basecoat:attrs:bc_menubar_item_checkbox begin -->

#### bc_menubar_item_checkbox

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `checked` | boolean | no | false | Mark the item as selected. |
| `disabled` | boolean | no | false | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_menubar_item_checkbox end -->
<!-- basecoat:attrs:bc_menubar_item_radio begin -->

#### bc_menubar_item_radio

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `checked` | boolean | no | false | Mark the item as selected. |
| `disabled` | boolean | no | false | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_menubar_item_radio end -->
<!-- basecoat:attrs:bc_menubar_separator begin -->

#### bc_menubar_separator

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |
<!-- basecoat:attrs:bc_menubar_separator end -->
<!-- basecoat:attrs:bc_menubar_shortcut begin -->

#### bc_menubar_shortcut

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_menubar_shortcut end -->

## Navigation menu

A navigation landmark with dropdown triggers and plain links.

```heex
<.bc_navigation_menu id="main-nav" label="Main navigation">
  <.bc_navigation_menu_list>
    <.bc_navigation_menu_item controls="nav-docs" align="center">
      Documentation
      <:content>
        <.bc_navigation_menu_panel class="w-64">
          <.bc_navigation_menu_panel_link href="/introduction">
            Introduction
            <p>Re-usable components built with Tailwind CSS.</p>
          </.bc_navigation_menu_panel_link>
        </.bc_navigation_menu_panel>
      </:content>
    </.bc_navigation_menu_item>
    <.bc_navigation_menu_link href="/about">About</.bc_navigation_menu_link>
  </.bc_navigation_menu_list>
</.bc_navigation_menu>
```

Dropdowns open on hover or click; Left and Right move between visible top-level items, and Enter, Space, or Down opens a panel and focuses its first link. Each trigger owns the popover inside its own `<li>`: `controls` names that popover, and `align` (`start`, `center`, `end`) aligns it with its trigger. Panel links may carry a `<p>` description after the link text. One level of dropdown links is supported.

Attrs: `bc_navigation_menu` — `id` (required), `label` (required), `class`; `bc_navigation_menu_list`, `bc_navigation_menu_panel`, `bc_navigation_menu_panel_link` — `class`; `bc_navigation_menu_item` — `controls` (required), `align` (start, center, end), `class`, required `content` slot; `bc_navigation_menu_link` — `href` (required), `class`. All take `class`.

For page sections, see [Tabs](#tabs).

<!-- basecoat:attrs:bc_navigation_menu begin -->

#### bc_navigation_menu

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `id` | string | yes | — | — |
| `label` | string | yes | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_navigation_menu end -->
<!-- basecoat:attrs:bc_navigation_menu_item begin -->

#### bc_navigation_menu_item

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `align` | string | no | — | Align the popover with its trigger. |
| `class` | string | no | — | — |
| `controls` | string | yes | — | Id of the popover this trigger controls. |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `content` | yes | Panel rendered inside this item's li. |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_navigation_menu_item end -->
<!-- basecoat:attrs:bc_navigation_menu_link begin -->

#### bc_navigation_menu_link

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `href` | string | yes | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_navigation_menu_link end -->
<!-- basecoat:attrs:bc_navigation_menu_list begin -->

#### bc_navigation_menu_list

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_navigation_menu_list end -->
<!-- basecoat:attrs:bc_navigation_menu_panel begin -->

#### bc_navigation_menu_panel

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_navigation_menu_panel end -->
<!-- basecoat:attrs:bc_navigation_menu_panel_link begin -->

#### bc_navigation_menu_panel_link

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `href` | string | yes | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_navigation_menu_panel_link end -->

## Command

A filterable command list, standalone or inside a dialog.

```heex
<.bc_command label="Command menu">
  <.bc_command_input id="commands" placeholder="Type a command or search..." />
  <.bc_command_list id="commands" empty="No results found.">
    <.bc_command_group id="commands-suggestions" label="Suggestions">
      <.bc_command_item filter="Calendar" keywords="date event schedule">
        <span>Calendar</span>
        <.bc_command_shortcut>⌘K</.bc_command_shortcut>
      </.bc_command_item>
      <.bc_command_item filter="Search" phx-click="search">Search</.bc_command_item>
      <.bc_command_item filter="Calculator" disabled>Calculator</.bc_command_item>
    </.bc_command_group>
    <.bc_command_separator />
    <.bc_command_group id="commands-settings" label="Settings">
      <.bc_command_item filter="Profile" keep_open>Profile</.bc_command_item>
      <.bc_command_item filter="Docs" href="/docs">Docs</.bc_command_item>
    </.bc_command_group>
  </.bc_command_list>
</.bc_command>
```

Command palette in a modal:

```heex
<.bc_button phx-click="open_palette">Search…</.bc_button>

<.bc_command_dialog id="palette" label="Command menu" open={false}>
  <.bc_command>
    <.bc_command_input id="palette" placeholder="Search…" />
    <.bc_command_list id="palette" empty="No results found.">
      <.bc_command_group id="palette-suggestions" label="Suggestions">
        <.bc_command_item filter="Calendar">Calendar</.bc_command_item>
      </.bc_command_group>
    </.bc_command_list>
  </.bc_command>
</.bc_command_dialog>
```

Ids follow the upstream pattern: `bc_command_input` and `bc_command_list` take the base id and derive `ID-input` and `ID-menu`. Inside a dialog the base id is the dialog id, so `bc_command` needs no id there. `filter` is the text Basecoat matches against; `keywords` adds hidden search terms; `force` keeps an item visible whatever the filter says; `keep_open` keeps the menu open after the item runs; `href` renders a link. `manual_filter` disables Basecoat's filter when you filter on the server.

Attrs: `bc_command` — `id`, `label`, `labelledby`, `manual_filter`, `class`; `bc_command_dialog` — `id` (required), `open`, `label`, `labelledby`, `class`; `bc_command_input` — `id` (required), `placeholder` (default `"Type a command or search..."`), `value`, `class`; `bc_command_list` — `id` (required), `empty` (default `"No results found."`), `class`; `bc_command_group` — `id` (required), `label` (required); `bc_command_item` — `filter`, `keywords`, `force`, `keep_open`, `disabled`, `href`, `class`; `bc_command_shortcut` — `class`; `bc_command_separator` — `class`.

<!-- basecoat:attrs:bc_command begin -->

#### bc_command

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `id` | string | no | — | — |
| `label` | string | no | — | Accessible name for the command menu. |
| `labelledby` | string | no | — | Element that labels the menu instead of label. |
| `manual_filter` | boolean | no | false | Filter items yourself in the server. |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_command end -->
<!-- basecoat:attrs:bc_command_dialog begin -->

#### bc_command_dialog

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `id` | string | yes | — | — |
| `label` | string | no | — | Accessible name for the command menu. |
| `labelledby` | string | no | — | Element that labels the menu instead of label. |
| `open` | boolean | no | false | Render the palette open on mount. |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_command_dialog end -->
<!-- basecoat:attrs:bc_command_group begin -->

#### bc_command_group

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `id` | string | yes | — | — |
| `label` | string | yes | — | Accessible name for the command menu. |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_command_group end -->
<!-- basecoat:attrs:bc_command_input begin -->

#### bc_command_input

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `id` | string | yes | — | — |
| `placeholder` | string | no | `Type a command or search...` | Input placeholder text. |
| `rest` | global | no | — | — |
| `value` | string | no | — | Initial text in the input. |
<!-- basecoat:attrs:bc_command_input end -->
<!-- basecoat:attrs:bc_command_item begin -->

#### bc_command_item

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `disabled` | boolean | no | false | — |
| `filter` | string | no | — | Text Basecoat matches the item against. |
| `force` | boolean | no | false | Keep the item visible whatever the filter says. |
| `href` | string | no | — | — |
| `keep_open` | boolean | no | false | Leave the palette open after the item runs. |
| `keywords` | string | no | — | Hidden words that also match the item. |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_command_item end -->
<!-- basecoat:attrs:bc_command_list begin -->

#### bc_command_list

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `empty` | string | no | `No results found.` | Text shown when nothing matches the query. |
| `id` | string | yes | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_command_list end -->
<!-- basecoat:attrs:bc_command_separator begin -->

#### bc_command_separator

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |
<!-- basecoat:attrs:bc_command_separator end -->
<!-- basecoat:attrs:bc_command_shortcut begin -->

#### bc_command_shortcut

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_command_shortcut end -->

## Theme switcher

Toggles `html.dark` and stores the choice.

```heex
<.bc_theme_switcher />
<.bc_theme_switcher label="Switch theme" side="top" />
```

Toggles `html.dark` and stores the choice in `localStorage.themeMode`. The sun shows in dark mode, the moon in light mode. `label` is both the accessible name and the tooltip text; `side` places the tooltip.

Attrs: `label` (default `"Toggle dark mode"`), `side` (top, right, bottom, left; default bottom), `class`.

<!-- basecoat:attrs:bc_theme_switcher begin -->

#### bc_theme_switcher

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `label` | string | no | `Toggle dark mode` | Accessible name and tooltip text. |
| `rest` | global | no | — | — |
| `side` | string | no | `bottom` | Tooltip placement. |
<!-- basecoat:attrs:bc_theme_switcher end -->

## Themes

Built-in palettes: `default`, `clean-slate`, `modern-minimal`,
`sunset-horizon`, `supabase`, `t3-chat`, `vercel`.

```heex
<.bc_dropdown_menu id="theme-menu">
  <.bc_dropdown_menu_trigger id="theme-menu" variant="outline" size="sm">
    Theme
  </.bc_dropdown_menu_trigger>
  <.bc_dropdown_menu_content id="theme-menu" class="w-44">
    <.bc_dropdown_menu_group id="theme-menu-list" label="Theme">
      <.bc_dropdown_menu_radio_item data-basecoat-skin="default">Default</.bc_dropdown_menu_radio_item>
      <.bc_dropdown_menu_radio_item data-basecoat-skin="clean-slate">Clean Slate</.bc_dropdown_menu_radio_item>
      <.bc_dropdown_menu_radio_item data-basecoat-skin="modern-minimal">Modern Minimal</.bc_dropdown_menu_radio_item>
      <.bc_dropdown_menu_radio_item data-basecoat-skin="sunset-horizon">Sunset Horizon</.bc_dropdown_menu_radio_item>
      <.bc_dropdown_menu_radio_item data-basecoat-skin="supabase">Supabase</.bc_dropdown_menu_radio_item>
      <.bc_dropdown_menu_radio_item data-basecoat-skin="t3-chat">T3 Chat</.bc_dropdown_menu_radio_item>
      <.bc_dropdown_menu_radio_item data-basecoat-skin="vercel">Vercel</.bc_dropdown_menu_radio_item>
    </.bc_dropdown_menu_group>
  </.bc_dropdown_menu_content>
</.bc_dropdown_menu>
```

Any element with `data-basecoat-skin` switches the palette; the radio item is
the menu-friendly choice. The choice is stored in `localStorage.themeSkin` and
applied on the next load. `default` removes the attribute and restores the
style pack's own tokens. Dark mode uses the palette's dark block. Fonts named
by a palette are not bundled; load them yourself.

Attrs: no component attributes beyond `data-basecoat-skin` on the item.

## Dialog

A modal built on the native `<dialog>` element.

```heex
<.bc_dialog_trigger dialog="edit-profile">Edit profile</.bc_dialog_trigger>

<.bc_dialog id="edit-profile" title="Edit profile" description="Update your details.">
  <p>Body content.</p>
  <:footer>
    <.bc_button variant="outline" data-basecoat-dialog-close>Cancel</.bc_button>
    <.bc_button phx-click="save">Save</.bc_button>
  </:footer>
</.bc_dialog>
```

Render `open` to show it on mount. After that the dialog is client state: the
trigger, the close button, the backdrop, and Escape all close it locally. To
close it from the server, dispatch the event:

```heex
<.bc_button phx-click={JS.dispatch("basecoat:close-dialog", to: "#edit-profile")}>
  Close
</.bc_button>
```

`bc_dialog_trigger` defaults to the outline variant; `variant` takes the button variants.

Attrs: `bc_dialog` — `id` (required), `title` (required), `description`, `open`, `class`, `inner_block` slot, `footer` slot; `bc_dialog_trigger` — `dialog` (required), `variant` (default outline), `class`.

<!-- basecoat:attrs:bc_dialog begin -->

#### bc_dialog

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `description` | string | no | — | — |
| `id` | string | yes | — | — |
| `open` | boolean | no | false | Render the dialog open on mount; the client owns it afterwards. |
| `rest` | global | no | — | — |
| `title` | string | yes | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `footer` | no | Dialog actions, after the body content. |
| `inner_block` | no | — |
<!-- basecoat:attrs:bc_dialog end -->
<!-- basecoat:attrs:bc_dialog_trigger begin -->

#### bc_dialog_trigger

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `dialog` | string | yes | — | Id of the dialog this trigger opens. |
| `rest` | global | no | — | — |
| `variant` | string | no | `outline` | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_dialog_trigger end -->

## Alert dialog

A confirmation that interrupts. No close button and no backdrop close.

```heex
<.bc_alert_dialog_trigger dialog="delete-account" variant="destructive">
  Delete account
</.bc_alert_dialog_trigger>

<.bc_alert_dialog
  id="delete-account"
  title="Are you absolutely sure?"
  description="This action cannot be undone."
>
  <:footer>
    <.bc_button variant="outline" data-basecoat-dialog-close>Cancel</.bc_button>
    <.bc_button variant="destructive" phx-click="delete_account">Delete</.bc_button>
  </:footer>
</.bc_alert_dialog>
```

With an icon, `size="sm"`, and native `open`:

```heex
<.bc_alert_dialog id="share-project" title="Share this project?" size="sm" open>
  <:figure>
    <svg class="lucide lucide-share" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M4 12v8a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2v-8" /><path d="m16 6-4-4-4 4" /><path d="M12 2v13" /></svg>
  </:figure>
  <:footer>
    <.bc_button variant="outline" data-basecoat-dialog-close>Cancel</.bc_button>
    <.bc_button phx-click="share">Share</.bc_button>
  </:footer>
</.bc_alert_dialog>
```

No close button and no backdrop close: the user must pick an action, as upstream requires. Escape still closes natively, so always render a cancel action. The `:figure` slot puts an icon or image above the title.

Attrs: `bc_alert_dialog` — `id` (required), `title` (required), `description`, `size` (sm), `open`, `class`, `figure` slot, `footer` slot; `bc_alert_dialog_trigger` — `dialog` (required), `variant` (default outline), `class`.

<!-- basecoat:attrs:bc_alert_dialog begin -->

#### bc_alert_dialog

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `description` | string | no | — | — |
| `id` | string | yes | — | — |
| `open` | boolean | no | false | Render the dialog open on mount; the client owns it afterwards. |
| `rest` | global | no | — | — |
| `size` | string | no | — | Tighten the dialog padding with sm. |
| `title` | string | yes | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `figure` | no | — |
| `footer` | no | Actions the user must pick between. |
<!-- basecoat:attrs:bc_alert_dialog end -->
<!-- basecoat:attrs:bc_alert_dialog_trigger begin -->

#### bc_alert_dialog_trigger

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `dialog` | string | yes | — | Id of the dialog this trigger opens. |
| `rest` | global | no | — | — |
| `variant` | string | no | `outline` | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_alert_dialog_trigger end -->

## Drawer

A panel that slides in from a viewport edge.

```heex
<.bc_drawer_trigger dialog="move-goal">Open drawer</.bc_drawer_trigger>

<.bc_drawer id="move-goal" side="right" title="Move goal" description="Set your daily goal.">
  <p>Body content.</p>
  <:footer>
    <.bc_button phx-click="submit">Submit</.bc_button>
    <.bc_button variant="outline" data-basecoat-dialog-close>Cancel</.bc_button>
  </:footer>
</.bc_drawer>
```

Sides: `top`, `right`, `bottom`, `left`. Omit `side` for the bottom drawer. Basecoat's drawer script owns the backdrop close and the exit animation.

Attrs: `bc_drawer` — `id` (required), `title` (required), `description`, `side` (top, right, bottom, left; default bottom), `open`, `class`, `footer` slot, `inner_block` slot; `bc_drawer_trigger` — `dialog` (required), `variant` (default outline), `class`.

<!-- basecoat:attrs:bc_drawer begin -->

#### bc_drawer

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `description` | string | no | — | — |
| `id` | string | yes | — | — |
| `open` | boolean | no | false | Render the drawer open on mount; the client owns it afterwards. |
| `rest` | global | no | — | — |
| `side` | string | no | — | Viewport edge the drawer slides in from. |
| `title` | string | yes | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `footer` | no | — |
| `inner_block` | no | — |
<!-- basecoat:attrs:bc_drawer end -->
<!-- basecoat:attrs:bc_drawer_trigger begin -->

#### bc_drawer_trigger

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `dialog` | string | yes | — | Id of the drawer this trigger opens. |
| `rest` | global | no | — | — |
| `variant` | string | no | `outline` | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_drawer_trigger end -->

## Sheet

A panel pinned to a viewport edge, for forms and settings.

```heex
<.bc_sheet_trigger dialog="edit-sheet">Edit profile</.bc_sheet_trigger>

<.bc_sheet id="edit-sheet" title="Edit profile" description="Changes are saved immediately.">
  <p>Body content.</p>
  <:footer>
    <.bc_button phx-click="save">Save</.bc_button>
    <.bc_button variant="outline" data-basecoat-dialog-close>Close</.bc_button>
  </:footer>
</.bc_sheet>
```

Defaults to the right edge; `side="left"` flips it. `close_button={false}` removes the X.

Attrs: `bc_sheet` — `id` (required), `title` (required), `description`, `side` (right, left; default right), `close_button` (default true), `open`, `class`, `footer` slot, `inner_block` slot; `bc_sheet_trigger` — `dialog` (required), `variant` (default outline), `class`.

<!-- basecoat:attrs:bc_sheet begin -->

#### bc_sheet

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `close_button` | boolean | no | true | Render the close control. |
| `description` | string | no | — | — |
| `id` | string | yes | — | — |
| `open` | boolean | no | false | Render the sheet open on mount. |
| `rest` | global | no | — | — |
| `side` | string | no | `right` | Viewport edge the sheet is pinned to. |
| `title` | string | yes | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `footer` | no | — |
| `inner_block` | no | — |
<!-- basecoat:attrs:bc_sheet end -->
<!-- basecoat:attrs:bc_sheet_trigger begin -->

#### bc_sheet_trigger

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `dialog` | string | yes | — | Id of the sheet this trigger opens. |
| `rest` | global | no | — | — |
| `variant` | string | no | `outline` | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_sheet_trigger end -->

## Popover

An inline positioned panel next to its trigger.

```heex
<.bc_popover id="dimensions">
  <.bc_popover_trigger id="dimensions">Open popover</.bc_popover_trigger>
  <.bc_popover_content id="dimensions" align="center" class="w-72">
    <header>
      <h4>Dimensions</h4>
      <p>Set the size of the layer.</p>
    </header>
    <.bc_input id="dimensions-width" name="width" value="100%" />
  </.bc_popover_content>
</.bc_popover>
```

Inline-positioned relative to the wrapper. `side` and `align` control placement; the trigger takes the button `variant` and `size` values.

Attrs: `bc_popover` — `id` (required), `class`; `bc_popover_trigger` — `id` (required), `variant` (default outline), `size` (default, sm, lg, icon, icon-xs, icon-sm, icon-lg); `bc_popover_content` — `id` (required), `side` (top, bottom, left, right), `align` (start, center, end), `class`.

For a menu, see [Dropdown menu](#dropdown-menu); for a passive preview, [Hover card](#hover-card).

<!-- basecoat:attrs:bc_popover begin -->

#### bc_popover

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `id` | string | yes | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_popover end -->
<!-- basecoat:attrs:bc_popover_content begin -->

#### bc_popover_content

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `align` | string | no | — | Alignment relative to the wrapper. |
| `class` | string | no | — | — |
| `id` | string | yes | — | — |
| `rest` | global | no | — | — |
| `side` | string | no | — | Placement relative to the wrapper. |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_popover_content end -->
<!-- basecoat:attrs:bc_popover_trigger begin -->

#### bc_popover_trigger

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `id` | string | yes | — | — |
| `rest` | global | no | — | — |
| `size` | string | no | — | Trigger size. |
| `variant` | string | no | `outline` | Trigger style; only the button variants are allowed. |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_popover_trigger end -->

## Hover card

A CSS-only preview that opens on hover or keyboard focus.

```heex
<.bc_hover_card class="w-fit">
  <.bc_button variant="link">Hover Here</.bc_button>
  <.bc_hover_card_content side="top" class="w-64">
    <div class="font-semibold">Basecoat</div>
    <div>shadcn/ui components for any web stack, built with Tailwind CSS.</div>
  </.bc_hover_card_content>
</.bc_hover_card>
```

CSS-only: no JavaScript, no hook. The preview opens after 200ms on hover and immediately on keyboard focus, and closes after 150ms; override the timing with Tailwind `delay-*` utilities. `side` is `top`, `right`, `bottom`, `left`, `inline-start`, or `inline-end` (default bottom); `align` is `start`, `center`, or `end`. Use `bc_hover_card` inside running text as a raw `<span class="hover-card">` wrapper when you need inline flow.

Attrs: `bc_hover_card` — `id`, `class`; `bc_hover_card_content` — `id`, `side`, `align`, `class`.

For an interactive panel, see [Popover](#popover); for a menu, [Dropdown menu](#dropdown-menu).

<!-- basecoat:attrs:bc_hover_card begin -->

#### bc_hover_card

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `id` | string | no | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_hover_card end -->
<!-- basecoat:attrs:bc_hover_card_content begin -->

#### bc_hover_card_content

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `align` | string | no | — | Alignment relative to the trigger. |
| `class` | string | no | — | — |
| `id` | string | no | — | — |
| `rest` | global | no | — | — |
| `side` | string | no | — | Placement relative to the trigger. |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_hover_card_content end -->

## Resizable

Two panels separated by a handle you can drag or set with the keyboard.

```heex
<.bc_resizable id="workspace" size={25} class="rounded-lg border" style="height: 200px">
  <.bc_resizable_panel id="one">
    <div class="flex h-full items-center justify-center p-6">One</div>
  </.bc_resizable_panel>
  <.bc_resizable_separator controls="one" label="One" />
  <.bc_resizable_panel>
    <div class="flex h-full items-center justify-center p-6">Two</div>
  </.bc_resizable_panel>
</.bc_resizable>
```

Two panels separated by a handle you can drag or adjust with the keyboard. The runtime makes the separator focusable and updates `aria-valuenow`; arrow keys move it five percentage points, and Home and End reach the configured limits. `size` sets the primary panel's starting percentage and applies before JavaScript loads; the default is 50. Limit resizing with `aria-valuemin` and `aria-valuemax` on the separator (via `{@rest}`). `orientation="horizontal"` on the separator stacks the panels; a vertical separator (the default) divides side-by-side panels. Either panel may contain another resizable group.

Attrs: `bc_resizable` — `id` (required), `size` (0-100), `class`; `bc_resizable_panel` — `id`, `class`; `bc_resizable_separator` — `controls` (required), `label`, `labelledby`, `orientation` (horizontal), `class`.

<!-- basecoat:attrs:bc_resizable begin -->

#### bc_resizable

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `id` | string | yes | — | — |
| `rest` | global | no | — | — |
| `size` | integer | no | — | Initial size of the second panel, in percent. |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_resizable end -->
<!-- basecoat:attrs:bc_resizable_panel begin -->

#### bc_resizable_panel

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `id` | string | no | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_resizable_panel end -->
<!-- basecoat:attrs:bc_resizable_separator begin -->

#### bc_resizable_separator

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `controls` | string | yes | — | Id of the panel this separator resizes. |
| `label` | string | no | — | Accessible name for the separator. |
| `labelledby` | string | no | — | Element that labels the separator instead of label. |
| `orientation` | string | no | — | Set the separator axis. |
| `rest` | global | no | — | — |
<!-- basecoat:attrs:bc_resizable_separator end -->

## Toast

Add one toaster to the layout:

```heex
<.bc_toaster />
```

`align` places it on small screens and up: `start`, `center`, or `end` (the default).

Push from the server:

```elixir
def handle_event("save", _params, socket) do
  {:noreply, BasecoatPhoenix.Toast.push(socket, category: :success, title: "Saved")}
end
```

Push with an action link:

```elixir
def handle_event("archive", _params, socket) do
  {:noreply,
   BasecoatPhoenix.Toast.push(socket,
     title: "Conversation archived",
     action: %{label: "Undo", href: "/inbox/archived"}
   )}
end
```

Server-rendered toast:

```heex
<.bc_toaster>
  <.bc_toast
    category="error"
    title="Event could not be created"
    description="Try again later."
    duration="5000"
  >
    <:footer>
      <.bc_button variant="outline" size="sm" phx-click="retry">Retry</.bc_button>
    </:footer>
  </.bc_toast>
</.bc_toaster>
```

A server-rendered toast renders an `<li>`, so it only gets toast styling and
behavior inside `bc_toaster`. On its own it renders as a plain list item.

Categories: `success`, `info`, `warning`, `error`, `loading`. An error toast gets `role="alert"`; the rest get `role="status"`. `duration` is milliseconds, or `-1` to keep it open. A loading toast stays until it is replaced or dismissed. `close_button={false}` removes the X, and the `:icon` slot replaces the category icon.

Attrs: `bc_toaster` — `align` (start, center, end), `class`, `inner_block` slot; `bc_toast` — `category` (success, info, warning, error, loading), `duration`, `title`, `description`, `close_button` (default true), `class`, `icon` slot, `footer` slot, `inner_block` slot.

For server flash messages, see [Flash](#flash).

<!-- basecoat:attrs:bc_toast begin -->

#### bc_toast

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `category` | string | no | — | Severity shown by the toast; error becomes role=alert. |
| `class` | string | no | — | — |
| `close_button` | boolean | no | true | Render the dismiss control. |
| `description` | string | no | — | — |
| `duration` | any | no | — | Milliseconds visible; -1 keeps it open. |
| `rest` | global | no | — | — |
| `title` | string | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `footer` | no | Actions inside the toast. |
| `icon` | no | Replaces the category icon. |
| `inner_block` | no | — |
<!-- basecoat:attrs:bc_toast end -->
<!-- basecoat:attrs:bc_toaster begin -->

#### bc_toaster

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `align` | string | no | — | Placement on small screens and up. |
| `class` | string | no | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | no | — |
<!-- basecoat:attrs:bc_toaster end -->

## Flash

`<.flash>` from `BasecoatPhoenix.CoreComponents` renders the Phoenix flash as a
Basecoat toast. Render one per kind in the layout:

```heex
<.flash kind={:info} flash={@flash} />
<.flash kind={:error} flash={@flash} />
```

Top right is the default. `position` picks the corner:

```heex
<.flash kind={:info} flash={@flash} position="bottom left" />
```

`duration` is milliseconds, defaulting to 3000 for info and 5000 for error.
`-1` keeps the toast open until it is dismissed. Clicking the toast or letting
it auto-dismiss animates it out toward its corner and clears the server flash,
so the same message shows again when it is flashed a second time.

Attrs: `kind` (info, error), `flash`, `title`, `id`, `duration`, `position`
(top right, top left, bottom right, bottom left).

For client-driven messages, see [Toast](#toast).

## Carousel

A scrollable list of snap-aligned slides.

```heex
<.bc_carousel id="featured" label="Featured items" class="max-w-xs">
  <.bc_carousel_content label="Slides">
    <.bc_carousel_item>
      <.bc_card>
        <.bc_card_content>First</.bc_card_content>
      </.bc_card>
    </.bc_carousel_item>
    <.bc_carousel_item>
      <.bc_card>
        <.bc_card_content>Second</.bc_card_content>
      </.bc_card>
    </.bc_carousel_item>
  </.bc_carousel_content>
  <.bc_carousel_previous />
  <.bc_carousel_next />
</.bc_carousel>
```

The buttons are direct children of the carousel, Previous before Next, and stay `hidden` until Basecoat initializes them. They also work with touch and trackpad scrolling without JavaScript. `bc_carousel` needs `id` and `label` (its accessible name).

Attrs: `bc_carousel` — `id` (required), `label` (required), `class`; `bc_carousel_content` — `label` (default `"Slides"`); `bc_carousel_item` — `class`; `bc_carousel_previous` — `label` (default `"Previous slide"`); `bc_carousel_next` — `label` (default `"Next slide"`).

---

<!-- basecoat:attrs:bc_carousel begin -->

#### bc_carousel

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `id` | string | yes | — | — |
| `label` | string | yes | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_carousel end -->
<!-- basecoat:attrs:bc_carousel_content begin -->

#### bc_carousel_content

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `label` | string | no | `Slides` | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_carousel_content end -->
<!-- basecoat:attrs:bc_carousel_item begin -->

#### bc_carousel_item

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | no | — |
<!-- basecoat:attrs:bc_carousel_item end -->
<!-- basecoat:attrs:bc_carousel_next begin -->

#### bc_carousel_next

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `label` | string | no | `Next slide` | — |
| `rest` | global | no | — | — |
<!-- basecoat:attrs:bc_carousel_next end -->
<!-- basecoat:attrs:bc_carousel_previous begin -->

#### bc_carousel_previous

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `label` | string | no | `Previous slide` | — |
| `rest` | global | no | — | — |
<!-- basecoat:attrs:bc_carousel_previous end -->

## Forms

Every form control accepts `field` (a `Phoenix.HTML.FormField`) and derives its
id, name, and value from it. Validation is exposed through `aria-invalid`, not a
CSS class.

### Label, input, textarea

The basic form controls.

```heex
<.bc_label for="name">Name</.bc_label>

<.bc_field>
  <.bc_field_label for="name">Name</.bc_field_label>
  <.bc_input id="name" name="name" placeholder="Ada Lovelace" />
  <.bc_field_description id="name">How it appears on your profile.</.bc_field_description>
</.bc_field>

<.bc_field>
  <.bc_field_label for="bio">Bio</.bc_field_label>
  <.bc_textarea id="bio" name="bio" placeholder="Tell us about yourself" />
</.bc_field>

<.bc_field>
  <.bc_field_label for="email">Email</.bc_field_label>
  <.bc_input id="email" name="email" type="email" invalid />
  <.bc_field_error id="email">Enter a valid email address.</.bc_field_error>
</.bc_field>
```

Input types and a description that is wired to the control:

```heex
<.bc_input id="password" name="password" type="password" value="hunter2" />
<.bc_input id="search" name="search" type="search" placeholder="Search…" />
<.bc_input id="phone" name="phone" type="tel" describedby="phone-hint" has_description />
<.bc_field_description id="phone-hint">Include the country code.</.bc_field_description>
```

`invalid` sets `aria-invalid="true"`. `describedby` adds `aria-describedby`; `has_description` tells the control to point at the description element with its own id. `errors` is a list of error strings, used by the Ecto helper path.

Attrs: `bc_input` — `id`, `name`, `type` (default `"text"`), `value`, `placeholder`, `field`, `errors`, `invalid`, `describedby`, `has_description`, `class`; `bc_textarea` — the same without `type`; `bc_label` — `for`; `bc_field_label` — `for`.

<!-- basecoat:attrs:bc_field_description begin -->

#### bc_field_description

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `id` | string | yes | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_field_description end -->
<!-- basecoat:attrs:bc_field_error begin -->

#### bc_field_error

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `id` | string | yes | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_field_error end -->
<!-- basecoat:attrs:bc_field_label begin -->

#### bc_field_label

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `for` | string | no | — | Id of the control this label describes. |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_field_label end -->
<!-- basecoat:attrs:bc_input begin -->

#### bc_input

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `describedby` | string | no | — | Ids of elements describing the control. |
| `errors` | list | no | `[]…` | Error strings rendered by the helper path. |
| `field` | any | no | — | Ecto field; derives id, name, value, and invalid state. |
| `has_description` | boolean | no | false | Point the control at a description with its own id. |
| `id` | string | no | — | — |
| `invalid` | boolean | no | false | Set aria-invalid and the error styling. |
| `name` | string | no | — | — |
| `placeholder` | string | no | — | Placeholder text. |
| `rest` | global | no | — | — |
| `type` | string | no | `text` | Native input type. |
| `value` | any | no | — | Initial value. |
<!-- basecoat:attrs:bc_input end -->
<!-- basecoat:attrs:bc_label begin -->

#### bc_label

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `for` | string | no | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_label end -->
<!-- basecoat:attrs:bc_textarea begin -->

#### bc_textarea

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `describedby` | string | no | — | Ids of elements describing the control. |
| `errors` | list | no | `[]…` | Error strings rendered by the helper path. |
| `field` | any | no | — | Ecto field; derives id, name, value, and invalid state. |
| `has_description` | boolean | no | false | Point the control at a description with its own id. |
| `id` | string | no | — | — |
| `invalid` | boolean | no | false | Set aria-invalid and the error styling. |
| `name` | string | no | — | — |
| `placeholder` | string | no | — | Placeholder text. |
| `rest` | global | no | — | — |
| `value` | any | no | — | Initial value. |
<!-- basecoat:attrs:bc_textarea end -->

### Fieldset

Groups related fields under a legend.

```heex
<.bc_fieldset legend="Notification preferences">
  <.bc_field>
    <.bc_field_label for="digest">Weekly digest</.bc_field_label>
    <.bc_native_select
      id="digest"
      name="digest"
      options={[
        %{value: "daily", label: "Daily"},
        %{value: "weekly", label: "Weekly"},
        %{value: "never", label: "Never"}
      ]}
    />
  </.bc_field>
</.bc_fieldset>
```

`as="div"` renders a `div role="group"` instead of a `<fieldset>`. `bc_field` is the row; `orientation="horizontal"` puts the label beside the control.

Attrs: `bc_fieldset` — `legend`, `as` (default `"fieldset"`), `class`; `bc_field` — `orientation` (horizontal), `class`; `bc_field_description`, `bc_field_error` — `id` (required), `class`.

Basecoat 1.4.3 styles a choice card only when a `<label>` directly wraps a `.field`: `<label><div class="field">…</div></label>`. A label that wraps only a checkbox, radio, or switch no longer receives card styling. The `bc_*` form wrappers render the `.field` layout themselves, so they are unaffected.

<!-- basecoat:attrs:bc_field begin -->

#### bc_field

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `orientation` | string | no | — | Put the label beside the control. |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_field end -->
<!-- basecoat:attrs:bc_fieldset begin -->

#### bc_fieldset

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `as` | string | no | `fieldset` | Root element; div renders a role=group wrapper. |
| `class` | string | no | — | — |
| `legend` | string | no | — | Legend text for the fieldset. |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_fieldset end -->

### Native select

A styled native `<select>`.

```heex
<.bc_native_select
  id="fruit"
  name="fruit"
  value="banana"
  options={[
    %{value: "apple", label: "Apple"},
    %{value: "banana", label: "Banana"},
    %{value: "cherry", label: "Cherry", disabled: true}
  ]}
/>

<.bc_native_select id="size" name="size">
  <option value="s">Small</option>
  <option value="m" selected>Medium</option>
  <option value="l">Large</option>
</.bc_native_select>
```

A real `<select>`: the browser owns the dropdown, so it needs no JavaScript and submits normally. Add `multiple` for multi-select. Use the `inner_block` slot when you need `<optgroup>` or custom options.

Attrs: `id`, `name`, `value`, `field`, `options`, `multiple`, `class`, `inner_block` slot.

<!-- basecoat:attrs:bc_native_select begin -->

#### bc_native_select

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `field` | any | no | — | Ecto field; derives id, name, value, and invalid state. |
| `id` | string | no | — | — |
| `multiple` | boolean | no | false | Allow more than one selection. |
| `name` | string | no | — | — |
| `options` | list | no | `[]…` | Flat list of value and label pairs. |
| `rest` | global | no | — | — |
| `value` | any | no | — | Currently selected value. |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | no | — |
<!-- basecoat:attrs:bc_native_select end -->

### Select

A custom select with a filterable listbox.

```heex
<.bc_select
  id="framework"
  name="framework"
  placeholder="Select a framework"
  value="remix"
  options={[
    %{value: "next", label: "Next.js"},
    %{value: "remix", label: "Remix"},
    %{
      label: "Others",
      options: [
        %{value: "astro", label: "Astro"},
        %{value: "svelte", label: "SvelteKit"}
      ]
    }
  ]}
/>
```

Multiple, JSON-encoded into the hidden input:

```heex
<.bc_select
  id="tags"
  name="tags"
  multiple
  value={["elixir", "phoenix"]}
  options={[
    %{value: "elixir", label: "Elixir"},
    %{value: "phoenix", label: "Phoenix"},
    %{value: "erlang", label: "Erlang"}
  ]}
/>
```

Read it back with `BasecoatPhoenix.Forms.decode_multi/1`.

Object format, where each selection carries its label:

```heex
<.bc_select
  id="owner"
  name="owner"
  format="object"
  options={[%{value: "ada", label: "Ada Lovelace"}, %{value: "grace", label: "Grace Hopper"}]}
/>
```

The listbox is Basecoat's, not a native `<select>`: the trigger gets `role="combobox"`, the highlighted option is exposed with `aria-activedescendant`, typing jumps to a match, and the value lives in a hidden input so the enclosing form still submits. A server-side `options` change refreshes the list.

Attrs: `id` (required), `name`, `field`, `options` (required), `value`, `multiple`, `format` (object), `placeholder`, `class`.

<!-- basecoat:attrs:bc_select begin -->

#### bc_select

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `field` | any | no | — | Ecto field; derives id, name, value, and invalid state. |
| `format` | string | no | — | Submit JSON objects with format: object. |
| `id` | string | yes | — | — |
| `multiple` | boolean | no | false | Allow more than one selection. |
| `name` | string | no | — | — |
| `options` | list | yes | — | Flat list or one level of groups. |
| `placeholder` | string | no | — | Text shown before a value is picked. |
| `rest` | global | no | — | — |
| `value` | any | no | — | Selected value; must match one of the options. |
<!-- basecoat:attrs:bc_select end -->

### Combobox

A text input with a filterable listbox.

```heex
<.bc_combobox
  id="assignee"
  name="assignee"
  placeholder="Assign to…"
  options={[
    %{value: "ada", label: "Ada Lovelace"},
    %{value: "grace", label: "Grace Hopper"}
  ]}
/>
```

Multi-select with a clear button and custom empty text:

```heex
<.bc_combobox
  id="labels"
  name="labels"
  multiple
  clear
  empty="No label matches."
  value={["bug"]}
  options={[
    %{value: "bug", label: "Bug"},
    %{value: "feature", label: "Feature"},
    %{value: "chore", label: "Chore"}
  ]}
/>
```

Same option shape and hidden-input encoding as `bc_select`, with a text input that filters the list as you type.

Attrs: `id` (required), `name`, `field`, `options`, `value`, `multiple`, `format` (object), `placeholder`, `clear`, `empty` (default `"No items found."`), `class`.

<!-- basecoat:attrs:bc_combobox begin -->

#### bc_combobox

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `clear` | boolean | no | false | Show a control that clears the selection. |
| `empty` | string | no | `No items found.` | Text shown when nothing matches the query. |
| `field` | any | no | — | Ecto field; derives id, name, value, and invalid state. |
| `format` | string | no | — | Submit JSON objects with format: object. |
| `id` | string | yes | — | — |
| `multiple` | boolean | no | false | Allow more than one selection. |
| `name` | string | no | — | — |
| `options` | list | no | `[]…` | Flat list or one level of groups. |
| `placeholder` | string | no | — | Input placeholder text. |
| `rest` | global | no | — | — |
| `value` | any | no | — | Selected value; must match one of the options. |
<!-- basecoat:attrs:bc_combobox end -->

### Calendar

A keyboard-accessible date grid built on Flatpickr.

```heex
<.bc_calendar id="trip" name="trip" class="rounded-lg border" />

<.bc_calendar id="archive" name="archive" month_selector="dropdown" locale="fr" />
```

A keyboard-accessible day grid built on Flatpickr. Requires Flatpickr and Basecoat's date-picker script; the installer vendors both with `mix basecoat.install --datepicker`. Without them the markup renders but no calendar initializes. `name` makes the hidden value input submit; selecting a day fires `input` and `change` on it, so the calendar behaves like any other field. `month_selector` is `static` (default) or `dropdown`; `locale` picks a Flatpickr locale. Options that need JavaScript — range mode, default dates, disabled dates — are set by calling `basecoat.calendar(root, options)` yourself.

Attrs: `id` (required), `name`, `value`, `locale`, `month_selector` (static, dropdown), `class`.

<!-- basecoat:attrs:bc_calendar begin -->

#### bc_calendar

> Requires `mix basecoat.install --datepicker`.

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `id` | string | yes | — | — |
| `locale` | string | no | — | Flatpickr locale code, for example en or de. |
| `month_selector` | string | no | — | Swap the month header for a select with dropdown. |
| `name` | string | no | — | Form field name; omit to render outside a form. |
| `rest` | global | no | — | — |
| `value` | string | no | — | Initial date as a string Flatpickr can parse. |
<!-- basecoat:attrs:bc_calendar end -->

### Date picker

A date or range chosen from a calendar in a popover.

```heex
<.bc_date_picker id="pick" name="pick" />

<.bc_date_picker id="basic" name="basic" label="Date" stay_open />

<.bc_date_picker id="range" name="range-start" end_name="range-end" label="Date range" />

<.bc_date_picker id="subscription" name="subscription" label="Subscription date" text format="F d, Y" />
```

A date or date range chosen from a calendar in a popover. Same Flatpickr requirement as `bc_calendar`. The hidden date input submits and validates like any other field; its initial `value` is the reset default. `label` renders the field layout with a labelled trigger and keeps the essential control full-width; `stay_open` keeps the popup open after a selection. `end_name` adds a second input in start/end order for a range and centers the popup; an unfinished range submits an empty end date. `format` is a Flatpickr format token shown on the trigger; `text` swaps the trigger for a text editor in an input group and requires `format`. Ids derive as `ID-value`, `ID-trigger`, and `ID-popup`.

Attrs: `bc_date_picker` — `id` (required), `name` (required), `value`, `end_name`, `end_value`, `label`, `placeholder` (default `"Pick a date"`), `format`, `text`, `text_value`, `stay_open`, `class`.

<!-- basecoat:attrs:bc_date_picker begin -->

#### bc_date_picker

> Requires `mix basecoat.install --datepicker`.

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `end_name` | string | no | — | Name of the second field for a range. |
| `end_value` | string | no | — | Initial end date for a range. |
| `format` | string | no | — | Flatpickr date format for the displayed value. |
| `id` | string | yes | — | — |
| `label` | string | no | — | Accessible name for the trigger. |
| `name` | string | yes | — | — |
| `placeholder` | string | no | `Pick a date` | Text shown before a date is picked. |
| `rest` | global | no | — | — |
| `stay_open` | boolean | no | false | Keep the popup open after picking a date. |
| `text` | boolean | no | false | Render a plain text input instead of a calendar trigger. |
| `text_value` | string | no | — | Value used by the text input form. |
| `value` | string | no | — | Initial date; see bc_calendar for the accepted format. |
<!-- basecoat:attrs:bc_date_picker end -->

### Checkbox

A checkbox with its field wrapper.

```heex
<.bc_checkbox id="terms" name="terms">Accept the terms</.bc_checkbox>

<.bc_checkbox id="news" name="news" description="One email per week.">
  Product news
</.bc_checkbox>

<.bc_checkbox id="locked" name="locked" checked disabled>
  Locked
</.bc_checkbox>
```

`description` renders helper text under the label. The slot is the label text; the wrapper is Basecoat's field layout.

Attrs: `id`, `name`, `value`, `checked`, `disabled`, `description`, `field`, `class`.

<!-- basecoat:attrs:bc_checkbox begin -->

#### bc_checkbox

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `checked` | boolean | no | false | — |
| `class` | string | no | — | — |
| `description` | string | no | — | Helper text under the label, wired with aria-describedby. |
| `disabled` | boolean | no | false | — |
| `field` | any | no | — | Ecto field; derives id, name, value, and invalid state. |
| `id` | string | no | — | — |
| `name` | string | no | — | — |
| `rest` | global | no | — | — |
| `value` | any | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_checkbox end -->

### Radio group

A group of mutually exclusive options.

```heex
<.bc_radio_group label="Plan">
  <.bc_radio_group_item id="plan-free" name="plan" value="free" checked>
    Free
  </.bc_radio_group_item>
  <.bc_radio_group_item id="plan-pro" name="plan" value="pro">
    Pro
  </.bc_radio_group_item>
  <.bc_radio_group_item id="plan-team" name="plan" value="team" disabled>
    Team
  </.bc_radio_group_item>
</.bc_radio_group>
```

`label` on the group becomes its accessible name. Items sharing a `name` form one group; the browser enforces the single choice.

Attrs: `bc_radio_group` — `label`, `class`; `bc_radio_group_item` — `id` (required), `name` (required), `value` (required), `checked`, `disabled`, `field`, `class`.

<!-- basecoat:attrs:bc_radio_group begin -->

#### bc_radio_group

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `label` | string | no | — | Legend for the group. |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_radio_group end -->
<!-- basecoat:attrs:bc_radio_group_item begin -->

#### bc_radio_group_item

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `checked` | boolean | no | false | This radio is the selected one. |
| `class` | string | no | — | — |
| `disabled` | boolean | no | false | — |
| `field` | any | no | — | Ecto field; derives id, name, value, and invalid state. |
| `id` | string | yes | — | — |
| `name` | string | yes | — | — |
| `rest` | global | no | — | — |
| `value` | string | yes | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_radio_group_item end -->

### Switch

A native checkbox with `role="switch"`.

```heex
<.bc_switch id="airplane" name="airplane">Airplane mode</.bc_switch>
<.bc_switch id="wifi" name="wifi" checked>Wi-Fi</.bc_switch>
<.bc_switch id="locked" name="locked" checked disabled>Locked</.bc_switch>
```

A native checkbox with `role="switch"`: it submits like a checkbox and keeps native keyboard behavior.

Attrs: `id`, `name`, `value`, `checked`, `disabled`, `field`, `class`.

<!-- basecoat:attrs:bc_switch begin -->

#### bc_switch

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `checked` | boolean | no | false | This switch is on. |
| `class` | string | no | — | — |
| `disabled` | boolean | no | false | — |
| `field` | any | no | — | Ecto field; derives id, name, value, and invalid state. |
| `id` | string | no | — | — |
| `name` | string | no | — | — |
| `rest` | global | no | — | — |
| `value` | any | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_switch end -->

### Toggle

A native checkbox or radio styled as a button.

```heex
<.bc_toggle name="bold" value="bold">Bold</.bc_toggle>
<.bc_toggle name="italic" value="italic" checked variant="outline">Italic</.bc_toggle>
<.bc_toggle name="strike" value="strike" variant="ghost" size="sm">Strike</.bc_toggle>
<.bc_toggle type="radio" name="align" value="left" checked>Left</.bc_toggle>
```

A checkbox or radio inside a `.btn` label. `variant` is `ghost` or `outline`; omit it for the primary style. `size` takes the button sizes. `type="radio"` gives single-choice behavior inside a form.

Attrs: `id`, `name`, `value`, `type` (checkbox, radio; default checkbox), `checked`, `disabled`, `variant` (ghost, outline), `size` (xs, sm, default, lg, icon, icon-xs, icon-sm, icon-lg), `field`, `class`.

<!-- basecoat:attrs:bc_toggle begin -->

#### bc_toggle

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `checked` | boolean | no | false | This toggle is on. |
| `class` | string | no | — | — |
| `disabled` | boolean | no | false | — |
| `field` | any | no | — | — |
| `id` | string | no | — | — |
| `name` | string | no | — | — |
| `rest` | global | no | — | — |
| `size` | string | no | — | Toggle size. |
| `type` | string | no | `checkbox` | Native input type; radio submits one value per group. |
| `value` | any | no | — | — |
| `variant` | string | no | — | Upstream toggle style. |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_toggle end -->

### Toggle group

A group of toggles. `single` renders radios so one value is submitted.

```heex
<.bc_toggle_group
  legend="Alignment"
  name="align"
  single
  value="left"
  variant="outline"
  size="sm"
  options={[
    %{value: "left", label: "Left"},
    %{value: "center", label: "Center"},
    %{value: "right", label: "Right"}
  ]}
/>
```

`single` renders radios, otherwise checkboxes. Custom items:

```heex
<.bc_toggle_group legend="Formatting">
  <.bc_toggle_group_item name="format" value="bold" checked>
    <.bc_kbd>B</.bc_kbd>
  </.bc_toggle_group_item>
  <.bc_toggle_group_item name="format" value="italic">
    <.bc_kbd>I</.bc_kbd>
  </.bc_toggle_group_item>
</.bc_toggle_group>
```

Attrs: `bc_toggle_group` — `legend` (required), `name`, `options`, `value`, `single`, `variant` (default outline), `size` (xs, sm, default, lg), `inner_block` slot; `bc_toggle_group_item` — `name` (required), `value` (required), `type` (checkbox, radio; default checkbox), `checked`, `disabled`, `variant` (default outline), `size`, `class`.

<!-- basecoat:attrs:bc_toggle_group begin -->

#### bc_toggle_group

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `legend` | string | yes | — | Legend for the group. |
| `name` | string | no | — | — |
| `options` | list | no | `[]…` | Flat list or one level of groups. |
| `rest` | global | no | — | — |
| `single` | boolean | no | false | Render radios so only one value is submitted. |
| `size` | string | no | — | — |
| `value` | any | no | — | Submitted value for the group. |
| `variant` | string | no | `outline` | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | no | — |
<!-- basecoat:attrs:bc_toggle_group end -->
<!-- basecoat:attrs:bc_toggle_group_item begin -->

#### bc_toggle_group_item

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `checked` | boolean | no | false | — |
| `class` | string | no | — | — |
| `disabled` | boolean | no | false | — |
| `name` | string | yes | — | — |
| `rest` | global | no | — | — |
| `size` | string | no | — | — |
| `type` | string | no | `checkbox` | — |
| `value` | string | yes | — | Submitted value for the group. |
| `variant` | string | no | `outline` | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_toggle_group_item end -->

### Slider

A native range input.

```heex
<.bc_slider id="volume" name="volume" value={30} min={0} max={100} step={5} />
```

A native range input. The filled track is rendered from `value`, and Basecoat's controller keeps it in sync while the user drags. `step` defaults to the browser's.

Attrs: `id` (required), `name`, `field`, `min` (default 0), `max` (default 100), `step`, `value`, `class`.

<!-- basecoat:attrs:bc_slider begin -->

#### bc_slider

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `field` | any | no | — | Ecto field; derives id, name, value, and invalid state. |
| `id` | string | yes | — | — |
| `max` | any | no | 100 | Largest value. |
| `min` | any | no | 0 | Smallest value. |
| `name` | string | no | — | — |
| `rest` | global | no | — | — |
| `step` | any | no | — | Increment between values. |
| `value` | any | no | — | Current value. |
<!-- basecoat:attrs:bc_slider end -->

### Input group

An input with addons and actions attached to it.

```heex
<.bc_input_group>
  <.bc_input_group_addon>https://</.bc_input_group_addon>
  <.bc_input id="site" name="site" placeholder="example.com" />
  <.bc_input_group_button label="Copy" phx-click="copy">.com</.bc_input_group_button>
</.bc_input_group>
```

Vertical layout, and an addon aligned to the block edges:

```heex
<.bc_input_group orientation="vertical">
  <.bc_input_group_addon align="block-start">Amount</.bc_input_group_addon>
  <.bc_input id="amount" name="amount" type="number" />
</.bc_input_group>
```

`bc_input_group_button` renders a `<button>` by default; `as="div"` renders a `role="group"` wrapper for several controls. `label` becomes its `aria-label`.

Attrs: `bc_input_group` — `orientation` (vertical), `class`; `bc_input_group_addon` — `align` (start, end, block-start, block-end, inline-start, inline-end), `class`; `bc_input_group_button` — `as` (default `"button"`), `type` (default `"button"`), `label`, `align`, `class`.

<!-- basecoat:attrs:bc_input_group begin -->

#### bc_input_group

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `orientation` | string | no | — | Stack the controls vertically. |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_input_group end -->
<!-- basecoat:attrs:bc_input_group_addon begin -->

#### bc_input_group_addon

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `align` | string | no | — | Inline edge the addon sticks to. |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_input_group_addon end -->
<!-- basecoat:attrs:bc_input_group_button begin -->

#### bc_input_group_button

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `align` | string | no | — | Inline edge the addon sticks to. |
| `as` | string | no | `button` | Div renders a role=group wrapper for several controls. |
| `label` | string | no | — | Accessible name for the button. |
| `rest` | global | no | — | — |
| `type` | string | no | `button` | Native button type. |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_input_group_button end -->

### Input OTP

A one-time-code input with one slot per character.

```heex
<.bc_input_otp id="code" name="code" length={6} />
<.bc_input_otp id="pin" name="pin" length={4} label="PIN" pattern="[0-9]*" />
```

A one-time-code input with one slot per character. `filter` adds Basecoat's filter, which enforces `pattern` while typing and pasting, so use a partial-friendly pattern such as `[0-9]+`. `pattern` also sets the native input pattern. It carries `phx-update="ignore"` because Basecoat writes into the slot spans, so render it once and let the client own the digits. The real input still submits.

Attrs: `id` (required), `name`, `field`, `length` (default 6), `value`, `filter`, `pattern`, `label` (default `"Verification code"`), `disabled`, `class`.

<!-- basecoat:attrs:bc_input_otp begin -->

#### bc_input_otp

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `disabled` | boolean | no | false | — |
| `field` | any | no | — | Ecto field; derives id, name, and value. |
| `filter` | boolean | no | false | Reject characters outside pattern while typing. |
| `id` | string | yes | — | — |
| `label` | string | no | `Verification code` | Accessible name for the input. |
| `length` | integer | no | 6 | Number of character slots. |
| `name` | string | no | — | — |
| `pattern` | string | no | — | Allowed characters; required for filter. |
| `rest` | global | no | — | — |
| `value` | any | no | — | Initial code. |
<!-- basecoat:attrs:bc_input_otp end -->

### Ecto changeset fields

Bind a control to a changeset with `field`.

Every form control accepts `field` (a `Phoenix.HTML.FormField`) and derives id,
name, value, and error state:

```heex
<.bc_field>
  <.bc_field_label for={@form[:email].id}>Email</.bc_field_label>
  <.bc_input field={@form[:email]} />
  <.bc_field_error :for={error <- @form[:email].errors} id={@form[:email].id}>
    {translate_error(error)}
  </.bc_field_error>
</.bc_field>

<.bc_select
  id={@form[:plan].id}
  field={@form[:plan]}
  options={[%{value: "free", label: "Free"}, %{value: "pro", label: "Pro"}]}
/>
```

`bc_input` and `bc_textarea` also take `errors` directly. `bc_checkbox`,
`bc_switch`, `bc_toggle`, `bc_radio_group_item`, `bc_slider`, `bc_input_otp`,
`bc_native_select`, `bc_select`, and `bc_combobox` accept `field` too.

## Questionnaire

A native form with one fieldset per question.

```heex
<.bc_questionnaire action="/survey" method="post">
  <.bc_questionnaire_question legend="What should we review?">
    <.bc_questionnaire_choice type="radio" name="review" value="code" checked>
      Code
      <:shortcut>1</:shortcut>
    </.bc_questionnaire_choice>
    <.bc_questionnaire_choice type="radio" name="review" value="docs">
      Documentation
    </.bc_questionnaire_choice>
  </.bc_questionnaire_question>
  <.bc_questionnaire_footer>
    <.bc_button type="submit" class="ms-auto">Submit</.bc_button>
  </.bc_questionnaire_footer>
</.bc_questionnaire>
```

A native form with one `<fieldset>` and `<legend>` per question. Choices are labels wrapping the control, a `<span>`, and an optional shortcut `<kbd>`. Step navigation, validation, and keyboard shortcuts belong to the app; `method` defaults to `"post"`.

Attrs: `bc_questionnaire` — `action`, `method` (default `"post"`), `class`; `bc_questionnaire_question` — `legend` (required), `class`; `bc_questionnaire_choice` — `type` (default `"radio"`), `name` (required), `value` (required), `checked`, `disabled`, `required`, `shortcut` slot, `class`; `bc_questionnaire_footer` — `class`.

---

<!-- basecoat:attrs:bc_questionnaire begin -->

#### bc_questionnaire

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `action` | string | no | — | — |
| `class` | string | no | — | — |
| `method` | string | no | `post` | Native form method. |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_questionnaire end -->
<!-- basecoat:attrs:bc_questionnaire_choice begin -->

#### bc_questionnaire_choice

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `checked` | boolean | no | false | — |
| `class` | string | no | — | — |
| `disabled` | boolean | no | false | — |
| `name` | string | yes | — | — |
| `required` | boolean | no | false | Mark the control required. |
| `rest` | global | no | — | — |
| `type` | string | no | `radio` | Native input type for the choice. |
| `value` | any | yes | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
| `shortcut` | no | Keyboard hint rendered in a kbd. |
<!-- basecoat:attrs:bc_questionnaire_choice end -->
<!-- basecoat:attrs:bc_questionnaire_footer begin -->

#### bc_questionnaire_footer

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_questionnaire_footer end -->
<!-- basecoat:attrs:bc_questionnaire_question begin -->

#### bc_questionnaire_question

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `legend` | string | yes | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_questionnaire_question end -->

## Messaging

### Bubble

A chat bubble. `align="end"` is for outgoing messages.

```heex
<.bc_bubble_group>
  <.bc_bubble>Hey, is the build green?</.bc_bubble>
  <.bc_bubble variant="muted" align="start">All green.</.bc_bubble>
  <.bc_bubble variant="outline" align="start">Outline</.bc_bubble>
  <.bc_bubble variant="secondary" align="end">Secondary</.bc_bubble>
  <.bc_bubble variant="tinted" align="end">Tinted</.bc_bubble>
  <.bc_bubble variant="ghost">Ghost</.bc_bubble>
  <.bc_bubble variant="destructive" align="end">Failed</.bc_bubble>
</.bc_bubble_group>
```

Omit `variant` for the primary style. `align="end"` marks an outgoing message. `bc_bubble_group` is a column flex layout so bubbles can align.

With reactions:

```heex
<.bc_bubble variant="muted" align="start">
  Nice work!
  <:reactions label="2 reactions" side="top" align="end">🎉 2</:reactions>
</.bc_bubble>
```

Attrs: `bc_bubble` — `variant` (secondary, muted, tinted, outline, ghost, destructive; default primary), `align` (start, end), `class`, `reactions` slot (`label`, `side`, `align`); `bc_bubble_group` — `as` (default `"div"`), `label`, `class`.

<!-- basecoat:attrs:bc_bubble begin -->

#### bc_bubble

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `align` | string | no | — | Row alignment; use end for outgoing messages. |
| `class` | string | no | — | — |
| `rest` | global | no | — | — |
| `variant` | string | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
| `reactions` | no | — |
<!-- basecoat:attrs:bc_bubble end -->
<!-- basecoat:attrs:bc_bubble_chart begin -->

#### bc_bubble_chart

> Requires `mix basecoat.install --chart`.

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `chart_data` | map | no | — | complete Chart.js data object |
| `data` | any | no | — | Rows to chart; encoded into data-chart-data. |
| `id` | string | yes | — | — |
| `label_key` | string | no | — | Row key Basecoat reads as the axis label. |
| `legend` | boolean | no | — | Show the chart legend. |
| `options` | map | no | — | raw Chart.js options |
| `rest` | global | no | — | — |
| `series` | any | no | — | Per-series options; encoded into data-chart-series. |
| `tooltip` | boolean | no | — | Enable chart tooltips. |
<!-- basecoat:attrs:bc_bubble_chart end -->
<!-- basecoat:attrs:bc_bubble_group begin -->

#### bc_bubble_group

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `as` | string | no | `div` | — |
| `class` | string | no | — | — |
| `label` | string | no | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_bubble_group end -->

### Message

One conversation turn. Compose the avatar, sender, and bubble yourself.

```heex
<.bc_message_group label="Conversation">
  <.bc_message>
    <.bc_avatar><.bc_avatar_fallback>AL</.bc_avatar_fallback></.bc_avatar>
    <.bc_bubble>Ship it.</.bc_bubble>
  </.bc_message>
  <.bc_message align="end">
    <.bc_bubble>Shipped.</.bc_bubble>
  </.bc_message>
</.bc_message_group>
```

One conversation turn per message. The caller composes the avatar, sender, and bubble inside the slot; the component only supplies the row. `bc_message` renders `<li>` by default and `bc_message_group` renders a labelled list.

Attrs: `bc_message` — `as` (default `"li"`), `align` (start, end), `class`; `bc_message_group` — `label`, `class`.

<!-- basecoat:attrs:bc_message begin -->

#### bc_message

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `align` | string | no | — | Row alignment; use end for outgoing messages. |
| `as` | string | no | `li` | Row element; div renders a standalone message. |
| `class` | string | no | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_message end -->
<!-- basecoat:attrs:bc_message_group begin -->

#### bc_message_group

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `label` | string | no | — | Accessible name for the group. |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_message_group end -->

### Message scroller

A focusable, height-constrained conversation log.

```heex
<.bc_message_scroller label="Messages" class="h-96">
  <.bc_message_group label="Conversation">
    <.bc_message>
      <.bc_avatar><.bc_avatar_fallback>AL</.bc_avatar_fallback></.bc_avatar>
      <.bc_bubble>Ship it.</.bc_bubble>
    </.bc_message>
  </.bc_message_group>
</.bc_message_scroller>
```

A height-constrained `role="log"` region with `tabindex="0"`. The app decides when to follow streamed replies or load older messages; scroll only when the reader is already at the bottom.

Attrs: `label` (required), `class`.

For generic content, see [Scroll area](#scroll-area).

<!-- basecoat:attrs:bc_message_scroller begin -->

#### bc_message_scroller

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `label` | string | yes | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_message_scroller end -->

### Marker

An inline note, status, or labeled separator.

```heex
<.bc_marker>Today</.bc_marker>
<.bc_marker role="status">Online</.bc_marker>
<.bc_marker shimmer role="status">Thinking…</.bc_marker>
<.bc_marker variant="border">Draft</.bc_marker>
<.bc_marker variant="separator">Yesterday</.bc_marker>
```

`separator` draws rules on both sides; `border` frames the marker. `shimmer` animates the text while a status is pending, and falls back to static text with reduced motion or without relative-color support. Add `role="status"` when the text updates on its own, and use a real `<a>` or `<button>` for actions.

Attrs: `variant` (separator, border), `shimmer`, `icon` slot, `class`.

<!-- basecoat:attrs:bc_marker begin -->

#### bc_marker

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `rest` | global | no | — | — |
| `shimmer` | boolean | no | false | Animate the text while the work is pending. |
| `variant` | string | no | — | Separator draws rules; border draws a row border. |

| Slot | Required | Notes |
| --- | --- | --- |
| `icon` | no | Decorative SVG before the text. |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_marker end -->

### Attachment

A file or image card.

```heex
<.bc_attachment>
  <.bc_attachment_media>
    <.bc_avatar><.bc_avatar_fallback>PDF</.bc_avatar_fallback></.bc_avatar>
  </.bc_attachment_media>
  <.bc_attachment_content>
    <.bc_attachment_title>invoice.pdf</.bc_attachment_title>
    <.bc_attachment_description>128 KB</.bc_attachment_description>
  </.bc_attachment_content>
  <.bc_attachment_actions>
    <.bc_button variant="ghost" size="icon-sm" aria-label="Remove">×</.bc_button>
  </.bc_attachment_actions>
</.bc_attachment>
```

Vertical, uploading, and in a list:

```heex
<.bc_attachment orientation="vertical" state="uploading">
  <.bc_attachment_media>
    <img src="/images/cover.png" alt="" />
  </.bc_attachment_media>
  <.bc_attachment_content>
    <.bc_attachment_title>cover.png</.bc_attachment_title>
    <.bc_attachment_description>Uploading…</.bc_attachment_description>
  </.bc_attachment_content>
</.bc_attachment>

<.bc_attachment as="li" state="error" data-size="sm">
  <.bc_attachment_content>
    <.bc_attachment_title>broken.zip</.bc_attachment_title>
    <.bc_attachment_description>Upload failed.</.bc_attachment_description>
  </.bc_attachment_content>
</.bc_attachment>
```

Children go in upstream order: media, content, an optional full-card `<a>` or `<button>`, then actions. `state` is `idle`, `uploading`, `processing`, or `error`; `data-size="sm"` or `"xs"` passes through `{@rest}`.

Attrs: `as` (default `"div"`), `orientation` (vertical), `state` (idle, uploading, processing, error), `class`. The media, content, title, description, and actions helpers take `class`.

<!-- basecoat:attrs:bc_attachment begin -->

#### bc_attachment

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `as` | string | no | `div` | Root element; li renders a list item. |
| `class` | string | no | — | — |
| `orientation` | string | no | — | Stack the thumbnail above the label. |
| `rest` | global | no | — | — |
| `state` | string | no | — | Upload or processing state shown in the card. |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_attachment end -->
<!-- basecoat:attrs:bc_attachment_actions begin -->

#### bc_attachment_actions

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_attachment_actions end -->
<!-- basecoat:attrs:bc_attachment_content begin -->

#### bc_attachment_content

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_attachment_content end -->
<!-- basecoat:attrs:bc_attachment_description begin -->

#### bc_attachment_description

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_attachment_description end -->
<!-- basecoat:attrs:bc_attachment_media begin -->

#### bc_attachment_media

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_attachment_media end -->
<!-- basecoat:attrs:bc_attachment_title begin -->

#### bc_attachment_title

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_attachment_title end -->

### Trace

The steps in an agent turn.

```heex
<.bc_trace label="Agent steps">
  <.bc_trace_item details open>
    <.bc_trace_line meta="1.2s">Searched the docs</.bc_trace_line>
    <.bc_trace_detail>Found 3 relevant pages.</.bc_trace_detail>
  </.bc_trace_item>
  <.bc_trace_item>
    <.bc_trace_line>Wrote the summary</.bc_trace_line>
  </.bc_trace_item>
  <.bc_trace_item>
    <.bc_trace_line href="/runs/42" meta="view">Open run</.bc_trace_line>
  </.bc_trace_item>
</.bc_trace>
```

One line per item. `details` makes the line a `<summary>` with the detail slot
below it; otherwise the line is static, a paragraph (`as="p"`), or a link
(`href`). `meta` renders right-aligned small text, and the `:icon` slot puts an
icon before the text.

Attrs: `bc_trace` — `label`, `class`; `bc_trace_item` — `details`, `open`, `class`; `bc_trace_line` — `as`, `href`, `meta`, `class`, `icon` slot; `bc_trace_detail` — `class`.

<!-- basecoat:attrs:bc_trace begin -->

#### bc_trace

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `class` | string | no | — | — |
| `label` | string | no | — | — |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_trace end -->
<!-- basecoat:attrs:bc_trace_detail begin -->

#### bc_trace_detail

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_trace_detail end -->
<!-- basecoat:attrs:bc_trace_item begin -->

#### bc_trace_item

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `details` | boolean | no | false | The line is a summary that expands. |
| `open` | boolean | no | false | Start the item expanded. |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_trace_item end -->
<!-- basecoat:attrs:bc_trace_line begin -->

#### bc_trace_line

| Attr | Type | Required | Default | Notes |
| --- | --- | --- | --- | --- |
| `as` | string | no | — | Tag for the line. |
| `class` | string | no | — | — |
| `href` | string | no | — | — |
| `meta` | string | no | — | Text shown after the line. |
| `rest` | global | no | — | — |

| Slot | Required | Notes |
| --- | --- | --- |
| `icon` | no | Decorative SVG before the line. |
| `inner_block` | yes | — |
<!-- basecoat:attrs:bc_trace_line end -->

## Utilities

Basecoat ships CSS utilities alongside its components. Add the class directly;
there is no `bc_*` wrapper.

- **`scrollbar`** and **`scrollbar-thin`** style the native scrollbar. Tune
  them with `--scrollbar-width`, `--scrollbar-sm-width`, `--scrollbar-thumb`,
  `--scrollbar-track`, and `--scrollbar-radius`.
- **`scroll-fade`** fades the top and bottom edges of a scrolling viewport;
  **`scroll-fade-x`** fades the inline edges and follows RTL.
- **`shimmer`** animates pending text. Tune it with `--shimmer-duration`,
  `--shimmer-angle`, `--shimmer-spread`, and `--shimmer-color`. It stops under
  reduced motion and forced colors.
- **`transition-details`** animates a native `<details>` open and close.

```heex
<div class="scrollbar scroll-fade max-h-64 overflow-y-auto" role="region" tabindex="0">
  …
</div>

<div class="scrollbar scrollbar-thin scroll-fade-x overflow-x-auto">
  …
</div>

<span class="shimmer" role="status">Thinking…</span>

<details class="transition-details rounded-lg border p-4">
  <summary>Build output</summary>
  <p class="pt-3 text-sm text-muted-foreground">Compiled 24 modules. All tests passed.</p>
</details>
```

## Patterns without components

These upstream pages are attributes and utilities, not components. Use them
directly in your markup:

- **Direction** — set `dir="rtl"` on a wrapper; icons marked `data-rtl-flip`
  mirror and logical utilities follow the writing direction.
- **Aspect ratio** — `<div class="aspect-video">…</div>` (also
  `aspect-square`, or an arbitrary `aspect-[9/16]`).
- **Data table** — compose `bc_table_*` with your own sorting and paging.
- **Tooltip** — `<button data-tooltip="Copy" data-side="bottom">…</button>`.
  It shows on hover and on keyboard focus. `data-side` defaults to `top`; use
  `top`, `right`, `bottom`, `left`, `inline-start`, or `inline-end`, with
  optional `data-align="start|center|end"`.
