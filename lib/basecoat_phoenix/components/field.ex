defmodule BasecoatPhoenix.Components.Field do
  @moduledoc """
  Basecoat field layout: fieldset, field, label, description, and error.

  ## Usage

  ```heex
    <.bc_fieldset legend="Notification preferences">
      <.bc_field>
        <.bc_field_label for="digest">Weekly digest</.bc_field_label>
        <.bc_native_select
          id="digest"
          name="digest"
          options={[
            %{value: "daily", label: "Daily"},
            %{value: "weekly", label: "Weekly"},
            %{value: "never", label: "Never"}
          ]}
        />
      </.bc_field>
    </.bc_fieldset>
  ```

  Full reference: docs/examples.md#fieldset

  ## Notes

    Use `bc_field` for one row: label, control, and optional description or error.
  """
  use Phoenix.Component
  import BasecoatPhoenix.Components.Semantic

  attr(:legend, :string, default: nil, doc: "Legend text for the fieldset.")
  attr(:as, :string, default: "fieldset", doc: "Root element; div renders a role=group wrapper.")
  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_fieldset(assigns) do
    ~H"""
    <fieldset :if={@as == "fieldset"} class={classes(["fieldset", @class])} {@rest}>
      <legend :if={@legend}>{@legend}</legend>
      {render_slot(@inner_block)}
    </fieldset>
    <div :if={@as != "fieldset"} role="group" class={classes(["fieldset", @class])} {@rest}>
      <legend :if={@legend}>{@legend}</legend>
      {render_slot(@inner_block)}
    </div>
    """
  end

  attr(:orientation, :string, default: nil, doc: "Put the label beside the control.")
  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_field(assigns) do
    ~H"""
    <div
      role="group"
      class={classes(["field", @class])}
      data-orientation={@orientation}
      {@rest}
    >
      {render_slot(@inner_block)}
    </div>
    """
  end

  attr(:for, :string, default: nil, doc: "Id of the control this label describes.")
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_field_label(assigns) do
    ~H"""
    <label for={@for} {@rest}>{render_slot(@inner_block)}</label>
    """
  end

  attr(:id, :string, required: true)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_field_description(assigns) do
    ~H"""
    <p id={"#{@id}-description"} {@rest}>{render_slot(@inner_block)}</p>
    """
  end

  attr(:id, :string, required: true)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_field_error(assigns) do
    ~H"""
    <p
      id={"#{@id}-error"}
      role="alert"
      {@rest}
    >
      {render_slot(@inner_block)}
    </p>
    """
  end
end
