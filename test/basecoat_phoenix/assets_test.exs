defmodule BasecoatPhoenix.AssetsTest do
  use ExUnit.Case, async: true

  defp priv_dir do
    Path.join([:code.priv_dir(:basecoat_phoenix), "basecoat"])
  end

  # flash.css and skins.css are generated from this repo's sources, not pinned
  # upstream files, so SHA256SUMS leaves them out.
  @unpinned ~w(flash.css skins.css SHA256SUMS)

  test "SHA256SUMS matches every vendored file" do
    dir = priv_dir()

    entries =
      dir
      |> Path.join("SHA256SUMS")
      |> File.read!()
      |> String.split("\n", trim: true)
      |> Enum.map(fn line ->
        [hash, name] = String.split(line, "  ", parts: 2)
        {hash, name}
      end)

    assert entries != []

    for {hash, name} <- entries do
      path = Path.join(dir, name)
      assert File.exists?(path), "SHA256SUMS entry has no file: #{name}"

      assert :crypto.hash(:sha256, File.read!(path)) |> Base.encode16(case: :lower) == hash,
             "#{name} does not match SHA256SUMS"
    end
  end

  test "SHA256SUMS pins every file except the generated ones" do
    dir = priv_dir()

    on_disk =
      Path.wildcard(Path.join(dir, "**/*"))
      |> Enum.reject(&File.dir?/1)
      |> Enum.map(&Path.relative_to(&1, dir))
      |> MapSet.new()

    listed =
      dir
      |> Path.join("SHA256SUMS")
      |> File.read!()
      |> String.split("\n", trim: true)
      |> Enum.map(fn line -> line |> String.split("  ", parts: 2) |> List.last() end)
      |> MapSet.new()

    assert MapSet.equal?(listed, MapSet.difference(on_disk, MapSet.new(@unpinned)))
  end

  # The exact pinned value is checked against components.json in catalog_test.
  test "version file holds a dotted Basecoat release" do
    assert File.read!(Path.join(priv_dir(), "VERSION"))
           |> String.trim()
           |> then(&Regex.match?(~r/^\d+\.\d+\.\d+$/, &1))
  end

  # 1.4.1 moved component structure into components/*.css and visuals into
  # styles/<pack>.css. These markers prove the vendored tree is a complete
  # Basecoat drop: a stale or partial copy would miss them.
  test "the tooltip keyboard-focus rule lives in the component file" do
    css = File.read!(Path.join(priv_dir(), "components/tooltip.css"))
    assert css =~ "&:focus-visible:before"
  end

  # Every style pack must import the shared Calendar CSS, or the Flatpickr
  # picker renders unstyled in that pack.
  test "every style pack carries the Calendar CSS import" do
    for style <- ~w(luma lyra maia mira nova rhea sera vega) do
      css = File.read!(Path.join(priv_dir(), "styles/#{style}.css"))
      assert css =~ ~s|@import "./shared/calendar.css";|, "#{style}: Calendar CSS import missing"
    end
  end

  test "every style pack carries the Basecoat visual rules" do
    for style <- ~w(luma lyra maia mira nova rhea sera vega) do
      css = File.read!(Path.join(priv_dir(), "styles/#{style}.css"))

      # Sera draws badges as borderless uppercase labels with no padding, so it
      # has no icon padding to adjust.
      if style != "sera" do
        assert css =~ "has-[[data-icon='inline-start']]:ps-1.5",
               "#{style}: badge icon start padding missing"

        assert css =~ "has-[[data-icon='inline-end']]:pe-1.5",
               "#{style}: badge icon end padding missing"
      end

      assert css =~ "focus-visible:bg-accent focus-visible:text-accent-foreground",
             "#{style}: dropdown active item still uses the muted color"

      assert css =~
               ".select:not(select) [role='option'].active,\n  .select:not(select) [role='option']:focus-visible {\n    @apply bg-accent",
             "#{style}: select active option still uses the muted color"
    end
  end

  # LiveView's join patch drops Basecoat's init markers. A plain initAll on
  # phx:page-loading-stop then adds a second click listener, and clicks toggle
  # the component twice (open then close).
  # shortcut: this guards the source string, not the browser behavior; move to
  # a browser or jsdom test if the project gains a JS test harness.
  test "the state hook re-inits once with force" do
    js = File.read!(Path.join(priv_dir(), "basecoat_live.js"))

    assert js =~ "initAll?.({ force: true })"
    refute js =~ ~s("phx:page-loading-stop")
  end

  # Basecoat's toaster is bottom-anchored: a top-placed toast would otherwise
  # slide down through the page on dismissal.
  test "flash.css flips the entry and exit motion for top placement" do
    css = File.read!(Path.join(priv_dir(), "flash.css"))

    assert css =~ ".toast[data-placement='top']:not([data-toast-initialized])"
    assert css =~ ".toast[data-placement='top'][aria-hidden='true']"
    assert css =~ "transform: translateY(-150%)"
    assert css =~ "transform-origin: top center"
    refute css =~ ~r/^@layer/m
  end

  @skins ~w(clean-slate modern-minimal sunset-horizon supabase t3-chat vercel)

  test "skins.css ships every palette in light and dark" do
    css = File.read!(Path.join(priv_dir(), "skins.css"))

    for skin <- @skins do
      assert css =~ ~s|:root:where([data-skin="#{skin}"]) {|
      assert css =~ ~s|:root:where([data-skin="#{skin}"]):where(.dark) {|
    end

    refute css =~ ~s|[data-skin="default"]|

    for token <- ~w(--background --foreground --card --card-foreground --popover
                   --popover-foreground --primary --primary-foreground --secondary
                   --secondary-foreground --muted --muted-foreground --accent
                   --accent-foreground --destructive --border --input --ring
                   --chart-1 --chart-5 --sidebar --sidebar-ring --radius
                   --font-sans --font-mono) do
      assert css =~ token
    end
  end

  # Palettes weigh the same as Basecoat's `:root` and `.dark` (0,1,0), so an
  # app theme pasted into theme.css wins by import order. A token missing from
  # a palette's dark block would then keep its light value.
  test "every palette defines the same tokens in its dark block" do
    css = File.read!(Path.join(priv_dir(), "skins.css"))

    for skin <- @skins do
      assert tokens(css, ~s|:root:where([data-skin="#{skin}"])|) ==
               tokens(css, ~s|:root:where([data-skin="#{skin}"]):where(.dark)|)
    end
  end

  defp tokens(css, selector) do
    [_, body] = Regex.run(~r/#{Regex.escape(selector)}\s*\{([^}]*)\}/, css)

    ~r/--([a-z0-9-]+):/
    |> Regex.scan(body, capture: :all_but_first)
    |> List.flatten()
    |> Enum.sort()
  end
end
