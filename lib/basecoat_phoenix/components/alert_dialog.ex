defmodule BasecoatPhoenix.Components.AlertDialog do
  @moduledoc """
  Basecoat alert dialog: a native `<dialog class="alert-dialog">` that
  interrupts with a title, an optional description, and explicit actions.

  There is no close button and no backdrop close: the user must choose an
  action, as upstream requires.

  ## Usage

  ```heex
    <.bc_alert_dialog_trigger dialog="delete-account" variant="destructive">
      Delete account
    </.bc_alert_dialog_trigger>

    <.bc_alert_dialog
      id="delete-account"
      title="Are you absolutely sure?"
      description="This action cannot be undone."
    >
      <:footer>
        <.bc_button variant="outline" data-basecoat-dialog-close>Cancel</.bc_button>
        <.bc_button variant="destructive" phx-click="delete_account">Delete</.bc_button>
      </:footer>
    </.bc_alert_dialog>
  ```

  Full reference: docs/examples.md#alert-dialog

  ## Notes

    There is no close button and no backdrop close, so always render a cancel action.
  """
  use Phoenix.Component
  import BasecoatPhoenix.Components.Semantic, only: [classes: 1]

  attr(:id, :string, required: true)
  attr(:title, :string, required: true)
  attr(:description, :string, default: nil)
  attr(:size, :string, default: nil, doc: "Tighten the dialog padding with sm.")

  attr(:open, :boolean,
    default: false,
    doc: "Render the dialog open on mount; the client owns it afterwards."
  )

  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:figure)
  slot(:footer, doc: "Actions the user must pick between.")

  def bc_alert_dialog(assigns) do
    ~H"""
    <dialog
      id={@id}
      class={classes(["alert-dialog", @class])}
      data-size={@size}
      aria-labelledby={"#{@id}-title"}
      aria-describedby={@description && "#{@id}-description"}
      open={@open}
      phx-hook="BasecoatState"
      {@rest}
    >
      <div>
        <header>
          <figure :if={@figure != []}>{render_slot(@figure)}</figure>
          <h2 id={"#{@id}-title"}>{@title}</h2>
          <p :if={@description} id={"#{@id}-description"}>{@description}</p>
        </header>
        <footer :if={@footer != []}>{render_slot(@footer)}</footer>
      </div>
    </dialog>
    """
  end

  attr(:dialog, :string, required: true, doc: "Id of the dialog this trigger opens.")
  attr(:variant, :string, default: "outline")
  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_alert_dialog_trigger(assigns) do
    ~H"""
    <button
      type="button"
      class={classes(["btn", @class])}
      data-variant={@variant}
      data-basecoat-dialog-open={@dialog}
      {@rest}
    >{render_slot(@inner_block)}</button>
    """
  end
end
