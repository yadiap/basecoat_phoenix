defmodule Mix.Tasks.Basecoat.Catalog do
  use Mix.Task

  @shortdoc "Writes docs/components.json from component metadata"

  @moduledoc """
  Generates `docs/components.json`: every `bc_*` component with its summary,
  attrs, slots, example link, and extra installer flags.

      mix basecoat.catalog
      mix basecoat.catalog --check

  The catalog is derived from the `attr/3` and `slot/3` metadata Phoenix records
  at compile time, so it cannot drift from the component code. `--check` writes
  nothing and exits non-zero when the checked-in file is stale.
  """

  @path "docs/components.json"

  @impl Mix.Task
  def run(args) do
    {opts, _argv} = OptionParser.parse!(args, strict: [check: :boolean])

    Mix.Task.run("compile")
    Application.load(:basecoat_phoenix)

    if opts[:check] do
      check()
    else
      BasecoatPhoenix.Catalog.write(Path.expand(@path))
      Mix.shell().info("Wrote #{@path}")
    end
  end

  defp check do
    current = BasecoatPhoenix.Catalog.render()

    case File.read(Path.expand(@path)) do
      {:ok, ^current} ->
        Mix.shell().info("#{@path} is current")

      {:ok, _stale} ->
        Mix.raise("#{@path} is stale. Run mix basecoat.catalog")

      {:error, _reason} ->
        Mix.raise("#{@path} is missing. Run mix basecoat.catalog")
    end
  end
end
