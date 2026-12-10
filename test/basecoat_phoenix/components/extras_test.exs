defmodule BasecoatPhoenix.Components.ExtrasFixture do
  @moduledoc false
  use Phoenix.Component
  import BasecoatPhoenix.Components.Questionnaire
  import BasecoatPhoenix.Components.ScrollArea
  import BasecoatPhoenix.Components.MessageScroller

  def questionnaire(assigns) do
    ~H"""
    <.bc_questionnaire action="/survey" method="post" class="max-w-md">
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
        <button class="btn ms-auto" type="submit">Submit</button>
      </.bc_questionnaire_footer>
    </.bc_questionnaire>
    """
  end

  def scroll_area(assigns) do
    ~H"""
    <.bc_scroll_area label="Release notes" class="h-72 w-48" thin>
      <p>v1.2.0</p>
    </.bc_scroll_area>
    """
  end

  def message_scroller(assigns) do
    ~H"""
    <.bc_message_scroller label="Messages" class="h-96">
      <p>Hello! What can I help with?</p>
    </.bc_message_scroller>
    """
  end
end

defmodule BasecoatPhoenix.Components.ExtrasTest do
  use BasecoatPhoenix.ComponentCase

  test "bc_questionnaire renders a native form, fieldsets, choices, and footer" do
    html = render(&BasecoatPhoenix.Components.ExtrasFixture.questionnaire/1, %{})

    form = one(html, "form.questionnaire")
    assert attr(form, "action") == "/survey"
    assert attr(form, "method") == "post"
    assert classes(form) == ["questionnaire", "max-w-md"]

    fieldset = one(form, "fieldset")
    assert text(one(fieldset, "legend")) |> String.trim() == "What should we review?"

    labels = Floki.find(fieldset, "label")
    assert length(labels) == 2

    code = Enum.at(labels, 0)
    input = one(code, "input")
    assert classes(input) == ["input"]
    assert attr(input, "type") == "radio"
    assert attr(input, "name") == "review"
    assert attr(input, "value") == "code"
    assert attr(input, "checked")
    assert text(one(code, "span")) |> String.trim() == "Code"
    assert text(one(code, "kbd")) |> String.trim() == "1"

    docs = Enum.at(labels, 1)
    assert attr(one(docs, "input"), "value") == "docs"
    assert one(docs, "kbd") == nil

    assert text(one(form, "footer button")) |> String.trim() == "Submit"
  end

  test "bc_scroll_area renders a focusable native scroller" do
    html = render(&BasecoatPhoenix.Components.ExtrasFixture.scroll_area/1, %{})

    area = one(html, "div.scrollbar")
    assert classes(area) == ["scrollbar", "scrollbar-thin", "h-72", "w-48"]
    assert attr(area, "role") == "region"
    assert attr(area, "tabindex") == "0"
    assert attr(area, "aria-label") == "Release notes"
    assert text(one(area, "p")) == "v1.2.0"
  end

  test "bc_message_scroller renders a focusable log" do
    html = render(&BasecoatPhoenix.Components.ExtrasFixture.message_scroller/1, %{})

    log = one(html, "div[role=log]")
    assert classes(log) == ["overflow-y-auto", "overscroll-contain", "h-96"]
    assert attr(log, "tabindex") == "0"
    assert attr(log, "aria-label") == "Messages"
    assert text(one(log, "p")) == "Hello! What can I help with?"
  end
end
