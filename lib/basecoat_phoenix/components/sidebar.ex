defmodule BasecoatPhoenix.Components.Sidebar do
  @moduledoc """
  Basecoat sidebar: a native `<aside>` whose state Basecoat owns.

  `bc_sidebar_trigger` calls `toggle()` on the sidebar it names, through
  `basecoat_live.js`.

  ## Placement

  Basecoat styles `.sidebar > nav`, so `bc_sidebar_header`,
  `bc_sidebar_content`, and `bc_sidebar_footer` must be direct children of
  `bc_sidebar_nav`. The sidebar itself must be a sibling of the content
  wrapper: the element that immediately follows it receives the desktop
  margin, which keeps the fixed sidebar from covering the page.

      <.bc_sidebar id="app-sidebar">
        <.bc_sidebar_nav label="Main">
          <.bc_sidebar_header>Acme</.bc_sidebar_header>
          <.bc_sidebar_content>...</.bc_sidebar_content>
          <.bc_sidebar_footer>Account</.bc_sidebar_footer>
        </.bc_sidebar_nav>
      </.bc_sidebar>

      <main>
        <.bc_sidebar_trigger sidebar="app-sidebar">Menu</.bc_sidebar_trigger>
      </main>

  ## Usage

  ```heex
    <.bc_sidebar id="app-sidebar" side="left">
      <.bc_sidebar_nav label="Main">
        <.bc_sidebar_header>
          <.bc_button href="/" variant="ghost">Acme</.bc_button>
        </.bc_sidebar_header>
        <.bc_sidebar_content>
          <.bc_sidebar_group id="projects-group" label="Projects">
            <.bc_sidebar_menu>
              <.bc_sidebar_menu_item>
                <.bc_sidebar_menu_button href="/projects" active><span>All projects</span></.bc_sidebar_menu_button>
              </.bc_sidebar_menu_item>
              <.bc_sidebar_menu_item>
                <.bc_sidebar_menu_button href="/projects/new"><span>New project</span></.bc_sidebar_menu_button>
              </.bc_sidebar_menu_item>
            </.bc_sidebar_menu>
          </.bc_sidebar_group>
          <.bc_sidebar_group id="team-group" label="Team">
            <.bc_sidebar_menu>
              <.bc_sidebar_menu_item>
                <.bc_sidebar_menu_sub id="members" label="Members">
                  <.bc_sidebar_menu_item>
                    <.bc_sidebar_menu_button href="/team/ada"><span>Ada</span></.bc_sidebar_menu_button>
                  </.bc_sidebar_menu_item>
                </.bc_sidebar_menu_sub>
              </.bc_sidebar_menu_item>
            </.bc_sidebar_menu>
          </.bc_sidebar_group>
        </.bc_sidebar_content>
        <.bc_sidebar_footer>
          <.bc_theme_switcher />
        </.bc_sidebar_footer>
      </.bc_sidebar_nav>
    </.bc_sidebar>

    <main>
      <.bc_sidebar_trigger sidebar="app-sidebar">Menu</.bc_sidebar_trigger>
      <h1>Content</h1>
    </main>
  ```

  Full reference: docs/examples.md#sidebar

  ## Notes

    Render `bc_sidebar` as a sibling before the content wrapper: the wrapper receives the desktop margin.
  """
  use Phoenix.Component
  import BasecoatPhoenix.Components.Semantic, only: [classes: 1]

  @sides ~w(left right)

  attr(:id, :string, required: true)
  attr(:side, :string, default: "left", doc: "Viewport edge the sidebar sits on.")
  attr(:initial_open, :string, default: nil, doc: "Desktop state on mount.")
  attr(:initial_mobile_open, :string, default: nil, doc: "Mobile state on mount.")
  attr(:breakpoint, :any, default: nil, doc: "Width below which the sidebar behaves as mobile.")
  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_sidebar(assigns) do
    unless assigns.side in @sides do
      raise ArgumentError,
            "bc_sidebar expects side to be one of #{Enum.join(@sides, ", ")}, got: #{inspect(assigns.side)}"
    end

    assigns = assign(assigns, :closed, assigns.initial_open == "false")

    ~H"""
    <aside
      id={@id}
      class={classes(["sidebar", @class])}
      data-side={@side}
      data-initial-open={@initial_open}
      data-initial-mobile-open={@initial_mobile_open}
      data-breakpoint={@breakpoint}
      aria-hidden={if @closed, do: "true", else: "false"}
      inert={@closed}
      phx-hook="BasecoatState"
      {@rest}
    >
      {render_slot(@inner_block)}
    </aside>
    """
  end

  attr(:label, :string, default: nil, doc: "Accessible name for the navigation.")
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_sidebar_nav(assigns) do
    ~H"""
    <nav aria-label={@label} {@rest}>{render_slot(@inner_block)}</nav>
    """
  end

  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_sidebar_header(assigns) do
    ~H"""
    <header {@rest}>{render_slot(@inner_block)}</header>
    """
  end

  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_sidebar_content(assigns) do
    ~H"""
    <section class={classes(["scrollbar", "scrollbar-thin", @class])} {@rest}>
      {render_slot(@inner_block)}
    </section>
    """
  end

  attr(:id, :string, required: true)
  attr(:label, :string, required: true, doc: "Accessible name for the navigation.")
  attr(:as, :string, default: "h3")
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_sidebar_group(assigns) do
    ~H"""
    <div role="group" aria-labelledby={@id} {@rest}>
      <.dynamic_tag tag_name={@as} id={@id}>{@label}</.dynamic_tag>
      {render_slot(@inner_block)}
    </div>
    """
  end

  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_sidebar_menu(assigns) do
    ~H"""
    <ul {@rest}>{render_slot(@inner_block)}</ul>
    """
  end

  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_sidebar_menu_item(assigns) do
    ~H"""
    <li {@rest}>{render_slot(@inner_block)}</li>
    """
  end

  attr(:href, :string, default: nil)
  attr(:variant, :string, default: nil)
  attr(:size, :string, default: nil)
  attr(:active, :boolean, default: false, doc: "Mark the link as the current page.")
  attr(:disabled, :boolean, default: false)
  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_sidebar_menu_button(assigns) do
    ~H"""
    <a
      :if={@href}
      href={@href}
      class={@class}
      data-variant={@variant}
      data-size={@size}
      data-active={@active && "true"}
      aria-disabled={@disabled && "true"}
      {@rest}
    >{render_slot(@inner_block)}</a>
    <button
      :if={!@href}
      type="button"
      class={@class}
      data-variant={@variant}
      data-size={@size}
      data-active={@active && "true"}
      disabled={@disabled}
      {@rest}
    >{render_slot(@inner_block)}</button>
    """
  end

  attr(:id, :string, required: true)
  attr(:label, :string, required: true, doc: "Accessible name for the navigation.")
  attr(:open, :boolean, default: false, doc: "Start this menu expanded.")
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_sidebar_menu_sub(assigns) do
    ~H"""
    <details id={@id} open={@open} {@rest}>
      <summary aria-controls={"#{@id}-content"}><span>{@label}</span></summary>
      <ul id={"#{@id}-content"}>{render_slot(@inner_block)}</ul>
    </details>
    """
  end

  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_sidebar_footer(assigns) do
    ~H"""
    <footer {@rest}>{render_slot(@inner_block)}</footer>
    """
  end

  attr(:sidebar, :string, required: true, doc: "Id of the sidebar this trigger toggles.")
  attr(:variant, :string, default: "outline")
  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_sidebar_trigger(assigns) do
    ~H"""
    <button
      type="button"
      class={classes(["btn", @class])}
      aria-controls={@sidebar}
      data-variant={@variant}
      data-basecoat-sidebar-toggle={@sidebar}
      {@rest}
    >{render_slot(@inner_block)}</button>
    """
  end
end
