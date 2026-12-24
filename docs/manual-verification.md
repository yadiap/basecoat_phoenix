# Manual verification

Browser checks for behavior that unit tests cannot prove. Run each check in a
Phoenix 1.8 app that has `mix basecoat.install --replace-ui` applied; the
installer already wires `priv/basecoat/basecoat_live.js` through
`BasecoatHooks` in `assets/js/app.js`.

## Setup

1. Add `{:basecoat_phoenix, path: "..."}`.
2. Run `mix basecoat.install --replace-ui`.
3. In `html_helpers`, add `use BasecoatPhoenix.Components`.
4. Start `mix phx.server`.

## Button

- Render `<.bc_button>Save</.bc_button>`; confirm Basecoat's primary styling.
- `variant="outline"` and `size="sm"` change the look; no `data-variant` or
  `data-size` appears for the defaults.
- `href="/x"` renders an `<a>` and still navigates.
- A button with `phx-click` fires and receives the click.

## Card

- Render a card with header, title, description, action, content, and footer.
- Confirm spacing and borders match the upstream card example.
- An unrelated LiveView assign update does not change the card layout.

## Dialog

- Click `bc_dialog_trigger`; the dialog opens modally (page scroll blocked,
  backdrop visible).
- Click the backdrop; the dialog closes.
- Click the close button; the dialog closes.
- Press Escape; the dialog closes.
- Open the dialog, then trigger an unrelated LiveView update (`phx-click` that
  changes another assign). The dialog stays open and the page content is still
  inert.
- Render `open` initially; it opens modally on mount, not as a bare attribute.
- Server-side close with `JS.dispatch("basecoat:close-dialog", to: "#id")`
  works.

## Select

- Click the trigger; the listbox opens and is positioned under it.
- Click an option; the trigger label updates, the option is marked
  `aria-selected`, and the hidden input carries the value.
- Submit the enclosing form; `phx-change`/`phx-submit` receive the value.
- With `multiple`, select two options; the hidden input is a JSON array and
  `BasecoatPhoenix.Forms.decode_multi/1` decodes it.
- With `format="object"`, the hidden input holds JSON objects with
  `value` and `label`.
- Open the listbox, then trigger an unrelated LiveView update. The listbox stays
  open and the selection is preserved.
- With dynamic server options, update the options assign; the refreshed listbox
  shows the new options.
- With the list open, type a letter; the highlight jumps to the first option
  that starts with it, and typing more letters narrows the match. Repeating one
  letter cycles through the options that start with it.
- The open trigger has `role="combobox"` and `aria-activedescendant` pointing at
  the highlighted option's id, even when the markup gives options no ids.
- The highlighted option uses the accent color, not the muted color.

## Button group

- Wrap two outline buttons in `<.bc_button_group label="Actions">`.
- Confirm the buttons share one visual group with joined borders.
- `aria-label` is present when `label` is set and absent otherwise.

## Badge

- Render each variant: default, secondary, destructive, outline, ghost.
- Confirm the default omits `data-variant` and each other variant matches its
  Basecoat style.
- An inline icon with `data-icon="inline-start"` gets icon-aware spacing.

## Avatar

- Render an avatar with `<.bc_avatar_image>` and `<.bc_avatar_fallback>`.
- With a valid image URL, the image covers the fallback; with a broken URL, the
  fallback initials show.
- `size="sm"` and `size="lg"` resize the avatar.
- `bc_avatar_badge` sits in the block-end inline-end corner.
- `bc_avatar_group` overlaps its children.

## Kbd

- `bc_kbd` renders the key style; a class such as `translate-x-0.5` applies.

## Separator

- `bc_separator` renders a horizontal rule.
- `orientation="vertical"` fills the height of its flex row.
- `decorative` renders `role="none"`, so assistive tech skips it.

## Skeleton

- `bc_skeleton class="h-4 w-full"` renders a shimmering placeholder.
- The class carries all sizing; the component adds no size of its own.

## Spinner

- `bc_spinner` spins.
- `class="size-3"` (or another `size-*`) resizes it.
- Inside a button, icon-aware spacing applies.

## Progress

- `value={13}` renders a 13% fill.
- Values above `max` clamp to 100%; negative values clamp to 0%.
- A third of the way renders `33.3%`.
- `aria-valuenow`, `aria-valuemin`, `aria-valuemax`, and the label wiring are
  present for assistive tech.

## Input, textarea, native select, label

