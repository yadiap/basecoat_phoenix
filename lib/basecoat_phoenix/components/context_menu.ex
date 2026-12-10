defmodule BasecoatPhoenix.Components.ContextMenu do
  @moduledoc """
  Basecoat context menu: a focusable target that opens a native popover menu
  on right-click, or on Shift+F10 and the Menu key. Ids follow the upstream
  `ID-target` and `ID-menu` pattern.

  ## Usage

  ```heex
    <.bc_context_menu id="canvas">
      <.bc_context_menu_target id="canvas" class="flex h-40 items-center justify-center rounded-xl border border-dashed">
        Right click here
      </.bc_context_menu_target>
      <.bc_context_menu_content id="canvas" class="w-40">
        <.bc_context_menu_group>
          <.bc_context_menu_item>
            <span>Back</span>
            <.bc_context_menu_shortcut>⌘[</.bc_context_menu_shortcut>
          </.bc_context_menu_item>
          <.bc_context_menu_item disabled>Forward</.bc_context_menu_item>
        </.bc_context_menu_group>
        <.bc_context_menu_separator />
        <.bc_context_menu_group id="canvas-people" label="People">
          <.bc_context_menu_checkbox_item checked>Show Bookmarks Bar</.bc_context_menu_checkbox_item>
          <.bc_context_menu_radio_item checked>Andy</.bc_context_menu_radio_item>
          <.bc_context_menu_item variant="destructive" data-inset phx-click="delete">Delete</.bc_context_menu_item>
        </.bc_context_menu_group>
      </.bc_context_menu_content>
    </.bc_context_menu>
  ```

  Full reference: docs/examples.md#context-menu

  ## Notes

    Opens on right-click, Shift+F10, or the Menu key. Basecoat owns the open state.
  """
  use Phoenix.Component
  import BasecoatPhoenix.Components.Semantic, only: [classes: 1]

  attr(:id, :string, required: true)
  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_context_menu(assigns) do
    ~H"""
    <div id={@id} class={classes(["context-menu", @class])} phx-hook="BasecoatState" {@rest}>
      {render_slot(@inner_block)}
    </div>
    """
  end

  attr(:id, :string, required: true)
  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_context_menu_target(assigns) do
    ~H"""
    <div
      id={"#{@id}-target"}
      tabindex="0"
      aria-controls={"#{@id}-menu"}
      class={classes([@class])}
      {@rest}
    >
      {render_slot(@inner_block)}
    </div>
    """
  end

  attr(:id, :string, required: true)
  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_context_menu_content(assigns) do
    ~H"""
    <div
      id={"#{@id}-menu"}
      role="menu"
      aria-labelledby={"#{@id}-target"}
      popover="manual"
      hidden
      class={classes([@class])}
      {@rest}
    >
      {render_slot(@inner_block)}
    </div>
    """
  end

  attr(:id, :string, default: nil)
  attr(:label, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_context_menu_group(assigns) do
    ~H"""
    <div role="group" aria-labelledby={@id} {@rest}>
      <div :if={@label} data-group-label aria-hidden="true" id={@id}>{@label}</div>
      {render_slot(@inner_block)}
    </div>
    """
  end

  attr(:disabled, :boolean, default: false)
  attr(:variant, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_context_menu_item(assigns) do
    ~H"""
    <div role="menuitem" aria-disabled={@disabled && "true"} data-variant={@variant} {@rest}>
      {render_slot(@inner_block)}
    </div>
    """
  end

  attr(:checked, :boolean, default: false)
  attr(:disabled, :boolean, default: false)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_context_menu_checkbox_item(assigns) do
    ~H"""
    <div
      role="menuitemcheckbox"
      aria-checked={to_string(@checked)}
      aria-disabled={@disabled && "true"}
      {@rest}
    >
      <span data-indicator aria-hidden="true">{indicator_svg()}</span>
      {render_slot(@inner_block)}
    </div>
    """
  end

  attr(:checked, :boolean, default: false)
  attr(:disabled, :boolean, default: false)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_context_menu_radio_item(assigns) do
    ~H"""
    <div
      role="menuitemradio"
      aria-checked={to_string(@checked)}
      aria-disabled={@disabled && "true"}
      {@rest}
    >
      <span data-indicator aria-hidden="true">{indicator_svg()}</span>
      {render_slot(@inner_block)}
    </div>
    """
  end

  attr(:rest, :global)

  def bc_context_menu_separator(assigns) do
    ~H"""
    <hr role="separator" {@rest} />
    """
  end

  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_context_menu_shortcut(assigns) do
    ~H"""
    <kbd {@rest}>{render_slot(@inner_block)}</kbd>
    """
  end

  # Upstream repeats this check icon inside every checkbox and radio indicator.
  defp indicator_svg do
    Phoenix.HTML.raw("""
    <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M20 6 9 17l-5-5" /></svg>
    """)
  end
end
