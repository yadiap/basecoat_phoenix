defmodule BasecoatPhoenix.Components.Input do
  @moduledoc """
  Basecoat text input.

  ## Usage

  ```heex
    <.bc_label for="name">Name</.bc_label>

    <.bc_field>
      <.bc_field_label for="name">Name</.bc_field_label>
      <.bc_input id="name" name="name" placeholder="Ada Lovelace" />
      <.bc_field_description id="name">How it appears on your profile.</.bc_field_description>
    </.bc_field>

    <.bc_field>
      <.bc_field_label for="bio">Bio</.bc_field_label>
      <.bc_textarea id="bio" name="bio" placeholder="Tell us about yourself" />
    </.bc_field>

    <.bc_field>
      <.bc_field_label for="email">Email</.bc_field_label>
      <.bc_input id="email" name="email" type="email" invalid />
      <.bc_field_error id="email">Enter a valid email address.</.bc_field_error>
    </.bc_field>
  ```

  Full reference: docs/examples.md#label-input-textarea

  ## Notes

    Pass `field={@form[:name]}` to derive id, name, value, and error state.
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