- `bc_input` and `bc_textarea` take Basecoat's input styling; `class` merges
  with the base class.
- Submitting the enclosing form sends the `name`/`value` pair.
- With `field={@form[:name]}`, the id, name, and value come from the field, and
  a field error adds `aria-invalid="true"` plus `aria-describedby="<id>-error"`.
- `bc_native_select` renders native `<option>` children; the current value is
  preselected and a disabled option cannot be chosen.
- `bc_label` matches upstream and `for=` focuses its control.

## Field, fieldset

- `bc_fieldset` renders a real `<fieldset>` with a `<legend>`;
  `as="div"` renders `<div role="group">` instead.
- `bc_field` lays out a label, control, description, and error with the
  upstream spacing.
- `bc_field_description` and `bc_field_error` produce `id="<id>-description"`
  and `id="<id>-error"`; the error is announced as `role="alert"`.

## Checkbox, radio group, switch, toggle, toggle group

- `bc_checkbox` toggles on label click; `description` moves the label into a
  `<section>` with helper text and wires `aria-describedby`.
- `bc_radio_group_item` shows only one selected radio per `name`.
- `bc_switch` renders a native checkbox with `role="switch"`; the knob animates.
- `bc_toggle` renders a button-styled label whose native input still submits.
- `bc_toggle_group` submits every checked value; `single: true` renders radios
  so only one value is submitted.
- Keyboard: Tab reaches each control, Space toggles it, arrow keys move within
  a radio group.

## Questionnaire

- The root is a native `<form>` with one `<fieldset>` and `<legend>` per
  question and a `<footer>` for actions.
- Each choice is a `<label>` with the input, a `<span>`, and an optional
  `<kbd>` shortcut; the whole row is clickable.
- Submit with JavaScript disabled; the named control still posts.
- If the app adds step navigation, advancing keeps focus inside the new
  question and keyboard shortcuts do not fire while typing in freeform answers.

## Input group

- `bc_input_group` renders a borderless input inside the group shell.
- `data-align="start|end"` addons sit on the correct side and flip under RTL.
- `bc_input_group_button as="group"` renders `<div role="group">` for several
  related actions.

## Input OTP

- Typing fills the slot spans one character at a time and the caret follows.
- Backspace and paste behave; a paste longer than `length` truncates.
- With `filter`, a paste containing a disallowed character is rejected
  (requires `pattern`).
- The real input still submits its `value` with the form.
- An unrelated LiveView patch leaves the typed code and slots intact
  (`phx-update="ignore"`).

## Slider

- Dragging the thumb updates the filled track.
- A server-side value change (for example a `phx-click` that raises the value)
  repaints the fill without a page reload.
- `min`/`max`/`step` behave natively; a zero-width range renders an empty fill.

## Combobox

- Typing filters the listbox; the empty state uses `data-empty`.
- Clicking an option sets the hidden input and the visible label.
- With `multiple`, the hidden input is a JSON array; with
  `format="object"`, JSON objects with `value` and `label`.
- With `clear`, the clear button empties the selection and the chevron button
  opens the listbox.
- Grouped options show a heading per group.
- An unrelated LiveView patch keeps the open listbox and the filter text.

## Item

- `bc_item` renders a display row; `href` makes the whole row a link.
- Media, content, actions, header, and footer land in the upstream slots.
- `variant` (`outline`, `muted`) and `size` (`sm`, `xs`) change the look.
- `bc_item_group` stacks related items.

## Empty

- `bc_empty` renders the centered empty state with media, title, and
  description.
- An icon-only figure is styled automatically.
- `bc_empty_content` or `bc_empty_footer` holds the actions.

## Scroll Area

- Give the viewport a height and `overflow-y-auto`; the scrollbar picks up
  Basecoat tokens.
- `thin` uses the compact scrollbar width.
- Tab focuses the viewport; arrow keys, Page Down, and End scroll it.
- Add `scroll-fade`; the top and bottom edges fade as the content scrolls.

## Collapsible

- Clicking the summary expands and collapses the content.
- Keyboard: Tab reaches the summary, Enter and Space toggle it.
- The open state survives an unrelated LiveView patch, because the browser
  owns `<details>`.

## Accordion

- The first item starts open when `open` is set.
- Opening one item closes the others unless `multiple` is set.
- The chevron rotates on open.
- `disabled` renders `aria-disabled="true"`; Basecoat blocks the toggle.
- The open item stays open across an unrelated LiveView patch.

## Sidebar

