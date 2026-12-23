# Recipes

Whole-page compositions built from the `bc_*` components. Each recipe is
deliberate about the parts that are easy to get wrong: which element owns the
id, which state is server-owned, and which behavior is client-owned.

Read [`examples.md`](examples.md) for the per-component reference. Every snippet
here assumes `use BasecoatPhoenix.Components`, a LiveView, and `@form` built with
`to_form/1`.

## Form in a dialog

Assign `open` on the dialog. The `BasecoatState` hook opens and closes the
native `<dialog>` when the attribute changes, so the server owns the flow and
the save handler can close it.

```heex
<.bc_button phx-click="new_project">New project</.bc_button>

<.bc_dialog
  id="new-project"
  title="New project"
  description="You can rename it later."
  open={@dialog_open}
>
  <.form for={@form} id="project-form" phx-submit="save" phx-change="validate">
    <.bc_field>
      <.bc_field_label for={@form[:name].id}>Name</.bc_field_label>
      <.bc_input field={@form[:name]} placeholder="Apollo" />
      <.bc_field_error :for={error <- @form[:name].errors} id={@form[:name].id}>
        {translate_error(error)}
      </.bc_field_error>
    </.bc_field>

    <.bc_field>
      <.bc_field_label for={@form[:description].id}>Description</.bc_field_label>
      <.bc_textarea field={@form[:description]} />
    </.bc_field>

    <div class="flex justify-end gap-2 pt-4">
      <.bc_button variant="outline" data-basecoat-dialog-close>Cancel</.bc_button>
      <.bc_button type="submit" phx-disable-with="Creating…">Create</.bc_button>
    </div>
  </.form>
</.bc_dialog>
```

```elixir
def handle_event("new_project", _params, socket) do
  {:noreply,
   socket
   |> assign(form: to_form(Projects.change_project(%Project{})), dialog_open: true)}
end

def handle_event("save", %{"project" => params}, socket) do
  case Projects.create_project(params) do
    {:ok, project} ->
      {:noreply,
       socket
       |> assign(form: to_form(Projects.change_project(%Project{})), dialog_open: false)
       |> BasecoatPhoenix.Toast.push(
         category: :success,
         title: "Project created",
         description: project.name
       )}

    {:error, changeset} ->
      {:noreply, assign(socket, :form, to_form(changeset))}
  end
end
```

`data-basecoat-dialog-close` on Cancel closes without a round trip. Escape and
the backdrop close on the client too; the assign keeps its value, so only set it
to `false` in handlers that finish the flow. Give the `<dialog>` and the
`<form>` different ids — both are real DOM ids.

## Table with row actions

Row menus use upstream's `ID-trigger` and `ID-popover` pattern, so each row needs
its own base id. Delete goes through one alert dialog whose `open` follows a
`@delete_project` assign.

