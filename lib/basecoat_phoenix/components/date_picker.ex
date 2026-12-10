defmodule BasecoatPhoenix.Components.DatePicker do
  @moduledoc """
  Basecoat date picker: a date or date range chosen from a calendar in a
  popover. Ids follow the upstream `ID-value`, `ID-trigger`, and `ID-popup`
  pattern.

  Requires Flatpickr and Basecoat's date-picker script on the page; the
  installer vendors both with `mix basecoat.install --datepicker`. Without
  them the markup renders but nothing initializes.

  Selecting a day fires `input` and `change` on the hidden date input, so the
  picker submits and validates like any other field. Pass `end_name` for a
  range, `label` for the field layout, and `text` for the text-editor layout.

  ## Usage

  ```heex
    <.bc_date_picker id="pick" name="pick" />

    <.bc_date_picker id="basic" name="basic" label="Date" stay_open />

    <.bc_date_picker id="range" name="range-start" end_name="range-end" label="Date range" />

    <.bc_date_picker id="subscription" name="subscription" label="Subscription date" text format="F d, Y" />
  ```

  Full reference: docs/examples.md#date-picker

  ## Notes

    Requires `mix basecoat.install --datepicker`. The hidden input submits and validates like any other field.
  """
  use Phoenix.Component
  import BasecoatPhoenix.Components.Semantic, only: [classes: 1]

  attr(:id, :string, required: true)
  attr(:name, :string, required: true)

  attr(:value, :string,
    default: nil,
    doc: "Initial date; see bc_calendar for the accepted format."
  )

  attr(:end_name, :string, default: nil, doc: "Name of the second field for a range.")
  attr(:end_value, :string, default: nil, doc: "Initial end date for a range.")
  attr(:label, :string, default: nil, doc: "Accessible name for the trigger.")
  attr(:placeholder, :string, default: "Pick a date", doc: "Text shown before a date is picked.")
  attr(:format, :string, default: nil, doc: "Flatpickr date format for the displayed value.")

  attr(:text, :boolean,
    default: false,
    doc: "Render a plain text input instead of a calendar trigger."
  )

  attr(:text_value, :string, default: nil, doc: "Value used by the text input form.")
  attr(:stay_open, :boolean, default: false, doc: "Keep the popup open after picking a date.")
  attr(:class, :string, default: nil)
  attr(:rest, :global)

  def bc_date_picker(assigns) do
    if assigns.text && is_nil(assigns.format) do
      raise ArgumentError, "bc_date_picker text mode requires format"
    end

    ~H"""
    <div
      id={@id}
      class={classes(["date-picker", @label && "field", @class])}
      data-stay-open={@stay_open && ""}
      phx-hook="BasecoatState"
      {@rest}
    >
      <label :if={@label} for={"#{@id}-trigger"}>{@label}</label>
      <input type="date" name={@name} id={"#{@id}-value"} value={@value} hidden />
      <input
        :if={@end_name}
        type="date"
        name={@end_name}
        id={"#{@id}-end"}
        value={@end_value}
        hidden
      />
      <%= if @text do %>
        <div class="input-group">
          <input
            type="text"
            id={"#{@id}-text"}
            data-date-format={@format}
            value={@text_value}
            placeholder={@text_value || @placeholder}
          />
          <div class="popover" data-align="end">
            <button
              class="btn"
              aria-label="Choose date"
              data-size="icon-xs"
              type="button"
              id={"#{@id}-trigger"}
              data-variant="ghost"
              aria-haspopup="dialog"
              aria-controls={"#{@id}-popup"}
              aria-expanded="false"
            >{calendar_svg()}</button>
            <div
              id={"#{@id}-popup"}
              data-popover
              role="dialog"
              aria-label={@label || @placeholder}
              data-align="end"
              aria-hidden="true"
              class="w-max max-w-[min(90vw,40rem)] p-0"
            >
              <div class="calendar"></div>
            </div>
          </div>
        </div>
      <% else %>
        <div class="popover">
          <button
            class={
              classes([
                "btn w-full font-normal",
                if(@label, do: "justify-start"),
                if(!@label, do: "justify-between data-empty:text-muted-foreground")
              ])
            }
            type="button"
            id={"#{@id}-trigger"}
            data-variant="outline"
            aria-haspopup="dialog"
            aria-controls={"#{@id}-popup"}
            aria-expanded="false"
            aria-describedby={@label && "#{@id}-selection"}
          >
            <%= if @end_name do %>
              {calendar_svg()}
            <% end %>
            <span id={@label && "#{@id}-selection"} data-date-format={@format}>{@placeholder}</span>
            <%= if !@label && !@end_name do %>
              {chevron_svg()}
            <% end %>
          </button>
          <div
            id={"#{@id}-popup"}
            data-popover
            role="dialog"
            aria-label={@label || @placeholder}
            data-align={@end_name && "center"}
            aria-hidden="true"
            class="w-max max-w-[min(90vw,40rem)] p-0"
          >
            <div class="calendar">
              <input hidden />
            </div>
          </div>
        </div>
      <% end %>
    </div>
    """
  end

  defp chevron_svg do
    Phoenix.HTML.raw("""
    <svg aria-hidden="true" class="size-4" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="m6 9 6 6 6-6" /></svg>
    """)
  end

  defp calendar_svg do
    Phoenix.HTML.raw("""
    <svg aria-hidden="true" class="size-4" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M8 2v3" /><path d="M16 2v3" /><rect x="3" y="3" width="18" height="18" rx="2" /><path d="M3 9h18" /></svg>
    """)
  end
end
