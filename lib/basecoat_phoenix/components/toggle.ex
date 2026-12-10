defmodule BasecoatPhoenix.Components.Toggle do
  @moduledoc """
  Basecoat toggle: a native checkbox or radio styled as a button.

  ## Usage

  ```heex
    <.bc_toggle name="bold" value="bold">Bold</.bc_toggle>
    <.bc_toggle name="italic" value="italic" checked variant="outline">Italic</.bc_toggle>
    <.bc_toggle name="strike" value="strike" variant="ghost" size="sm">Strike</.bc_toggle>
    <.bc_toggle type="radio" name="align" value="left" checked>Left</.bc_toggle>
  ```

  Full reference: docs/examples.md#toggle
  """
  use Phoenix.Component
  import BasecoatPhoenix.Components.Semantic, only: [classes: 1]
  alias BasecoatPhoenix.Field

  attr(:id, :string, default: nil)
  attr(:name, :string, default: nil)
  attr(:value, :any, default: nil)

  attr(:type, :string,
    default: "checkbox",
    doc: "Native input type; radio submits one value per group."
  )

  attr(:checked, :boolean, default: false, doc: "This toggle is on.")
  attr(:disabled, :boolean, default: false)
  attr(:variant, :string, default: nil, doc: "Upstream toggle style.")
  attr(:size, :string, default: nil, doc: "Toggle size.")
  attr(:field, :any, default: nil)
  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_toggle(assigns) do
    resolved = Field.resolve(assigns.field, id: assigns.id, name: assigns.name)

    assigns =
      assigns
      |> assign(:resolved, resolved)
      |> assign(:checked?, assigns.checked or truthy(assigns.field && assigns.field.value))

    ~H"""
    <label
      class={classes(["btn", @class])}
      data-variant={@variant}
      data-size={@size}
      {@rest}
    >
      <input
        type={@type}
        id={@resolved.id}
        name={@resolved.name}
        value={@value}
        checked={@checked?}
        disabled={@disabled}
      />
      {render_slot(@inner_block)}
    </label>
    """
  end

  defp truthy(nil), do: false
  defp truthy(false), do: false
  defp truthy(""), do: false
  defp truthy("false"), do: false
  defp truthy(_), do: true
end
