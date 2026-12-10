defmodule BasecoatPhoenix.Components.Alert do
  @moduledoc """
  Basecoat alert. The icon is a direct child SVG; title, description, and
  actions map to `h2`, `section`, and `footer`. No `alert-*` classes.

  ## Usage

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

  Full reference: docs/examples.md#alert
  """
  use Phoenix.Component
  import BasecoatPhoenix.Components.Semantic, only: [classes: 1]

  attr(:variant, :string,
    default: nil,
    doc: "Upstream alert style; only destructive is documented."
  )

  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:icon)
  slot(:inner_block, required: true)

  def bc_alert(assigns) do
    ~H"""
    <div class={classes(["alert", @class])} data-variant={@variant} {@rest}>
      {render_slot(@icon)}
      {render_slot(@inner_block)}
    </div>
    """
  end

  attr(:as, :string, default: "h2")
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_alert_title(assigns) do
    ~H"""
    <.dynamic_tag tag_name={@as} {@rest}>{render_slot(@inner_block)}</.dynamic_tag>
    """
  end

  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_alert_description(assigns) do
    ~H"""
    <section {@rest}>{render_slot(@inner_block)}</section>
    """
  end

  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_alert_actions(assigns) do
    ~H"""
    <footer {@rest}>{render_slot(@inner_block)}</footer>
    """
  end
end
