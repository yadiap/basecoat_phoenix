defmodule Mix.Tasks.Basecoat.Catalog do
  use Mix.Task

  @shortdoc "Writes docs/components.json and the attr tables in docs/examples.md"

  @moduledoc """
  Generates the machine-readable catalog of the public `bc_*` components.

      mix basecoat.catalog          # write docs/components.json
      mix basecoat.catalog --docs   # also sync the attr tables in docs/examples.md
      mix basecoat.catalog --check  # fail when either file is stale

  Both outputs come from the `attr/3` and `slot/3` metadata Phoenix records at
  compile time, so neither can drift from the component code. `--docs` rewrites
  the generated blocks inside `docs/examples.md`; everything else in that file is
  left alone.
  """

  @json "docs/components.json"
  @examples "docs/examples.md"

  @impl Mix.Task
  def run(args) do
    {opts, _argv} = OptionParser.parse!(args, strict: [check: :boolean, docs: :boolean])

    Mix.Task.run("compile")
    Application.load(:basecoat_phoenix)

    if opts[:check] do
      check(!!opts[:docs])
    else
      BasecoatPhoenix.Catalog.write(Path.expand(@json))
      Mix.shell().info("Wrote #{@json}")

      if opts[:docs] do
        BasecoatPhoenix.Catalog.sync_docs(Path.expand(@examples))
        Mix.shell().info("Synced the attr tables in #{@examples}")
      end
    end
  end

  defp check(docs?) do
    stale = []

    stale =
      if stale?(@json, BasecoatPhoenix.Catalog.render()), do: [@json | stale], else: stale

    stale =
      if docs? and stale?(@examples, BasecoatPhoenix.Catalog.render_docs(Path.expand(@examples))),
        do: [@examples | stale],
        else: stale

    case stale do
      [] ->
        Mix.shell().info("catalog and attr tables are current")

      files ->
        Mix.raise("stale: #{Enum.join(files, ", ")}. Run mix basecoat.catalog --docs")
    end
  end

  defp stale?(path, current) do
    case File.read(path) do
      {:ok, ^current} -> false
      _ -> true
    end
  end
end
