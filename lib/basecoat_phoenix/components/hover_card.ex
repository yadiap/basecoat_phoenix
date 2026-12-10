defmodule BasecoatPhoenix.Components.HoverCard do
  @moduledoc """
  Basecoat hover card: a CSS-only preview that opens after 200ms on hover or
  immediately on keyboard focus. No JavaScript needed.

  ## Usage

  ```heex
    <.bc_hover_card class="w-fit">
      <.bc_button variant="link">Hover Here</.bc_button>
      <.bc_hover_card_content side="top" class="w-64">
        <div class="font-semibold">Basecoat</div>
        <div>shadcn/ui components for any web stack, built with Tailwind CSS.</div>
      </.bc_hover_card_content>
    </.bc_hover_card>
  ```

  Full reference: docs/examples.md#hover-card

  ## Notes

    CSS only: no hook and no JavaScript. The preview opens after 200ms on hover.
  """
  use Phoenix.Component
  import BasecoatPhoenix.Components.Semantic, only: [classes: 1]

  # Relative wrapper for the trigger and preview. Use `w-fit` on a block
  # wrapper so a centered preview aligns to the trigger.
  attr(:id, :string, default: nil)
  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_hover_card(assigns) do
    ~H"""
    <div id={@id} class={classes(["hover-card", @class])} {@rest}>
      {render_slot(@inner_block)}
    </div>
    """
  end

  # Supplementary preview. Defaults to bottom center; override timing with
  # Tailwind `delay-*` utilities on the trigger or preview.
  attr(:id, :string, default: nil)
  attr(:side, :string, default: nil, doc: "Placement relative to the trigger.")
  attr(:align, :string, default: nil, doc: "Alignment relative to the trigger.")
  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_hover_card_content(assigns) do
    ~H"""
    <div
      id={@id}
      data-popover
      data-side={@side}
      data-align={@align}
      class={classes([@class])}
      {@rest}
    >
      {render_slot(@inner_block)}
    </div>
    """
  end
end
