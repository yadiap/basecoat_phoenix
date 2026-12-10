defmodule BasecoatPhoenix.Components.Button do
  @moduledoc """
  Basecoat button. Renders `<button>` or, with `href`, `<a>`.
  """
  use Phoenix.Component
  import BasecoatPhoenix.Components.Semantic, only: [classes: 1]

  attr(:variant, :string, default: nil, doc: "Visual style. Omit for the primary button.")

  attr(:size, :string,
    default: nil,
    doc: "Button size; icon sizes take an icon and an aria-label."
  )

  attr(:type, :string, default: "button", doc: "Native button type. Defaults to button.")
  attr(:href, :string, default: nil, doc: "Render an anchor instead of a button.")
  attr(:disabled, :boolean, default: false, doc: "Applies to the button form only.")
  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_button(assigns) do
    ~H"""
    <a
      :if={@href}
      href={@href}
      class={classes(["btn", @class])}
      data-variant={default(@variant, "primary")}
      data-size={default(@size, "default")}
      {@rest}
    >{render_slot(@inner_block)}</a>
    <button
      :if={!@href}
      type={@type}
      class={classes(["btn", @class])}
      data-variant={default(@variant, "primary")}
      data-size={default(@size, "default")}
      disabled={@disabled}
      {@rest}
    >{render_slot(@inner_block)}</button>
    """
  end

  defp default(nil, _default), do: nil
  defp default(value, value), do: nil
  defp default(value, _default), do: value
end
