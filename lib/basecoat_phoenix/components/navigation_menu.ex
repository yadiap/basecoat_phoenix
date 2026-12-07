defmodule BasecoatPhoenix.Components.NavigationMenu do
  @moduledoc """
  Basecoat navigation menu: a navigation landmark with dropdown triggers and
  plain links. Dropdown panels are one shared popover container holding one
  list per trigger. Ids follow the upstream `ID-trigger`-less pattern: the
  trigger's `aria-controls` is the panel list id you give it.
  """
  use Phoenix.Component
  import BasecoatPhoenix.Components.Semantic, only: [classes: 1]

  attr(:id, :string, required: true)
  attr(:label, :string, required: true)
  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_navigation_menu(assigns) do
    ~H"""
    <nav
      id={@id}
      aria-label={@label}
      class={classes(["navigation-menu", @class])}
      phx-hook="BasecoatState"
      {@rest}
    >
      {render_slot(@inner_block)}
    </nav>
    """
  end

  # Direct-child list of top-level items.
  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_navigation_menu_list(assigns) do
    ~H"""
    <ul class={classes([@class])} {@rest}>{render_slot(@inner_block)}</ul>
    """
  end

  # One dropdown trigger: a list item whose button controls a panel list.
  attr(:controls, :string, required: true)
  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_navigation_menu_item(assigns) do
    ~H"""
    <li>
      <button
        type="button"
        aria-controls={@controls}
        aria-expanded="false"
        class={classes([@class])}
        {@rest}
      >{render_slot(@inner_block)}<svg
        aria-hidden="true"
        xmlns="http://www.w3.org/2000/svg"
        viewBox="0 0 24 24"
        fill="none"
        stroke="currentColor"
        stroke-width="2"
      ><path d="m6 9 6 6 6-6" /></svg></button>
    </li>
    """
  end

  # A top-level link without a dropdown.
  attr(:href, :string, required: true)
  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_navigation_menu_link(assigns) do
    ~H"""
    <li>
      <a href={@href} class={classes([@class])} {@rest}>{render_slot(@inner_block)}</a>
    </li>
    """
  end

  # Shared panel container. The runtime updates its visibility.
  attr(:align, :string, default: nil)
  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_navigation_menu_content(assigns) do
    ~H"""
    <div
      data-popover
      data-align={@align}
      aria-hidden="true"
      class={classes([@class])}
      {@rest}
    >
      {render_slot(@inner_block)}
    </div>
    """
  end

  # Content for one trigger. The id must match that trigger's `aria-controls`.
  attr(:id, :string, required: true)
  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_navigation_menu_panel(assigns) do
    ~H"""
    <ul id={@id} aria-hidden="true" class={classes([@class])} {@rest}>
      {render_slot(@inner_block)}
    </ul>
    """
  end

  # A panel link. For a description, put a paragraph after the link text.
  attr(:href, :string, required: true)
  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_navigation_menu_panel_link(assigns) do
    ~H"""
    <li>
      <a href={@href} class={classes([@class])} {@rest}>{render_slot(@inner_block)}</a>
    </li>
    """
  end
end
