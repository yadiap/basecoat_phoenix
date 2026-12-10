defmodule BasecoatPhoenix.Components.ButtonGroup do
  @moduledoc """
  Basecoat button group.

  ## Usage

  ```heex
    <.bc_button_group label="Zoom">
      <.bc_button variant="outline" size="sm" phx-click="zoom_out">−</.bc_button>
      <.bc_button variant="outline" size="sm" phx-click="zoom_in">+</.bc_button>
    </.bc_button_group>
  ```

  Full reference: docs/examples.md#button-group
  """
  use Phoenix.Component
  import BasecoatPhoenix.Components.Semantic, only: [classes: 1]

  attr(:label, :string, default: nil)
  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_button_group(assigns) do
    ~H"""
    <div
      role="group"
      aria-label={@label}
      class={classes(["button-group", @class])}
      {@rest}
    >
      {render_slot(@inner_block)}
    </div>
    """
  end
end
