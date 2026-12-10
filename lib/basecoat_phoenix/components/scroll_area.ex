defmodule BasecoatPhoenix.Components.ScrollArea do
  @moduledoc """
  Basecoat scroll area: a focusable native scroller with styled scrollbars.
  Give it a height or width and the matching `overflow-*` utility.

  ## Usage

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

  Full reference: docs/examples.md#scroll-area

  ## Notes

    Give the viewport a height plus `overflow-y-auto` or `overflow-x-auto`.
  """
  use Phoenix.Component
  import BasecoatPhoenix.Components.Semantic, only: [classes: 1]

  attr(:label, :string, required: true)
  attr(:thin, :boolean, default: false, doc: "Use the compact scrollbar width.")
  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_scroll_area(assigns) do
    ~H"""
    <div
      class={classes(["scrollbar", if(@thin, do: "scrollbar-thin"), @class])}
      role="region"
      tabindex="0"
      aria-label={@label}
      {@rest}
    >
      {render_slot(@inner_block)}
    </div>
    """
  end
end
