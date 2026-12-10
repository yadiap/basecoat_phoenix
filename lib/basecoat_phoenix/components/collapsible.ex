defmodule BasecoatPhoenix.Components.Collapsible do
  @moduledoc """
  Basecoat collapsible: a native `<details>` disclosure.

  ## Usage

  ```heex
    <.bc_collapsible>
      <.bc_collapsible_trigger>Show details</.bc_collapsible_trigger>
      <.bc_collapsible_content>
        <p>Hidden until opened.</p>
      </.bc_collapsible_content>
    </.bc_collapsible>

    <.bc_collapsible open>
      <.bc_collapsible_trigger>Open by default</.bc_collapsible_trigger>
      <.bc_collapsible_content>Visible now.</.bc_collapsible_content>
    </.bc_collapsible>
  ```

  Full reference: docs/examples.md#collapsible

  ## Notes

    Native `<details>`, so `open` is initial state only.
  """
  use Phoenix.Component

  attr(:open, :boolean, default: false, doc: "Start the disclosure open. Native details state.")
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_collapsible(assigns) do
    ~H"""
    <details open={@open} {@rest}>{render_slot(@inner_block)}</details>
    """
  end

  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_collapsible_trigger(assigns) do
    ~H"""
    <summary {@rest}>{render_slot(@inner_block)}</summary>
    """
  end

  # Upstream has no wrapper element around disclosure content.
  slot(:inner_block, required: true)

  def bc_collapsible_content(assigns) do
    ~H"""
    {render_slot(@inner_block)}
    """
  end
end