```heex
<.bc_empty :if={@projects == []} class="border-dashed">
  <.bc_empty_header>
    <.bc_empty_title>No projects</.bc_empty_title>
    <.bc_empty_description>Create your first project to get started.</.bc_empty_description>
  </.bc_empty_header>
  <.bc_empty_footer>
    <.bc_button phx-click="new_project">New project</.bc_button>
  </.bc_empty_footer>
</.bc_empty>

<div :if={@projects != []}>
  <.bc_table_container>
    <.bc_table>
      <.bc_table_caption>Projects</.bc_table_caption>
      <.bc_table_header>
        <.bc_table_row>
          <.bc_table_head scope="col">Name</.bc_table_head>
          <.bc_table_head scope="col">Updated</.bc_table_head>
          <.bc_table_head scope="col" class="w-10">
            <span class="sr-only">Actions</span>
          </.bc_table_head>
        </.bc_table_row>
      </.bc_table_header>
      <.bc_table_body>
        <.bc_table_row :for={project <- @projects} id={"project-#{project.id}"}>
          <.bc_table_cell class="font-medium">{project.name}</.bc_table_cell>
          <.bc_table_cell>{project.updated_at}</.bc_table_cell>
          <.bc_table_cell>
            <.bc_dropdown_menu id={"project-#{project.id}-menu"}>
              <.bc_dropdown_menu_trigger id={"project-#{project.id}-menu"} size="sm">
                Actions
              </.bc_dropdown_menu_trigger>
              <.bc_dropdown_menu_content
                id={"project-#{project.id}-menu"}
                align="end"
                class="w-40"
              >
                <.bc_dropdown_menu_item
                  phx-click="edit_project"
                  phx-value-id={project.id}
                >
                  Edit
                </.bc_dropdown_menu_item>
                <.bc_dropdown_menu_separator />
                <.bc_dropdown_menu_item
                  variant="destructive"
                  phx-click="select_project"
                  phx-value-id={project.id}
                >
                  Delete
                </.bc_dropdown_menu_item>
              </.bc_dropdown_menu_content>
            </.bc_dropdown_menu>
          </.bc_table_cell>
        </.bc_table_row>
      </.bc_table_body>
    </.bc_table>
  </.bc_table_container>

  <.bc_pagination class="mt-4">
    <.bc_pagination_list>
      <.bc_pagination_item>
        <.bc_pagination_previous href={~p"/projects?page=#{@page - 1}"} />
      </.bc_pagination_item>
      <.bc_pagination_item>
        <.bc_pagination_link href={~p"/projects?page=#{@page}"} current>
          {@page}
        </.bc_pagination_link>
      </.bc_pagination_item>
      <.bc_pagination_item>
        <.bc_pagination_next href={~p"/projects?page=#{@page + 1}"} />
      </.bc_pagination_item>
    </.bc_pagination_list>
  </.bc_pagination>
</div>

<.bc_alert_dialog
  id="delete-project"
  title="Delete project?"
  description={@delete_project && "The project and its files are removed."}
  open={@delete_project != nil}
>
  <:footer>
    <.bc_button variant="outline" phx-click="cancel_delete">Cancel</.bc_button>
    <.bc_button variant="destructive" phx-click="delete_project">Delete</.bc_button>
  </:footer>
</.bc_alert_dialog>
```

```elixir
def handle_event("select_project", %{"id" => id}, socket) do
  {:noreply, assign(socket, :delete_project, id)}
end

def handle_event("cancel_delete", _params, socket) do
  {:noreply, assign(socket, :delete_project, nil)}
end

def handle_event("delete_project", _params, socket) do
  Projects.delete_project!(socket.assigns.delete_project)

  {:noreply,
   socket
   |> assign(delete_project: nil, projects: Projects.list_projects(socket.assigns.page))
   |> BasecoatPhoenix.Toast.push(category: :success, title: "Project deleted")}
end
```

The alert dialog keeps no close button and no backdrop close, as upstream
requires. Escape still closes it natively, so always render a Cancel action.

## App shell

The sidebar must be a sibling immediately before the content wrapper: that
wrapper receives the desktop margin. Keep the header, content, and footer inside
`bc_sidebar_nav`.

```heex
<.bc_sidebar id="app-sidebar" side="left">
  <.bc_sidebar_nav label="Main">
    <.bc_sidebar_header>
      <.bc_button href="/" variant="ghost">Acme</.bc_button>
    </.bc_sidebar_header>

    <.bc_sidebar_content>
      <.bc_sidebar_group id="nav-projects" label="Projects">
        <.bc_sidebar_menu>
          <.bc_sidebar_menu_item>
            <.bc_sidebar_menu_button href="/projects" active><span>All projects</span></.bc_sidebar_menu_button>
          </.bc_sidebar_menu_item>
          <.bc_sidebar_menu_item>
            <.bc_sidebar_menu_button href="/projects/new"><span>New project</span></.bc_sidebar_menu_button>
          </.bc_sidebar_menu_item>
        </.bc_sidebar_menu>
      </.bc_sidebar_group>
    </.bc_sidebar_content>

    <.bc_sidebar_footer>
      <.bc_theme_switcher />
    </.bc_sidebar_footer>
  </.bc_sidebar_nav>
</.bc_sidebar>

<main>
  <.bc_sidebar_trigger sidebar="app-sidebar">Menu</.bc_sidebar_trigger>
  <.flash kind={:info} flash={@flash} />
  <.flash kind={:error} flash={@flash} />
  {@inner_content}
</main>

<.bc_toaster />
```

One `bc_toaster` per layout, at the end of the body. `bc_theme_switcher` is the
only theme control you need; it toggles `html.dark` and stores the choice. A
flash and a toast render in the same container, so keep the toaster after the
main content and never render a second one.

