defmodule BasecoatPhoenix.Components.Popover do
  @moduledoc """
  Basecoat popover: an inline-positioned panel relative to a `.popover`
  wrapper. Ids follow the upstream `ID-trigger` and `ID-popover` pattern.

  ## Usage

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

  Full reference: docs/examples.md#popover

  ## Notes

    The panel is positioned relative to the wrapper. After mount the open state belongs to the client.
  """
  use Phoenix.Component
  import BasecoatPhoenix.Components.Semantic, only: [classes: 1]

  attr(:id, :string, required: true)
  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_popover(assigns) do
    ~H"""
    <div id={@id} class={classes(["popover", @class])} phx-hook="BasecoatState" {@rest}>
      {render_slot(@inner_block)}
    </div>
    """
  end

  attr(:id, :string, required: true)

  attr(:variant, :string,
    default: "outline",
    doc: "Trigger style; only the button variants are allowed."
  )

  attr(:size, :string, default: nil, doc: "Trigger size.")
  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_popover_trigger(assigns) do
    ~H"""
    <button
      type="button"
      id={"#{@id}-trigger"}
      aria-expanded="false"
      aria-controls={"#{@id}-popover"}
      class={classes(["btn", @class])}
      data-variant={@variant}
      data-size={@size}
      {@rest}
    >{render_slot(@inner_block)}</button>
    """
  end

  attr(:id, :string, required: true)
  attr(:side, :string, default: nil, doc: "Placement relative to the wrapper.")
  attr(:align, :string, default: nil, doc: "Alignment relative to the wrapper.")
  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_popover_content(assigns) do
    ~H"""
    <div
      id={"#{@id}-popover"}
      data-popover
      data-side={@side}
      data-align={@align}
      aria-hidden="true"
      inert
      class={classes([@class])}
      {@rest}
    >
      {render_slot(@inner_block)}
    </div>
    """
  end
end
