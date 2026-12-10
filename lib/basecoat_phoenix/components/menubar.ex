defmodule BasecoatPhoenix.Components.Menubar do
  @moduledoc """
  Basecoat menubar: a row of application menus with a single Tab stop. The
  runtime manages trigger tab stops, expanded state, and panel `inert`. Ids
  follow the upstream `ID` (trigger) and `ID-menu` (panel) pattern.
  """
  use Phoenix.Component
  import BasecoatPhoenix.Components.Semantic, only: [classes: 1]

  attr(:id, :string, required: true)
  attr(:label, :string, required: true)
  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_menubar(assigns) do
    ~H"""
    <div
      id={@id}
      role="menubar"
      aria-label={@label}
      class={classes(["menubar", @class])}
      phx-hook="BasecoatState"
      {@rest}
    >
      {render_slot(@inner_block)}
    </div>
    """
  end

  # One menu: a wrapper holding the trigger and its panel as direct children.
  # `class` sizes the panel, the only visible surface upstream styles.
  attr(:id, :string, required: true)
  attr(:label, :string, required: true)
  attr(:align, :string, default: nil, doc: "Align the panel with the end of its trigger.")
  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_menubar_item(assigns) do
    ~H"""
    <div role="none">
      <button
        type="button"
        role="menuitem"
        id={@id}
        aria-haspopup="menu"
        aria-expanded="false"
        aria-controls={"#{@id}-menu"}
        {@rest}
      >{@label}</button>
      <div
        id={"#{@id}-menu"}
        role="menu"
        aria-labelledby={@id}
        data-popover
        data-align={@align}
        aria-hidden="true"
        inert
        class={classes([@class])}
      >
        {render_slot(@inner_block)}
      </div>
    </div>
    """
  end

  attr(:disabled, :boolean, default: false)
  attr(:variant, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_menubar_item_action(assigns) do
    ~H"""
    <div role="menuitem" aria-disabled={@disabled && "true"} data-variant={@variant} {@rest}>
      {render_slot(@inner_block)}
    </div>
    """
  end

  attr(:checked, :boolean, default: false, doc: "Mark the item as selected.")
  attr(:disabled, :boolean, default: false)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_menubar_item_checkbox(assigns) do
    ~H"""
    <div
      role="menuitemcheckbox"
      aria-checked={to_string(@checked)}
      aria-disabled={@disabled && "true"}
      {@rest}
    >
      <span data-indicator aria-hidden="true">{indicator_svg()}</span>
      {render_slot(@inner_block)}
    </div>
    """
  end

  attr(:checked, :boolean, default: false, doc: "Mark the item as selected.")
  attr(:disabled, :boolean, default: false)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_menubar_item_radio(assigns) do
    ~H"""
    <div
      role="menuitemradio"
      aria-checked={to_string(@checked)}
      aria-disabled={@disabled && "true"}
      {@rest}
    >
      <span data-indicator aria-hidden="true">{indicator_svg()}</span>
      {render_slot(@inner_block)}
    </div>
    """
  end

  attr(:rest, :global)

  def bc_menubar_separator(assigns) do
    ~H"""
    <hr role="separator" {@rest} />
    """
  end

  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_menubar_shortcut(assigns) do
    ~H"""
    <kbd {@rest}>{render_slot(@inner_block)}</kbd>
    """
  end

  # Upstream repeats this check icon inside every checkbox and radio indicator.
  defp indicator_svg do
    Phoenix.HTML.raw("""
    <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M20 6 9 17l-5-5" /></svg>
    """)
  end
end
