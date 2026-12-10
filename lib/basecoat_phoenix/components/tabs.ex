defmodule BasecoatPhoenix.Components.Tabs do
  @moduledoc """
  Basecoat tabs. Upstream markup is a flat tablist plus sibling panels, so the
  caller composes `bc_tab_list`, one `bc_tab` per tab, and one `bc_tab_panel`
  per panel. `selected` and `hidden` are caller-owned; Basecoat's script keeps
  them in sync in the browser.

  ## Usage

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

  Full reference: docs/examples.md#tabs

  ## Notes

    The caller pairs each tab with its panel and marks one `selected`. Do not re-render the selection on every event.
  """
  use Phoenix.Component
  import BasecoatPhoenix.Components.Semantic, only: [classes: 1]

  attr(:id, :string, required: true)
  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_tabs(assigns) do
    ~H"""
    <div id={@id} class={classes(["tabs", @class])} phx-hook="BasecoatState" {@rest}>
      {render_slot(@inner_block)}
    </div>
    """
  end

  attr(:orientation, :string, default: "horizontal", doc: "Tab list direction.")

  attr(:variant, :string,
    default: nil,
    doc: "Upstream tab list style; line is the documented one."
  )

  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_tab_list(assigns) do
    ~H"""
    <nav
      role="tablist"
      aria-orientation={@orientation}
      data-variant={@variant}
      class={classes([@class])}
      {@rest}
    >
      {render_slot(@inner_block)}
    </nav>
    """
  end

  attr(:id, :string, required: true)
  attr(:panel, :string, required: true, doc: "Id of the panel this tab controls.")
  attr(:selected, :boolean, default: false, doc: "This tab is the active one.")
  attr(:disabled, :boolean, default: false)
  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_tab(assigns) do
    ~H"""
    <button
      type="button"
      role="tab"
      id={@id}
      aria-controls={@panel}
      aria-selected={to_string(@selected)}
      tabindex={(@selected && "0") || "-1"}
      class={classes([@class])}
      disabled={@disabled}
      {@rest}
    >{render_slot(@inner_block)}</button>
    """
  end

  attr(:id, :string, required: true)
  attr(:labelledby, :string, required: true, doc: "Id of the tab this panel belongs to.")
  attr(:hidden, :boolean, default: false, doc: "Remove the panel from the tab order.")
  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_tab_panel(assigns) do
    ~H"""
    <div
      role="tabpanel"
      id={@id}
      aria-labelledby={@labelledby}
      tabindex="-1"
      hidden={@hidden}
      class={classes([@class])}
      {@rest}
    >
      {render_slot(@inner_block)}
    </div>
    """
  end
end
