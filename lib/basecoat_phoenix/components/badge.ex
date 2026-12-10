defmodule BasecoatPhoenix.Components.Badge do
  @moduledoc """
  Basecoat badge. Omit the variant for the primary style.

  ## Usage

  ```heex
    <.bc_badge>New</.bc_badge>
    <.bc_badge variant="secondary">Draft</.bc_badge>
    <.bc_badge variant="destructive">Failed</.bc_badge>
    <.bc_badge variant="outline">v1.3.0</.bc_badge>
    <.bc_badge variant="ghost">Beta</.bc_badge>
    <.bc_badge variant="link">Docs</.bc_badge>
  ```

  Full reference: docs/examples.md#badge
  """
  use Phoenix.Component
  import BasecoatPhoenix.Components.Semantic, only: [classes: 1]

  attr(:variant, :string, default: nil, doc: "Badge style; omit for the primary style.")
  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_badge(assigns) do
    ~H"""
    <span class={classes(["badge", @class])} data-variant={variant(@variant)} {@rest}>
      {render_slot(@inner_block)}
    </span>
    """
  end

  defp variant(nil), do: nil
  defp variant("primary"), do: nil
  defp variant(value), do: value
end
