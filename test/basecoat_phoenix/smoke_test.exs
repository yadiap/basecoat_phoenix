defmodule BasecoatPhoenix.SmokeTest do
  use ExUnit.Case, async: true

  test "library module is loaded" do
    assert Code.ensure_loaded?(BasecoatPhoenix)
  end

  test "every component added from 1.4.0 through 1.4.5 is loaded" do
    for module <- [
          ContextMenu,
          Menubar,
          NavigationMenu,
          Resizable,
          HoverCard,
          Calendar,
          DatePicker,
          Questionnaire,
          ScrollArea,
          MessageScroller
        ] do
      assert Code.ensure_loaded?(Module.concat(BasecoatPhoenix.Components, module)),
             "#{module} is not loaded"
    end
  end
end
