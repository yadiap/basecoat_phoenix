defmodule BasecoatPhoenix.Components.Resizable do
  @moduledoc """
  Basecoat resizable: two panels separated by a handle you can drag or adjust
  with the keyboard. The runtime makes the separator focusable and updates
  `aria-valuenow` as the size changes.

  ## Usage

  ```heex
    <.bc_resizable id="workspace" size={25} class="rounded-lg border" style="height: 200px">
      <.bc_resizable_panel id="one">
        <div class="flex h-full items-center justify-center p-6">One</div>
      </.bc_resizable_panel>
      <.bc_resizable_separator controls="one" label="One" />
      <.bc_resizable_panel>
        <div class="flex h-full items-center justify-center p-6">Two</div>
      </.bc_resizable_panel>
    </.bc_resizable>
  ```

  Full reference: docs/examples.md#resizable

  ## Notes

    The separator is focusable, and Basecoat updates `aria-valuenow` while dragging.
  """
  use Phoenix.Component
  import BasecoatPhoenix.Components.Semantic, only: [classes: 1]

  # The group. `size` is the primary panel's starting percentage (0-100) and
  # applies before JavaScript loads; it defaults to 50.
  attr(:id, :string, required: true)
  attr(:size, :integer, default: nil, doc: "Initial size of the second panel, in percent.")
  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_resizable(assigns) do
    caller_style = assigns.rest[:style]
    rest = Map.delete(assigns.rest, :style)

    # Style declarations join with "; ", not the " " classes/1 uses.
    style =
      [assigns.size && "--resizable-size: #{assigns.size}", caller_style]
      |> Enum.reject(&is_nil/1)
      |> Enum.join("; ")
      |> case do
        "" -> nil
        style -> style
      end

    assigns = assign(assigns, style: style, rest: rest)

    ~H"""
    <div
      id={@id}
      class={classes(["resizable", @class])}
      style={@style}
      phx-hook="BasecoatState"
      {@rest}
    >
      {render_slot(@inner_block)}
    </div>
    """
  end

  # One panel. Give the primary panel the id the separator names.
  attr(:id, :string, default: nil)
  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_resizable_panel(assigns) do
    ~H"""
    <div id={@id} class={classes([@class])} {@rest}>{render_slot(@inner_block)}</div>
    """
  end

  # The handle between two panels. Name the primary panel with `label` or
  # `labelledby`; `aria-orientation="horizontal"` stacks the panels.
  attr(:controls, :string, required: true, doc: "Id of the panel this separator resizes.")
  attr(:label, :string, default: nil, doc: "Accessible name for the separator.")

  attr(:labelledby, :string,
    default: nil,
    doc: "Element that labels the separator instead of label."
  )

  attr(:orientation, :string, default: nil, doc: "Set the separator axis.")
  attr(:class, :string, default: nil)
  attr(:rest, :global)

  def bc_resizable_separator(assigns) do
    unless assigns.orientation in [nil, "horizontal", "vertical"] do
      raise ArgumentError, "unknown resizable orientation: #{assigns.orientation}"
    end

    ~H"""
    <div
      role="separator"
      aria-label={@label}
      aria-labelledby={@labelledby}
      aria-controls={@controls}
      aria-orientation={if @orientation == "horizontal", do: "horizontal"}
      class={classes([@class])}
      {@rest}
    >
    </div>
    """
  end
end