## Settings page with tabs

Upstream tabs are a flat tablist plus sibling panels. The caller owns the
pairing: one `selected` tab, every other panel `hidden`.

```heex
<.bc_tabs id="settings">
  <.bc_tab_list variant="line">
    <.bc_tab id="settings-tab-profile" panel="settings-panel-profile" selected>
      Profile
    </.bc_tab>
    <.bc_tab id="settings-tab-notifications" panel="settings-panel-notifications">
      Notifications
    </.bc_tab>
  </.bc_tab_list>

  <.bc_tab_panel id="settings-panel-profile" labelledby="settings-tab-profile">
    <.form for={@form} id="profile-form" phx-submit="save_profile">
      <.bc_field>
        <.bc_field_label for={@form[:name].id}>Name</.bc_field_label>
        <.bc_input field={@form[:name]} />
      </.bc_field>
      <.bc_field>
        <.bc_field_label for={@form[:email].id}>Email</.bc_field_label>
        <.bc_input field={@form[:email]} type="email" />
        <.bc_field_error :for={error <- @form[:email].errors} id={@form[:email].id}>
          {translate_error(error)}
        </.bc_field_error>
      </.bc_field>
      <div class="flex justify-end pt-4">
        <.bc_button type="submit" phx-disable-with="Saving…">Save</.bc_button>
      </div>
    </.form>
  </.bc_tab_panel>

  <.bc_tab_panel
    id="settings-panel-notifications"
    labelledby="settings-tab-notifications"
    hidden
  >
    <.bc_fieldset legend="Email notifications">
      <.bc_switch field={@form[:weekly_digest]}>Weekly digest</.bc_switch>
      <.bc_field>
        <.bc_field_label for={@form[:frequency].id}>Frequency</.bc_field_label>
        <.bc_native_select
          field={@form[:frequency]}
          options={[
            %{value: "daily", label: "Daily"},
            %{value: "weekly", label: "Weekly"},
            %{value: "never", label: "Never"}
          ]}
        />
      </.bc_field>
    </.bc_fieldset>
  </.bc_tab_panel>
</.bc_tabs>
```

The tab selection is client state: Basecoat moves it, and LiveView patches leave
it alone. Do not re-render `selected` or `hidden` from a server assign on every
event, or a patch will snap the user back to the first tab.

## Command palette

The dialog is server-opened on mount and the list matches client-side by default.
Give the input and list the same base id; they derive `ID-input` and `ID-menu`.

```heex
<.bc_button phx-click="open_palette" variant="outline">
  Search commands
  <.bc_kbd>⌘K</.bc_kbd>
</.bc_button>

<.bc_command_dialog id="palette" label="Command menu" open={@palette_open}>
  <.bc_command>
    <.bc_command_input id="palette" placeholder="Search…" />
    <.bc_command_list id="palette" empty="No results found.">
      <.bc_command_group id="palette-navigation" label="Go to">
        <.bc_command_item filter="Projects" phx-click="navigate" phx-value-to="/projects">
          Projects
        </.bc_command_item>
        <.bc_command_item filter="Settings" phx-click="navigate" phx-value-to="/settings">
          Settings
        </.bc_command_item>
      </.bc_command_group>
      <.bc_command_separator />
      <.bc_command_group id="palette-actions" label="Actions">
        <.bc_command_item filter="New project" phx-click="new_project">
          <span>New project</span>
          <.bc_command_shortcut>N</.bc_command_shortcut>
        </.bc_command_item>
      </.bc_command_group>
    </.bc_command_list>
  </.bc_command>
</.bc_command_dialog>
```

```elixir
def handle_event("open_palette", _params, socket) do
  {:noreply, assign(socket, :palette_open, true)}
end

def handle_event("navigate", %{"to" => to}, socket) do
  {:noreply, socket |> assign(:palette_open, false) |> push_navigate(to: to)}
end
```

`filter` is the text Basecoat matches. Add `keywords` for hidden search terms,
`force` for always-visible items, and `keep_open` when the command should not
close the palette. Set `manual_filter` on `bc_command` if you filter on the
server instead. The ⌘K binding is yours: the button covers mouse and keyboard
users, and you can add a `phx-window-keydown` handler or a JS hook on top.