- `bc_sidebar_trigger` opens and closes the sidebar it names.
- `side="left"` and `side="right"` place it physically; `data-breakpoint`
  sets the mobile breakpoint.
- `initial_open: "false"` starts it closed on desktop;
  `initial_mobile_open: "true"` starts it open on mobile.
- Clicking a link inside the mobile sidebar closes it unless the control
  carries `data-keep-mobile-sidebar-open`.
- `bc_sidebar_menu_sub` opens and closes natively.
- `active` marks the current item; `data-active="true"` styles it.
- The open state survives an unrelated LiveView patch.
- Sidebar header, brand link, and footer markup survive an unrelated LiveView
  patch; duplicate siblings without ids do not swap attributes.

## Alert

- The icon, title, description, and actions render as direct children in the
  upstream order.
- `variant="destructive"` recolors the alert.
- Actions land in a `<footer>` pinned to the inline end.

## Bubble

- The bubble sizes to its content, up to 80% of its container.
- `variant` accepts `secondary`, `muted`, `tinted`, `outline`, `ghost`, and
  `destructive`.
- `align="end"` puts an outgoing message on the inline end edge.
- Each `:reactions` entry renders a direct `<div role="img">` with the label
  you give it.
- `bc_bubble_group` stacks tightly spaced bubbles.
- A link or button as the content makes the whole bubble interactive.

## Message

- `bc_message_group` renders the `<ol role="list">`; each `bc_message` is one
  row.
- The avatar, sender, and bubble are yours to compose inside the message.
- `align="end"` reverses the row for outgoing messages.
- `as="div"` renders a standalone message outside a list.
- `bc_message_group` with `class="message-group"` hides the repeated avatar.

## Message Scroller

- The root is a `role="log"` region with `tabindex="0"` and the label as its
  accessible name.
- Focus the scroller and press Page Down / End; the transcript scrolls.
- Append a message while the reader is at the bottom; it stays pinned to the
  bottom. Append while the reader is scrolled up; the position does not jump.

## Marker

- An optional `:icon` renders a decorative SVG before the text.
- `variant="separator"` draws rules on both sides; `border` draws a row border.
- `shimmer` animates the text; it stays static under reduced motion.
- `role="status"` announces updates when you set it.

## Attachment

- The root is a `<div>`; `as="li"` renders a list item.
- Media, content, and actions render in upstream order.
- `orientation="vertical"` stacks the thumbnail above the label.
- `state="uploading"` or `"error"` colors the card.
- A direct `<a>` or `<button>` child makes the whole card clickable; keep
  action buttons in the final actions wrapper.
- `attachment-group` on the surrounding list gives the horizontal scroll strip.

## Trace

- `bc_trace` renders the `<ol role="list">`; each `bc_trace_item` is a step.
- `details` turns the line into a `<summary>` that expands the detail; `open`
  starts it expanded.
- Without `details`, the line renders statically; `as="p"` or `href` picks a
  paragraph or a link.
- `meta` renders the trailing `<small>` for a duration or count.
- The chevron comes from CSS, so no extra markup is needed.

## Table

- `bc_table_container` scrolls horizontally when the table is wider than its
  parent.
- Caption, header, body, and footer render the native elements.
- `scope="col"` on `bc_table_head` and `colspan`/`rowspan` on cells pass
  through.

## Code Block

- The header shows the title on the start edge and the actions on the end
  edge.
- The Copy button copies the visible code and shows its copied state.
- `data-line-numbers` on the `<pre>` numbers each line; the numbers are
  excluded from selection and from the copied text.
- `data-size="sm"` shrinks the block.
- Copy needs HTTPS or localhost; a failure is announced, not faked.

## Chart

- With Chart.js loaded, the canvas draws the chart and the legend renders
  below it.
- Changing the chart data through a LiveView update redraws the canvas.
- Without Chart.js, the console logs one clear error and the page still
  renders.
- The canvas needs no wrapper; Basecoat adds its own sizing container.

## Breadcrumb

- The current page renders `aria-current="page"` and no link.
- Separators are decorative (`aria-hidden="true"`) and flip in RTL.
- `bc_breadcrumb_ellipsis` collapses long trails into a single `…` item.

## Pagination

- Previous and Next show their chevrons on the start and end edges.
- The current page uses `data-variant="outline"`; the rest use `ghost`.
- No `.pagination` class is emitted; only the documented utility classes.

## Tabs

- Clicking a tab switches the panel and keeps the active tab after an
  unrelated assign update.
