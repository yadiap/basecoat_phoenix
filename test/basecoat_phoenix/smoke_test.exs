defmodule BasecoatPhoenix.SmokeTest do
  use ExUnit.Case, async: true

  test "library module is loaded" do
    assert Code.ensure_loaded?(BasecoatPhoenix)
  end

  test "every 1.4.1 component module is loaded" do
    for module <- [
          ContextMenu,
          Menubar,
          NavigationMenu,
          Resizable,
          HoverCard,
          Calendar,
          DatePicker
        ] do
      assert Code.ensure_loaded?(Module.concat(BasecoatPhoenix.Components, module)),
             "#{module} is not loaded"
    end
  end
end
