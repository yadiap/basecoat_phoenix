defmodule BasecoatPhoenix.Components.Accordion do
  @moduledoc """
  Basecoat accordion: native `<details>` items with Basecoat's single-open
  behavior. Add `multiple` to allow several open items.

  ## Usage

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

  Full reference: docs/examples.md#accordion

  ## Notes

    Basecoat closes the other items when one opens, and `open` is initial state only.
  """
  use Phoenix.Component
  import BasecoatPhoenix.Components.Semantic, only: [classes: 1]

  attr(:multiple, :boolean, default: false, doc: "Allow several items to stay open at once.")
  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_accordion(assigns) do
    ~H"""
    <section
      class={classes(["accordion", @class])}
      data-multiple={@multiple}
      {@rest}
    >
      {render_slot(@inner_block)}
    </section>
    """
  end

  attr(:open, :boolean,
    default: false,
    doc: "Start this item open. Basecoat owns the state after mount."
  )

  attr(:disabled, :boolean, default: false, doc: "Render the trigger inert and greyed out.")
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_accordion_item(assigns) do
    ~H"""
    <details open={@open} aria-disabled={@disabled && "true"} {@rest}>
      {render_slot(@inner_block)}
    </details>
    """
  end

  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_accordion_trigger(assigns) do
    ~H"""
    <summary {@rest}>
      {render_slot(@inner_block)}
      <svg
        class="lucide lucide-chevron-down"
        xmlns="http://www.w3.org/2000/svg"
        width="24"
        height="24"
        viewBox="0 0 24 24"
        fill="none"
        stroke="currentColor"
        stroke-width="2"
        stroke-linecap="round"
        stroke-linejoin="round"
      >
        <path d="m6 9 6 6 6-6" />
      </svg>
    </summary>
    """
  end

  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_accordion_content(assigns) do
    ~H"""
    <section {@rest}>{render_slot(@inner_block)}</section>
    """
  end
end
