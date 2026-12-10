defmodule BasecoatPhoenix.CatalogTest do
  use ExUnit.Case, async: true

  alias BasecoatPhoenix.Catalog

  @path Path.expand("../../docs/components.json", __DIR__)
  @examples Path.expand("../../docs/examples.md", __DIR__)

  setup_all do
    %{doc: Catalog.document(), components: Catalog.document()["components"]}
  end

  # Agents and tools read the checked-in file. Regenerate when the components
  # change: mix basecoat.catalog
  test "docs/components.json matches the component code" do
    assert File.read!(@path) == Catalog.render()
  end

  # The attr tables are generated into the reference docs the same way.
  test "docs/examples.md attr tables match the component code" do
    assert File.read!(@examples) == Catalog.render_docs(@examples)
  end

  test "every public bc_* function has an attr table", %{components: components} do
    docs = File.read!(@examples)

    for component <- components do
      assert docs =~ "<!-- basecoat:attrs:#{component["name"]} begin -->",
             "#{component["name"]} has no generated table"
    end
  end

  test "generated attr tables are balanced" do
    docs = File.read!(@examples)

    assert docs |> String.split("begin -->") |> length() ==
             docs |> String.split("end -->") |> length()
  end

  test "every public bc_* function is listed once", %{components: components} do
    listed = components |> Enum.map(& &1["name"]) |> Enum.sort()

    assert length(listed) == length(Enum.uniq(listed))
    assert listed == Catalog.names() |> Enum.sort()

    for name <- listed do
      assert Regex.match?(~r/^bc_[a-z0-9_]+$/, name)
    end
  end

  test "each entry carries the fields a consumer needs", %{components: components} do
    for component <- components do
      assert is_binary(component["name"])
      assert is_binary(component["module"])
      assert is_binary(component["summary"])
      assert is_list(component["attrs"])
      assert is_list(component["slots"])
      assert is_list(component["install_flags"])

      for attr <- component["attrs"] do
        assert is_binary(attr["name"])
        assert is_binary(attr["type"])
        assert is_boolean(attr["required"])
      end
    end
  end

  test "example links point at a real docs heading", %{components: components} do
    sections = @examples |> File.read!() |> Catalog.sections()

    for component <- components do
      link = component["examples"]
      assert link, "#{component["name"]} has no example link"
      slug = String.replace_prefix(link, "docs/examples.md#", "")
      assert Map.has_key?(sections, slug), "#{component["name"]}: missing heading #{slug}"
    end
  end

  test "components that need extra assets carry the installer flag", %{components: components} do
    flags = Map.new(components, &{&1["name"], &1["install_flags"]})

    assert flags["bc_calendar"] == ["--datepicker"]
    assert flags["bc_date_picker"] == ["--datepicker"]
    assert flags["bc_chart"] == ["--chart"]
    assert flags["bc_button"] == []
  end

  test "document records both versions", %{doc: doc} do
    assert doc["schema"] == 1

    assert doc["basecoat_version"] ==
             File.read!(Path.expand("../../priv/basecoat/VERSION", __DIR__)) |> String.trim()

    assert doc["library_version"] == Mix.Project.config()[:version]
  end
end
