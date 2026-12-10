defmodule BasecoatPhoenix.Components.InputGroup do
  @moduledoc """
  Basecoat input group shell, addons, and action buttons.

  ## Usage

  ```heex
    <.bc_input_group>
      <.bc_input_group_addon>https://</.bc_input_group_addon>
      <.bc_input id="site" name="site" placeholder="example.com" />
      <.bc_input_group_button label="Copy" phx-click="copy">.com</.bc_input_group_button>
    </.bc_input_group>
  ```

  Full reference: docs/examples.md#input-group
  """
  use Phoenix.Component
  import BasecoatPhoenix.Components.Semantic, only: [classes: 1]

  attr(:orientation, :string, default: nil, doc: "Stack the controls vertically.")
  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_input_group(assigns) do
    ~H"""
    <div
      class={classes(["input-group", @class])}
      data-orientation={@orientation}
      {@rest}
    >
      {render_slot(@inner_block)}
    </div>
    """
  end

  attr(:align, :string, default: nil, doc: "Inline edge the addon sticks to.")
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_input_group_addon(assigns) do
    ~H"""
    <span data-align={@align} {@rest}>{render_slot(@inner_block)}</span>
    """
  end

  attr(:as, :string,
    default: "button",
    doc: "Div renders a role=group wrapper for several controls."
  )

  attr(:type, :string, default: "button", doc: "Native button type.")
  attr(:label, :string, default: nil, doc: "Accessible name for the button.")
  attr(:align, :string, default: nil, doc: "Inline edge the addon sticks to.")
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_input_group_button(assigns) do
    ~H"""
    <button
      :if={@as == "button"}
      type={@type}
      data-align={@align}
      aria-label={@label}
      {@rest}
    >{render_slot(@inner_block)}</button>
    <div
      :if={@as != "button"}
      role="group"
      data-align={@align}
      aria-label={@label}
      {@rest}
    >
      {render_slot(@inner_block)}
    </div>
    """
  end
end
