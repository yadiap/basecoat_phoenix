defmodule BasecoatPhoenix.Components.Card do
  @moduledoc """
  Basecoat card components.

  ## Usage

  ```heex
    <.bc_card>
      <.bc_card_header>
        <.bc_card_title>Team</.bc_card_title>
        <.bc_card_description>Invite your teammates.</.bc_card_description>
        <.bc_card_action>
          <.bc_button variant="outline" size="sm">Edit</.bc_button>
        </.bc_card_action>
      </.bc_card_header>
      <.bc_card_content>No members yet.</.bc_card_content>
      <.bc_card_footer>
        <.bc_button phx-click="invite">Invite</.bc_button>
      </.bc_card_footer>
    </.bc_card>
  ```

  Full reference: docs/examples.md#card
  """
  use Phoenix.Component
  import BasecoatPhoenix.Components.Semantic

  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_card(assigns) do
    ~H"""
    <div class={classes(["card", @class])} {@rest}>{render_slot(@inner_block)}</div>
    """
  end

  defsemantic(:bc_card_header, :header)
  defsemantic(:bc_card_title, :h2)
  defsemantic(:bc_card_description, :p)
  defsemantic(:bc_card_action, :div, class: "card-action")
  defsemantic(:bc_card_content, :section)
  defsemantic(:bc_card_footer, :footer)
end
