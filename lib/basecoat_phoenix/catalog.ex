defmodule BasecoatPhoenix.Catalog do
  @moduledoc """
  Machine-readable catalog of the public `bc_*` components.

  Built from the attr and slot metadata Phoenix records for `attr/3` and
  `slot/3`, so it cannot drift from the code. `mix basecoat.catalog` writes it
  to `docs/components.json`; a test fails when the file is stale.

  The example links resolve against `docs/examples.md` in the current working
  directory, so run the task and the tests from the project root.
  """

  @examples_path "docs/examples.md"

  # Components whose name does not prefix a docs heading.
  @section_aliases %{
    "bc_toaster" => "toast",
    "bc_label" => "label-input-textarea",
    "bc_input" => "label-input-textarea",
    "bc_textarea" => "label-input-textarea",
    "bc_field" => "fieldset",
    "bc_field_label" => "label-input-textarea",
    "bc_field_description" => "label-input-textarea",
    "bc_field_error" => "label-input-textarea"
  }

  # Components that need an extra `mix basecoat.install` flag to work.
  @install_flags %{
    "BasecoatPhoenix.Components.Calendar" => ["--datepicker"],
    "BasecoatPhoenix.Components.DatePicker" => ["--datepicker"],
    "BasecoatPhoenix.Components.Chart" => ["--chart"]
  }

  @doc """
  Renders the catalog as pretty JSON with a trailing newline.

  Deterministic: the same code and version produce the same bytes, so the
  checked-in file can be compared directly.
  """
  def render do
    Jason.encode!(document(), pretty: true) <> "\n"
  end

  @doc "Writes the catalog to `path`."
  def write(path \\ Path.expand("docs/components.json")) do
    File.write!(path, render())
    path
  end

  @doc """
  Returns the contents of `docs/examples.md` with the generated attr and slot
  tables in place.

  Each component gets one table at the end of the section that documents it.
  Existing generated blocks are replaced, so running this twice changes nothing.
  """
  def render_docs(path \\ Path.expand(@examples_path)) do
    markdown = File.read!(path)
    markdown |> strip_generated() |> inject(markdown)
  end

  @doc "Writes the generated tables to `docs/examples.md` and returns the contents."
  def sync_docs(path \\ Path.expand(@examples_path)) do
    contents = render_docs(path)
    File.write!(path, contents)
    contents
  end

  @doc "Returns the catalog as JSON-ready data."
  def document do
    sections = sections(File.read!(Path.expand(@examples_path)))

    %{
      "schema" => 1,
      "generated_by" => "mix basecoat.catalog",
      "library_version" => Mix.Project.config()[:version],
      "basecoat_version" => basecoat_version(),
      "components" =>
        components()
        |> Enum.map(&component(&1, sections))
        |> Enum.sort_by(& &1["name"])
    }
  end

  @doc "Lists every public `bc_*` function name the catalog knows."
  def names, do: document()["components"] |> Enum.map(& &1["name"])

  @doc false
  # slug => body, for every `##` and `###` heading.
  def sections(markdown) do
    markdown
    |> String.split(~r/^[#]{2,3} /m)
    |> Enum.drop(1)
    |> Map.new(fn chunk ->
      [heading | rest] = String.split(chunk, "\n", parts: 2)
      {slug(heading), Enum.join(rest, "\n")}
    end)
  end

  @doc false
  # bc_tab_list -> "tab-list", "tab", "tabs"; bc_sidebar_menu_button -> "sidebar".
  def section_slug(name, sections) do
    slug = String.replace_prefix(name, "bc_", "") |> String.replace("_", "-")
    Map.get(@section_aliases, name) || resolve(slug, sections)
  end

  @marker "<!-- basecoat:attrs:"

  defp strip_generated(markdown) do
    {lines, _} =
      markdown
      |> String.split("\n")
      |> Enum.reduce({[], :out}, fn line, {kept, state} ->
        cond do
          state == :in and String.ends_with?(line, "end -->") -> {kept, :after}
          state == :in -> {kept, :in}
          state == :after and line == "" -> {kept, :out}
          String.starts_with?(line, @marker) -> {kept, :in}
          true -> {[line | kept], :out}
        end
      end)

    Enum.reverse(lines)
  end

  defp inject(stripped, markdown) do
    lines = stripped
    sections = sections(markdown)
    headings = heading_lines(lines)

    placements =
      for component <- document()["components"],
          slug = section_slug(component["name"], sections),
          index = Map.get(headings, slug),
          do: {section_end(lines, index), {component["name"], block(component)}}

    placements =
      placements
      |> Enum.group_by(&elem(&1, 0), &elem(&1, 1))
      |> Map.new(fn {at, entries} -> {at, Enum.sort_by(entries, &elem(&1, 0))} end)

    tail = length(lines)

    contents =
      lines
      |> Enum.with_index()
      |> Enum.flat_map(fn {line, index} ->
        case Map.fetch(placements, index) do
          {:ok, entries} -> Enum.flat_map(entries, &elem(&1, 1)) ++ ["", line]
          :error -> [line]
        end
      end)
      # The last section has no following heading to insert before.
      |> Kernel.++(Enum.flat_map(Map.get(placements, tail, []), &elem(&1, 1)))
      |> Enum.join("\n")

    if String.ends_with?(contents, "\n"), do: contents, else: contents <> "\n"
  end

  # Sections are identified by heading, and `sections/1` keeps the last of a
  # repeated heading, so mirror that here.
  defp heading_lines(lines) do
    lines
    |> Enum.with_index()
    |> Enum.filter(fn {line, _index} -> heading?(line) end)
    |> Enum.reduce(%{}, fn {line, index}, acc ->
      Map.put(acc, slug(String.replace(line, ~r/^#+\s*/, "")), index)
    end)
  end

  defp heading?(line), do: String.match?(line, ~r/^###? /)

  defp section_end(lines, index) do
    lines
    |> Enum.drop(index + 1)
    |> Enum.find_index(&heading?/1)
    |> case do
      nil -> length(lines)
      offset -> index + 1 + offset
    end
  end

  defp block(%{"name" => name} = component) do
    body =
      ["", "#### #{name}", ""] ++
        install_note(component) ++
        attrs_table(component["attrs"]) ++
        slots_table(component["slots"])

    ["#{@marker}#{name} begin -->"] ++ body ++ ["#{@marker}#{name} end -->"]
  end

  defp install_note(%{"install_flags" => []}), do: []

  defp install_note(%{"install_flags" => flags}) do
    ["> Requires `mix basecoat.install #{Enum.join(flags, " ")}`.", ""]
  end

  defp attrs_table(attrs) do
    [
      "| Attr | Type | Required | Default | Notes |",
      "| --- | --- | --- | --- | --- |" | Enum.map(attrs, &attr_row/1)
    ]
  end

  defp attr_row(attr) do
    "| `#{cell(attr["name"])}` | #{cell(attr["type"])} | #{yes_no(attr["required"])} | " <>
      "#{default_cell(attr["default"])} | #{note(attr["doc"])} |"
  end

  defp slots_table([]), do: []

  defp slots_table(slots) do
    ["", "| Slot | Required | Notes |", "| --- | --- | --- |"] ++
      Enum.map(slots, &slot_row/1)
  end

  defp slot_row(slot) do
    "| `#{cell(slot["name"])}` | #{yes_no(slot["required"])} | #{note(slot["doc"])} |"
  end

  defp yes_no(true), do: "yes"
  defp yes_no(false), do: "no"

  defp note(nil), do: "—"
  defp note(text), do: cell(text)

  defp cell(value) do
    value |> to_string() |> String.replace("|", "\\|")
  end

  defp default_cell(nil), do: "—"
  defp default_cell(value) when is_binary(value), do: "`#{value}`"
  defp default_cell(value) when is_number(value) or is_boolean(value), do: to_string(value)

  defp default_cell(value) do
    value |> inspect() |> String.slice(0, 40) |> then(&"`#{&1}…`")
  end

  defp components do
    Application.load(:basecoat_phoenix)

    for module <- Application.spec(:basecoat_phoenix, :modules) || [],
        String.starts_with?(inspect(module), "BasecoatPhoenix.Components."),
        Code.ensure_loaded?(module),
        function_exported?(module, :__components__, 0),
        {name, meta} <- module.__components__(),
        meta.kind == :def,
        String.starts_with?(to_string(name), "bc_"),
        do: {module, name, meta}
  end

  defp component({module, name, meta}, sections) do
    %{
      "name" => to_string(name),
      "module" => inspect(module),
      "summary" => summary(module),
      "examples" => example(name, sections),
      "install_flags" => Map.get(@install_flags, inspect(module), []),
      "attrs" => Enum.map(meta.attrs, &attr/1),
      "slots" => Enum.map(meta.slots, &slot/1)
    }
  end

  defp example(name, sections) do
    case section_slug(to_string(name), sections) do
      nil -> nil
      slug -> "#{@examples_path}##{slug}"
    end
  end

  defp attr(attr) do
    %{
      "name" => to_string(attr.name),
      "type" => to_string(attr.type),
      "required" => Map.get(attr, :required, false),
      "default" => json_value(attr.opts[:default]),
      "slot" => attr.slot && to_string(attr.slot),
      "doc" => Map.get(attr, :doc)
    }
  end

  defp slot(slot) do
    %{
      "name" => to_string(slot.name),
      "required" => Map.get(slot, :required, false),
      "doc" => Map.get(slot, :doc)
    }
  end

  # Defaults are literals in this codebase, but a function or struct default
  # must not crash the whole catalog.
  defp json_value(nil), do: nil

  defp json_value(value) do
    Jason.encode!(value)
    value
  rescue
    _ -> inspect(value)
  end

  defp summary(module) do
    module
    |> Code.fetch_docs()
    |> case do
      {:docs_v1, _, _, _, %{"en" => doc}, _, _} -> doc
      _ -> nil
    end
    |> then(&first_paragraph/1)
  end

  defp first_paragraph(nil), do: nil

  defp first_paragraph(doc) do
    doc
    |> String.split(~r/\n\s*\n/, parts: 2)
    |> hd()
    |> String.replace(~r/\s+/, " ")
    |> String.trim()
  end

  defp basecoat_version do
    :basecoat_phoenix
    |> Application.app_dir("priv/basecoat/VERSION")
    |> File.read!()
    |> String.trim()
  end

  defp resolve(slug, sections) do
    slug
    |> String.split("-")
    |> prefixes()
    |> Enum.find_value(fn prefix ->
      cond do
        Map.has_key?(sections, prefix) -> prefix
        Map.has_key?(sections, prefix <> "s") -> prefix <> "s"
        true -> nil
      end
    end)
  end

  defp prefixes(parts) do
    parts
    |> Enum.with_index()
    |> Enum.map(fn {_part, index} -> parts |> Enum.take(index + 1) |> Enum.join("-") end)
    |> Enum.reverse()
  end

  defp slug(heading) do
    heading
    |> String.trim()
    |> String.downcase()
    |> String.replace(~r/[^a-z0-9]+/, "-")
    |> String.trim("-")
  end
end
