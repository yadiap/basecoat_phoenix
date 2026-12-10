defmodule BasecoatPhoenix.Components.Questionnaire do
  @moduledoc """
  Basecoat questionnaire: a native form with one fieldset per question and a
  footer for navigation or submission. Step behavior belongs to the app.

  ## Usage

  ```heex
    <.bc_questionnaire action="/survey" method="post">
      <.bc_questionnaire_question legend="What should we review?">
        <.bc_questionnaire_choice type="radio" name="review" value="code" checked>
          Code
          <:shortcut>1</:shortcut>
        </.bc_questionnaire_choice>
        <.bc_questionnaire_choice type="radio" name="review" value="docs">
          Documentation
        </.bc_questionnaire_choice>
      </.bc_questionnaire_question>
      <.bc_questionnaire_footer>
        <.bc_button type="submit" class="ms-auto">Submit</.bc_button>
      </.bc_questionnaire_footer>
    </.bc_questionnaire>
  ```

  Full reference: docs/examples.md#questionnaire

  ## Notes

    Step navigation, validation, and keyboard shortcuts belong to the app.
  """
  use Phoenix.Component
  import BasecoatPhoenix.Components.Semantic, only: [classes: 1]

  attr(:action, :string, default: nil)
  attr(:method, :string, default: "post", doc: "Native form method.")
  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_questionnaire(assigns) do
    ~H"""
    <form
      action={@action}
      method={@method}
      class={classes(["questionnaire", @class])}
      {@rest}
    >
      {render_slot(@inner_block)}
    </form>
    """
  end

  attr(:legend, :string, required: true)
  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_questionnaire_question(assigns) do
    ~H"""
    <fieldset class={classes([@class])} {@rest}>
      <legend>{@legend}</legend>
      {render_slot(@inner_block)}
    </fieldset>
    """
  end

  attr(:type, :string, default: "radio", doc: "Native input type for the choice.")
  attr(:name, :string, required: true)
  attr(:value, :any, required: true)
  attr(:checked, :boolean, default: false)
  attr(:disabled, :boolean, default: false)
  attr(:required, :boolean, default: false, doc: "Mark the control required.")
  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)
  slot(:shortcut, doc: "Keyboard hint rendered in a kbd.")

  def bc_questionnaire_choice(assigns) do
    ~H"""
    <label class={classes([@class])} {@rest}>
      <input
        class="input"
        type={@type}
        name={@name}
        value={@value}
        checked={@checked}
        disabled={@disabled}
        required={@required}
      />
      <span>{render_slot(@inner_block)}</span>
      <kbd :if={@shortcut != []}>{render_slot(@shortcut)}</kbd>
    </label>
    """
  end

  attr(:class, :string, default: nil)
  attr(:rest, :global)
  slot(:inner_block, required: true)

  def bc_questionnaire_footer(assigns) do
    ~H"""
    <footer class={classes([@class])} {@rest}>{render_slot(@inner_block)}</footer>
    """
  end
end
