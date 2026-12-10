defmodule BasecoatPhoenix.Components.Label do
  @moduledoc """
  Basecoat label.

  ## Usage

  ```heex
    <.bc_label for="name">Name</.bc_label>

    <.bc_field>
      <.bc_field_label for="name">Name</.bc_field_label>
      <.bc_input id="name" name="name" placeholder="Ada Lovelace" />
      <.bc_field_description id="name">How it appears on your profile.</.bc_field_description>
    </.bc_field>

    <.bc_field>
      <.bc_field_label for="bio">Bio</.bc_field_label>
      <.bc_textarea id="bio" name="bio" placeholder="Tell us about yourself" />
    </.bc_field>

    <.bc_field>
      <.bc_field_label for="email">Email</.bc_field_label>
      <.bc_input id="email" name="email" type="email" invalid />
      <.bc_field_error id="email">Enter a valid email address.</.bc_field_error>
    </.bc_field>
  ```

  Full reference: docs/examples.md#label-input-textarea
  """
  use Phoenix.Component
  import BasecoatPhoenix.Components.Semantic, only: [classes: 1]

  attr(:for, :string, default: nil)
  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_label(assigns) do
    ~H"""
    <label for={@for} class={classes(["label", @class])} {@rest}>
      {render_slot(@inner_block)}
    </label>
    """
  end
end
