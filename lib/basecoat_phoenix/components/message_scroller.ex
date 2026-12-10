defmodule BasecoatPhoenix.Components.MessageScroller do
  @moduledoc """
  Basecoat message scroller: a focusable, height-constrained conversation log.
  The app owns following streamed replies and loading older messages.
  """
  use Phoenix.Component
  import BasecoatPhoenix.Components.Semantic, only: [classes: 1]

  attr(:label, :string, required: true)
  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_message_scroller(assigns) do
    ~H"""
    <div
      class={classes(["overflow-y-auto overscroll-contain", @class])}
      role="log"
      tabindex="0"
      aria-label={@label}
      {@rest}
    >
      {render_slot(@inner_block)}
    </div>
    """
  end
end
