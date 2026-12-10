defmodule BasecoatPhoenix.Components.ScrollArea do
  @moduledoc """
  Basecoat scroll area: a focusable native scroller with styled scrollbars.
  Give it a height or width and the matching `overflow-*` utility.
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
