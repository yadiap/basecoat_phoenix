defmodule BasecoatPhoenix.Components.Kbd do
  @moduledoc """
  Basecoat keyboard key.

  ## Usage

  ```heex
    Press <.bc_kbd>⌘K</.bc_kbd> to search.
  ```

  Full reference: docs/examples.md#kbd
  """
  use Phoenix.Component
  import BasecoatPhoenix.Components.Semantic

  defsemantic(:bc_kbd, :kbd, class: "kbd")
end
