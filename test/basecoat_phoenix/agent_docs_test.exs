defmodule BasecoatPhoenix.AgentDocsTest do
  use ExUnit.Case, async: true

  @root Path.expand("../..", __DIR__)
  @llms Path.join(@root, "llms.txt")
  @examples Path.join(@root, "docs/examples.md")
  @recipes Path.join(@root, "docs/recipes.md")

  # Agents read llms.txt first, so it must list the whole public API and link
  # only to sections that exist.
  test "llms.txt lists every bc_* function" do
    documented =
      @llms
      |> File.read!()
      |> then(&Regex.scan(~r/\bbc_[a-z0-9_]+/, &1))
      |> List.flatten()
      |> MapSet.new()

    missing =
      @root
      |> Path.join("lib/basecoat_phoenix/components/*.ex")
      |> Path.wildcard()
      |> Enum.flat_map(fn path ->
        source = File.read!(path)

        Regex.scan(~r/^\s*def (bc_\w+)/, source, capture: :all_but_first) ++
          Regex.scan(~r/defsemantic\(:(bc_\w+)/, source, capture: :all_but_first)
      end)
      |> List.flatten()
      |> MapSet.new()
      |> MapSet.difference(documented)
      |> Enum.sort()

    assert missing == [], "llms.txt does not list: #{Enum.join(missing, ", ")}"
  end

  test "llms.txt section links exist in docs/examples.md" do
    anchors = @examples |> File.read!() |> anchors()

    links =
      @llms
      |> File.read!()
      |> then(&Regex.scan(~r/examples\.md#([\w-]+)/, &1, capture: :all_but_first))
      |> List.flatten()

    assert Enum.uniq(links) -- Enum.to_list(anchors) == []
  end

  test "recipes only call components that exist" do
    known = BasecoatPhoenix.Catalog.names() |> MapSet.new()

    used =
      @recipes
      |> File.read!()
      |> then(&Regex.scan(~r/\.(bc_[a-z0-9_]+)/, &1, capture: :all_but_first))
      |> List.flatten()
      |> MapSet.new()

    assert MapSet.difference(used, known) |> Enum.sort() == []
  end

  # The contents list and the see-also notes are hand-written, so check them.
  test "internal links in docs/examples.md resolve" do
    doc = File.read!(@examples)
    anchors = anchors(doc)

    links =
      doc
      |> then(&Regex.scan(~r/\]\(#([\w-]+)\)/, &1, capture: :all_but_first))
      |> List.flatten()

    assert Enum.uniq(links) -- Enum.to_list(anchors) == []
  end

  test "llms.txt links the catalog, the recipes, and the styling guide" do
    doc = File.read!(@llms)

    assert doc =~ "docs/components.json"
    assert doc =~ "docs/recipes.md"
    assert doc =~ "docs/styling.md"
  end

  # llms.txt is the first file an agent reads, so its advertised markup parity
  # must track the vendored release instead of drifting.
  test "llms.txt advertises the pinned Basecoat version" do
    version = @root |> Path.join("priv/basecoat/VERSION") |> File.read!() |> String.trim()
    assert File.read!(@llms) =~ "Basecoat #{version} markup"
  end

  # GitHub appends -1, -2 to repeated headings; mirror that.
  defp anchors(markdown) do
    markdown
    |> String.split("\n")
    |> Enum.filter(&String.match?(&1, ~r/^###? /))
    |> Enum.map(&slug/1)
    |> Enum.reduce({MapSet.new(), %{}}, fn anchor, {set, seen} ->
      count = Map.get(seen, anchor, 0)

      {MapSet.put(set, if(count == 0, do: anchor, else: "#{anchor}-#{count}")),
       Map.put(seen, anchor, count + 1)}
    end)
    |> elem(0)
  end

  defp slug(heading) do
    heading
    |> String.replace(~r/^#+\s*/, "")
    |> String.downcase()
    |> String.replace(~r/[^a-z0-9]+/, "-")
    |> String.trim("-")
  end
end
