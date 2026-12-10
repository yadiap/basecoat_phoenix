defmodule BasecoatPhoenix.Components.Empty do
  @moduledoc """
  Basecoat empty state.

  ## Usage

  ```heex
    <.bc_empty>
      <.bc_empty_header>
        <.bc_empty_media>
          <.bc_spinner />
        </.bc_empty_media>
        <.bc_empty_title>No projects</.bc_empty_title>
        <.bc_empty_description>Create your first project to get started.</.bc_empty_description>
      </.bc_empty_header>
      <.bc_empty_content>Projects hold your files.</.bc_empty_content>
      <.bc_empty_footer>
        <.bc_button phx-click="new_project">New project</.bc_button>
      </.bc_empty_footer>
    </.bc_empty>
  ```

  Full reference: docs/examples.md#empty

  ## Notes

    Render one empty state per region. `as` on the title changes the heading level.
  """
  use Phoenix.Component
  import BasecoatPhoenix.Components.Semantic, only: [classes: 1]

  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_empty(assigns) do
    ~H"""
    <section class={classes(["empty", @class])} {@rest}>{render_slot(@inner_block)}</section>
    """
  end

  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_empty_header(assigns) do
    ~H"""
    <header {@rest}>{render_slot(@inner_block)}</header>
    """
  end

  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_empty_media(assigns) do
    ~H"""
    <figure {@rest}>{render_slot(@inner_block)}</figure>
    """
  end

  attr(:as, :string, default: "h3", doc: "Tag for the title; h3 by default.")
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_empty_title(assigns) do
    ~H"""
    <.dynamic_tag tag_name={@as} {@rest}>{render_slot(@inner_block)}</.dynamic_tag>
    """
  end

  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_empty_description(assigns) do
    ~H"""
    <p {@rest}>{render_slot(@inner_block)}</p>
    """
  end

  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_empty_content(assigns) do
    ~H"""
    <section {@rest}>{render_slot(@inner_block)}</section>
    """
  end

  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_empty_footer(assigns) do
    ~H"""
    <footer {@rest}>{render_slot(@inner_block)}</footer>
    """
  end
end
