defmodule BasecoatPhoenix.Components.Calendar do
  @moduledoc """
  Basecoat calendar: a keyboard-accessible date grid built on Flatpickr.

  Requires Flatpickr and Basecoat's date-picker script on the page; the
  installer vendors both with `mix basecoat.install --datepicker`. Without
  them the markup renders but no calendar initializes.

  Selecting a day fires `input` and `change` on the hidden input, so a named
  calendar submits and validates like any other field. Options that need
  JavaScript — range mode, default dates, disabled dates — are set by calling
  `basecoat.calendar(root, options)` yourself; the component covers the
  options Flatpickr reads from data attributes.

  ## Usage

  ```heex
    <.bc_calendar id="trip" name="trip" class="rounded-lg border" />

    <.bc_calendar id="archive" name="archive" month_selector="dropdown" locale="fr" />
  ```

  Full reference: docs/examples.md#calendar

  ## Notes

    Requires `mix basecoat.install --datepicker`; the Flatpickr script must be on the page.
  """
  use Phoenix.Component
  import BasecoatPhoenix.Components.Semantic, only: [classes: 1]

  attr(:id, :string, required: true)
  attr(:name, :string, default: nil, doc: "Form field name; omit to render outside a form.")
  attr(:value, :string, default: nil, doc: "Initial date as a string Flatpickr can parse.")
  attr(:locale, :string, default: nil, doc: "Flatpickr locale code, for example en or de.")

  attr(:month_selector, :string,
    default: nil,
    doc: "Swap the month header for a select with dropdown."
  )

  attr(:class, :string, default: nil)
  attr(:rest, :global)

  def bc_calendar(assigns) do
    ~H"""
    <div
      id={@id}
      class={classes(["calendar", @class])}
      phx-hook="BasecoatState"
      {@rest}
    >
      <input
        hidden
        name={@name}
        value={@value}
        data-locale={@locale}
        data-month-selector-type={@month_selector}
      />
    </div>
    """
  end
end
