defmodule BasecoatPhoenix.Components.MessageScroller do
  @moduledoc """
  Basecoat message scroller: a focusable, height-constrained conversation log.
  The app owns following streamed replies and loading older messages.

  ## Usage

  ```heex
    <.bc_message_scroller label="Messages" class="h-96">
      <.bc_message_group label="Conversation">
        <.bc_message>
          <.bc_avatar><.bc_avatar_fallback>AL</.bc_avatar_fallback></.bc_avatar>
          <.bc_bubble>Ship it.</.bc_bubble>
        </.bc_message>
      </.bc_message_group>
    </.bc_message_scroller>
  ```

  Full reference: docs/examples.md#message-scroller

  ## Notes

    The app decides when to follow a stream or load older messages.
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
