defmodule BasecoatPhoenix.Components.NavigationMenu do
  @moduledoc """
  Basecoat navigation menu: a navigation landmark with dropdown triggers and
  plain links. Each trigger owns its popover panel inside the same `<li>`, so
  every panel aligns to its own trigger. The trigger's `aria-controls` names
  the popover `<div>`, matching upstream.

  ## Usage

  ```heex
    <.bc_navigation_menu id="main-nav" label="Main navigation">
      <.bc_navigation_menu_list>
        <.bc_navigation_menu_item controls="nav-docs" align="center">
          Documentation
          <:content>
            <.bc_navigation_menu_panel class="w-64">
              <.bc_navigation_menu_panel_link href="/introduction">
                Introduction
                <p>Re-usable components built with Tailwind CSS.</p>
              </.bc_navigation_menu_panel_link>
            </.bc_navigation_menu_panel>
          </:content>
        </.bc_navigation_menu_item>
        <.bc_navigation_menu_link href="/about">About</.bc_navigation_menu_link>
      </.bc_navigation_menu_list>
    </.bc_navigation_menu>
  ```

  Full reference: docs/examples.md#navigation-menu

  ## Notes

    Each trigger owns its popover through the required `:content` slot, inside the same `<li>`.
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

  # One dropdown trigger: a list item whose button controls its own panel.
  attr(:controls, :string, required: true, doc: "Id of the popover this trigger controls.")
  attr(:align, :string, default: nil, doc: "Align the popover with its trigger.")
  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)
  slot(:content, required: true, doc: "Panel rendered inside this item's li.")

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
      <div
        id={@controls}
        data-popover
        data-align={@align}
        aria-hidden="true"
        inert
      >
        {render_slot(@content)}
      </div>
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

  # The link list inside one trigger's popover.
  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_navigation_menu_panel(assigns) do
    ~H"""
    <ul class={classes([@class])} {@rest}>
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