- Arrow keys move between tabs; `aria-selected` and `tabindex` follow.
- `variant="line"` draws the underline style.
- `disabled` on a tab blocks selection.

## Dropdown Menu

- The trigger opens the popover and closes it on an outside click.
- An unrelated LiveView update does not close an open menu.
- Checkbox and radio items show their indicator when checked and toggle.
- A disabled item is skipped by keyboard navigation.
- Shortcuts render right-aligned as `<kbd>`.
- Opening moves focus to the menu; Tab from an open menu closes it and moves
  focus to the next control in the tab order.
- Typing a letter highlights the first matching item, and
  `aria-activedescendant` on the menu names the highlighted item.
- The highlighted item uses the accent color, not the muted color.

## Command

- Typing filters items; a group with no match is hidden.
- `data-empty` text shows when nothing matches.
- Enter runs the highlighted item; `data-keep-command-open` keeps the dialog up.
- `data-force` runs even when the item is filtered out.
- In a dialog, Escape closes it and the backdrop click closes it too.
- `data-filter="manual"` hands filtering to your own handler.

## Theme Switcher

- Clicking toggles `html.dark` and persists the choice in `localStorage.themeMode`.
- The sun icon shows in dark mode, the moon in light mode.
- A theme change survives LiveView patches.
- The tooltip renders below the button on hover and on keyboard focus.

## Alert Dialog

- The trigger opens the dialog modally; the user must pick an action.
- No close button and no backdrop close, matching upstream.
- Escape still closes natively; keep a cancel action for keyboard users.
- `size="sm"` gives the compact centered layout.
- The optional `figure` slot puts an icon or image above the title.

## Drawer

- Each side slides from its edge; no `side` gives the bottom drawer.
- Backdrop click and Escape close it with the exit animation.
- The body scrolls; the header and footer stay put.
- There is no drag handle or snap point; upstream omits them too.

## Sheet

- Defaults to the right edge; `side` moves it.
- Backdrop click, Escape, and the close button all close it.
- `close_button={false}` removes the close control.

## Popover

- The trigger toggles `aria-expanded`, the content's `aria-hidden`, and its
  `inert` state.
- A closed popover starts `inert`; Tab never enters its controls.
- An outside click closes it.
- `side` and `align` position the panel against the trigger.
- An open popover survives an unrelated LiveView update, stays open, and stays
  focusable after the morph.

## Toast

- One `bc_toaster` per layout, at the end of the body.
- `BasecoatPhoenix.Toast.push/2` shows a toast in it, including from a nested
  LiveView.
- New toasts stack; hover or focus expands the stack.
- `category="error"` renders `role="alert"`; everything else uses `status`.
- `duration="-1"` keeps a toast open; `close_button={false}` removes the icon.
- A server-rendered `bc_toast` inside the toaster is initialized on mount.
- A new toast enters with the CSS `@starting-style` animation, with no JS class
  toggle.

## Flash

- `<.flash kind={:info} flash={@flash} />` lands in the top right corner and
  leaves toward that edge on auto-dismiss, not down through the page.
- `position="bottom left"` moves it and its motion back to the bottom edge.
- `duration={-1}` keeps a flash open until it is clicked.
- Flash the same message twice: the second toast appears. Let the first one
  auto-dismiss, then repeat the action.
- Clicking the toast or its close button plays the exit animation toward the
  anchored edge, then clears the server flash, so a later `put_flash` with the
  same text shows again.

## Carousel

- Previous and Next appear after Basecoat initializes and hide at the ends.
- Arrow keys scroll when the list or a button has focus.
- Touch and trackpad scrolling work without JavaScript.
- Slides added or removed later keep the buttons in sync.

## Context Menu

- Right-click the target; the panel opens at the pointer.
- Shift+F10 and the Menu key open it beside the target and focus it.
- Arrow keys move between items; Escape closes and returns focus to the target.
- A disabled item cannot be clicked or focused.
- Radio items in separate groups are independent.
- An open menu survives an unrelated LiveView update.

## Menubar

- One Tab stop moves across the triggers; Left and Right move between them and
  switch an open panel.
- Down or Enter opens a panel and focuses its first item; Escape closes.
- Hovering another trigger while one is open switches menus.
- `align="end"` flips a panel near the opposite viewport edge.
- A checkbox or radio item updates its indicator when clicked.

## Navigation Menu

- Each trigger opens the panel inside its own `<li>`; the panel aligns to that
  trigger, not to a shared viewport.
