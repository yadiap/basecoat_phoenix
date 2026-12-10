defmodule BasecoatPhoenix.Components.Input do
  @moduledoc """
  Basecoat text input.
  """
  use Phoenix.Component
  import BasecoatPhoenix.Components.Semantic, only: [classes: 1]
  alias BasecoatPhoenix.Field

  attr(:id, :string, default: nil)
  attr(:name, :string, default: nil)
  attr(:type, :string, default: "text", doc: "Native input type.")
  attr(:value, :any, default: nil, doc: "Initial value.")
  attr(:placeholder, :string, default: nil, doc: "Placeholder text.")
  attr(:field, :any, default: nil, doc: "Ecto field; derives id, name, value, and invalid state.")
  attr(:errors, :list, default: [], doc: "Error strings rendered by the helper path.")
  attr(:invalid, :boolean, default: false, doc: "Set aria-invalid and the error styling.")
  attr(:describedby, :string, default: nil, doc: "Ids of elements describing the control.")

  attr(:has_description, :boolean,
    default: false,
    doc: "Point the control at a description with its own id."
  )

  attr(:class, :string, default: nil)
  attr(:rest, :global)

  def bc_input(assigns) do
    resolved =
      Field.resolve(assigns.field,
        id: assigns.id,
        name: assigns.name,
        value: assigns.value,
        errors: assigns.errors,
        describedby: assigns.describedby,
        has_description: assigns.has_description,
        invalid: assigns.invalid
      )

    assigns = assign(assigns, :resolved, resolved)

    ~H"""
    <input
      type={@type}
      name={@resolved.name}
      id={@resolved.id}
      value={@resolved.value}
      placeholder={@placeholder}
      aria-invalid={@resolved.invalid? && "true"}
      aria-describedby={@resolved.describedby}
      class={classes(["input", @class])}
      {@rest}
    />
    """
  end
end
