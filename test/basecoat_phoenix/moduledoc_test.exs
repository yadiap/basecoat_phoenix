defmodule BasecoatPhoenix.ModuledocTest do
  use ExUnit.Case, async: true

  @components Path.expand("../../lib/basecoat_phoenix/components", __DIR__)
  @examples Path.expand("../../docs/examples.md", __DIR__)

  # Module docs are the first thing an agent or a developer reads in IEx.
  test "every component module documents usage and links the reference" do
    for path <- Path.wildcard(Path.join(@components, "*.ex")),
        module = Path.basename(path, ".ex"),
        module not in ["semantic", "options"] do
      source = File.read!(path)
      doc = moduledoc(source)

      assert doc, "#{module}: no moduledoc"
      assert doc =~ "## Usage", "#{module}: no usage section"
      assert doc =~ ~r/docs\/examples\.md#[a-z0-9-]+/, "#{module}: no reference link"
    end
  end

  test "every reference link in a component source resolves" do
    anchors = anchors()

    for path <- Path.wildcard(Path.join(@components, "*.ex")),
        module = Path.basename(path, ".ex"),
        module not in ["semantic", "options"],
        [slug] <- links(File.read!(path)) do
      assert MapSet.member?(anchors, slug), "#{module}: missing heading #{slug}"
    end
  end

  defp anchors do
    @examples
    |> File.read!()
    |> String.split("\n")
    |> Enum.filter(&String.match?(&1, ~r/^[#]{2,3} /))
    |> Enum.map(&slug/1)
    |> MapSet.new()
  end

  defp links(source) do
    source
    |> then(&Regex.scan(~r/docs\/examples\.md#([a-z0-9-]+)/, &1, capture: :all_but_first))
    |> List.flatten()
    |> Enum.map(&[&1])
  end

  defp moduledoc(source) do
    case Regex.run(~r/@moduledoc """\n(.*?)\n  """/s, source) do
      [_, doc] -> doc
      _ -> nil
    end
  end

  defp slug(heading) do
    heading
    |> String.replace(~r/^#+\s*/, "")
    |> String.downcase()
    |> String.replace(~r/[^a-z0-9]+/, "-")
    |> String.trim("-")
  end
end