- Hover or click opens a dropdown panel; Escape closes it and returns focus.
- Left and Right move between visible top-level items.
- Tab moves through the top-level triggers and links only; a closed panel is
  `inert` and its links are not focusable.
- Enter, Space, or Down on a trigger opens the panel and focuses its first link.
- An open panel survives an unrelated LiveView update.

## Resizable

- Drag the separator; the panels resize and `aria-valuenow` tracks the split.
- Keyboard: focus the separator, arrow keys move it five points, Home and End
  reach the configured limits.
- `size` applies before JavaScript loads; with no JS the panels keep it.
- `aria-valuemin`/`aria-valuemax` on the separator clamp the drag.
- `orientation="horizontal"` stacks the panels.

## Hover Card

- Hovering the trigger opens the preview after about 200ms; it closes about
  150ms after the pointer leaves.
- Keyboard focus opens it immediately; Escape or blur closes it.
- No JavaScript is involved; confirm with scripts blocked that hover still
  shows the card.

## Calendar and Date Picker

Run `mix basecoat.install --datepicker` first; without Flatpickr and the
date-picker script the markup renders but nothing initializes.

- Selecting a day fills the hidden input and fires `input` and `change`; the
  enclosing form submits the value.
- A form reset restores the calendar and date picker to their initial value.
- The date picker trigger opens the popup; picking a date closes it unless
  `stay_open` is set.
- With `end_name`, an unfinished range submits an empty end date.
- `month_selector="dropdown"` swaps the month header for a select.
- Tabbing out of an open calendar closes the popup.

## Utilities

- `scrollbar` styles the native scrollbar; `scrollbar-thin` uses the compact
  width. Override `--scrollbar-thumb`, `--scrollbar-track`, and
  `--scrollbar-width` and confirm the change.
- `scroll-fade` fades the top and bottom edges of a scroller; `scroll-fade-x`
  fades the inline edges and flips under `dir="rtl"`.
- `shimmer` animates pending text; it stops under
  `prefers-reduced-motion: reduce` and forced colors.
- `transition-details` animates a native `<details>`; with reduced motion it
  opens and closes without animation.

## Cross-cutting checks

### All 19 Basecoat controllers

Confirm each controller initializes and behaves in a real browser: accordion,
carousel, chart, code block, combobox, command, context menu, drawer,
dropdown menu, input OTP, menubar, navigation menu, popover, range, resizable,
select, sidebar, tabs, toast.

### Patch preservation

Trigger an unrelated `phx-click` that changes another assign, and confirm the
client state survives:

- An open dropdown menu stays open.
- A switched tab stays on the new tab.
- A selected select or combobox value stays selected.
- An open dialog stays open and the page stays inert.
- A visible toast stays visible.
- A filled OTP input keeps its digits.

### Late joins

The one-time runtime re-init happens on the first `BasecoatState` mount. Confirm
the components that arrive later still initialize:

- Render a select and a dropdown menu inside a nested `live_render` child whose
  mount is slow (for example `Process.sleep(1500)` when connected). After the
  child joins, the select trigger still has `role="combobox"`, the root still
  has its init marker, and one click opens while the next closes.
- Render a different component between the static and the connected render (for
  example a different `id` in each branch) so the join patch replaces the node.
  The new node behaves the same way.
- Add a component with a server patch after the join, then trigger an unrelated
  patch. The attributes above survive and clicks still toggle once.

### Nested LiveView toast

Render a nested LiveView inside the parent and push a toast from it. It must
reach the root `#toaster`, not a second container.

### Dynamic options

Change the `options` assign on a select or combobox from the server. The
refreshed list shows the new options, and a `value` set in the same update is
applied.

### Malformed multi-value submission

Submit an empty or malformed JSON value for a `multiple` select or combobox.
`BasecoatPhoenix.Forms.decode_multi/1` returns `[]` and the LiveView does not
crash.
### Built-in palettes

1. Click a palette in the theme menu: colors, radius, and font change at once.
2. Reload: the same palette is still applied.
3. Click Default: `data-skin` disappears and Basecoat tokens return.
4. Toggle dark mode with a palette active: the palette's dark block applies.
5. Set `data-skin="nope"` in DevTools and reload: the page renders with
   Basecoat tokens and no console error.
6. Render `<html data-skin="supabase">` with storage cleared: it survives boot.
7. Block storage for the site and switch palettes: switching works until reload.
8. Mark a picker item `aria-disabled="true"` and click it: the palette does not
   change.
