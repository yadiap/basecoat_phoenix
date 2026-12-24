defmodule BasecoatPhoenix.LiveJsTest do
  use ExUnit.Case, async: true

  setup do
    path = Path.join([:code.priv_dir(:basecoat_phoenix), "basecoat", "basecoat_live.js"])
    %{js: File.read!(path)}
  end

  test "exports the hooks", %{js: js} do
    assert js =~ "export const BasecoatHooks"
    assert js =~ "BasecoatState"
    assert js =~ "BasecoatChart"
    assert js =~ "BasecoatFlash"
    refute js =~ "BasecoatRange"
    refute js =~ "BasecoatToaster"
  end

  # Basecoat removes a dismissed toast from the DOM while the server still holds
  # the flash, so the same message would never re-render.
  # shortcut: this guards the source string, not the browser behavior; move to
  # a browser or jsdom test if the project gains a JS test harness.
  test "the flash hook clears the server flash after the last toast leaves", %{js: js} do
    assert js =~ ~s{new MutationObserver}
    assert js =~ ~s{pushEvent("lv:clear-flash"}
    assert js =~ ~s{this.el.dataset.flashKind}
  end

  # Basecoat listens for dismissal on the registered #toaster only, so a click
  # in the flash container must go through the toast's own close() to animate.
  test "the flash hook dismisses through the toast's close()", %{js: js} do
    assert js =~ ~s{event.target.closest(".toast")}
    assert js =~ ~s{if (toast?.close) toast.close()}
    assert js =~ ~s{this.el.addEventListener("click", this._onClick)}
    assert js =~ ~s{this.el.removeEventListener("click", this._onClick)}
  end

  test "wires Basecoat actions and the toast window listener", %{js: js} do
    for marker <-
          ~w(data-basecoat-dialog-open data-basecoat-dialog-close data-basecoat-drawer-open data-basecoat-drawer-close data-basecoat-sidebar-toggle data-basecoat-theme-toggle phx:basecoat_toast basecoat:toast),
        do: assert(js =~ marker)

    assert js =~ ~s{window.addEventListener("phx:basecoat_toast"}
  end

  test "refreshes server-driven components with the registry API", %{js: js} do
    assert js =~ "window.basecoat"
    assert js =~ "refresh"
    refute js =~ "childSignature"
    refute js =~ "data-basecoat-state"
  end

  test "switches and persists skins", %{js: js} do
    assert js =~ "data-basecoat-skin"
    assert js =~ ~s|localStorage.getItem(SKIN_KEY)|
    assert js =~ ~s|localStorage.setItem(SKIN_KEY|
    assert js =~ ~s|const SKIN_KEY = "themeSkin"|
    assert js =~ "basecoat:skinchange"
    assert js =~ "window.basecoat.skin"
    assert js =~ "aria-checked"
    assert js =~ "delete document.documentElement.dataset.skin"
  end

  test "syncs skin state only on ARIA roles that allow it", %{js: js} do
    assert js =~ "menuitemradio"
    assert js =~ "aria-disabled"
    assert js =~ "attachSkinApi"
    assert length(String.split(js, "syncSkinItems();")) >= 4
    assert js =~ ~s|applyStoredSkin();\n  syncSkinItems();|
  end

  # The previous snapshot used a Map keyed by positional key, so duplicate
  # siblings without ids overwrote each other and restored the wrong node's
  # attributes after a patch. Keep entries in DOM order and address them by
  # captured node identity.
  # shortcut: this guards the source shape, not the browser behavior; cover it
  # in a browser or jsdom test if the project gains a JS test harness.
  test "preserves duplicate sibling attributes across patches", %{js: js} do
    assert js =~ "const entries = [[elementKey(root), root, capture(root)]];"
    assert js =~ "entries.push([elementKey(el), el, capture(el)]);"
    assert js =~ ~s|out.set(count === 0 ? key : `${key}~${count}`, { el, ...value });|
    assert js =~ "const now = current.get(key);"
    assert js =~ "const el = now.el;"
    refute js =~ "_elementFor"
  end
end
