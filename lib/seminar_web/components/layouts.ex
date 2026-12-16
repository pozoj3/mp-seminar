defmodule SeminarWeb.Layouts do
  @moduledoc """
  This module holds layouts and related functionality
  used by your application.
  """
  use SeminarWeb, :html

  # Embed all files in layouts/* within this module.
  # The default root.html.heex file contains the HTML
  # skeleton of your application, namely HTML headers
  # and other static content.
  embed_templates "layouts/*"

  @doc """
  Renders your app layout.

  This function is typically invoked from every template,
  and it often contains your application menu, sidebar,
  or similar.

  ## Examples

      <Layouts.app flash={@flash}>
        <h1>Content</h1>
      </Layouts.app>

  """

  # Zamijeni ovim cijelu postojecu funkciju `app` u
  # lib/seminar_web/components/layouts.ex
  # (od `attr :flash ...` iznad nje do `end` na njenom kraju).
  # Funkcije `flash_group` i `theme_toggle` ispod nje ostavi kakve jesu.

  attr :flash, :map, required: true, doc: "the map of flash messages"

  attr :current_scope, :map,
    default: nil,
    doc: "the current [scope](https://hexdocs.pm/phoenix/scopes.html)"

  slot :inner_block, required: true

  def app(assigns) do
    ~H"""
    <header class="sticky top-0 z-10 border-b border-base-300/80 bg-base-100/80 backdrop-blur-md">
      <nav class="mx-auto flex max-w-5xl flex-wrap items-center gap-x-4 gap-y-2 px-4 py-3.5 sm:px-6 lg:px-8">
        <.link
          navigate={~p"/"}
          class="mr-auto text-base font-bold tracking-tight text-base-content transition hover:text-primary sm:text-lg"
        >
          Metaprogramiranje u C++-u i drugdje
        </.link>

        <ul class="flex flex-wrap items-center gap-x-1 gap-y-1 text-sm font-medium">
          <li>
            <.link
              navigate={~p"/seminar"}
              class="rounded-lg px-3 py-1.5 text-base-content/80 transition hover:bg-base-200 hover:text-base-content"
            >
              Seminar
            </.link>
          </li>
          <li>
            <.link
              navigate={~p"/kod"}
              class="rounded-lg px-3 py-1.5 text-base-content/80 transition hover:bg-base-200 hover:text-base-content"
            >
              Kod
            </.link>
          </li>
          <li>
            <.link
              navigate={~p"/dokazi"}
              class="rounded-lg px-3 py-1.5 text-base-content/80 transition hover:bg-base-200 hover:text-base-content"
            >
              Tvrdnje i dokazi
            </.link>
          </li>
          <li>
            <.link
              navigate={~p"/izvori"}
              class="rounded-lg px-3 py-1.5 text-base-content/80 transition hover:bg-base-200 hover:text-base-content"
            >
              Izvori
            </.link>
          </li>
          <li>
            <.link
              navigate={~p"/rjecnik"}
              class="rounded-lg px-3 py-1.5 text-base-content/80 transition hover:bg-base-200 hover:text-base-content"
            >
              Rječnik
            </.link>
          </li>
          <li>
            <a
              href="/prezentacija.pdf"
              target="_blank"
              rel="noopener noreferrer"
              class="rounded-lg px-3 py-1.5 text-base-content/80 transition hover:bg-base-200 hover:text-base-content"
            >
              Prezentacija
            </a>
          </li>
          <li>
            <a
              href="https://github.com/pozoj3/mp-cpp-seminar"
              target="_blank"
              rel="noopener noreferrer"
              class="rounded-lg px-3 py-1.5 text-base-content/80 transition hover:bg-base-200 hover:text-base-content"
            >
              GitHub
            </a>
          </li>
          <%!-- Odkomentiraj kad dodas rutu za kviz:
          <li><.link navigate={~p"/kviz"} class="link link-hover">Kviz</.link></li>
          --%>
          <li class="ml-2"><.theme_toggle /></li>
        </ul>
      </nav>
    </header>

    <main class="px-4 py-12 sm:px-6 lg:px-8">
      <div class="mx-auto max-w-5xl">
        {render_slot(@inner_block)}
      </div>
    </main>

    <footer class="mt-8 border-t border-base-300/80 bg-base-200/40 px-4 py-8 text-center text-sm text-base-content/60">
      <div class="mx-auto max-w-5xl">
        Petar Grubić · Metaprogramiranje u C++-u i drugdje · 2026.
      </div>
    </footer>

    <button
      id="back-to-top"
      type="button"
      aria-label="Natrag na vrh"
      onclick="window.scrollTo({ top: 0, behavior: 'smooth' })"
      class="btn btn-primary btn-sm fixed bottom-6 right-6 z-20 hidden gap-1.5 rounded-full shadow-lg"
    >
      ↑ Natrag na vrh
    </button>

    <script phx-no-curly-interpolation>
      (() => {
        const btn = document.getElementById("back-to-top");
        if (!btn) return;
        let lastY = window.scrollY;
        window.addEventListener("scroll", () => {
          const y = window.scrollY;
          if (y > 300 && y < lastY) {
            btn.classList.remove("hidden");
          } else {
            btn.classList.add("hidden");
          }
          lastY = y;
        }, { passive: true });
      })();
    </script>

    <.flash_group flash={@flash} />
    """
  end

  @doc """
  Shows the flash group with standard titles and content.

  ## Examples

      <.flash_group flash={@flash} />
  """
  attr :flash, :map, required: true, doc: "the map of flash messages"
  attr :id, :string, default: "flash-group", doc: "the optional id of flash container"

  def flash_group(assigns) do
    ~H"""
    <div id={@id} aria-live="polite">
      <.flash kind={:info} flash={@flash} />
      <.flash kind={:error} flash={@flash} />

      <.flash
        id="client-error"
        kind={:error}
        title={gettext("We can't find the internet")}
        phx-disconnected={
          show(".phx-client-error #client-error")
          |> JS.remove_attribute("hidden", to: ".phx-client-error #client-error")
        }
        phx-connected={hide("#client-error") |> JS.set_attribute({"hidden", ""})}
        hidden
      >
        {gettext("Attempting to reconnect")}
        <.icon name="hero-arrow-path" class="ml-1 size-3 motion-safe:animate-spin" />
      </.flash>

      <.flash
        id="server-error"
        kind={:error}
        title={gettext("Something went wrong!")}
        phx-disconnected={
          show(".phx-server-error #server-error")
          |> JS.remove_attribute("hidden", to: ".phx-server-error #server-error")
        }
        phx-connected={hide("#server-error") |> JS.set_attribute({"hidden", ""})}
        hidden
      >
        {gettext("Attempting to reconnect")}
        <.icon name="hero-arrow-path" class="ml-1 size-3 motion-safe:animate-spin" />
      </.flash>
    </div>
    """
  end

  @doc """
  Provides dark vs light theme toggle based on themes defined in app.css.

  See <head> in root.html.heex which applies the theme before page load.
  """
  def theme_toggle(assigns) do
    ~H"""
    <div class="card relative flex flex-row items-center border-2 border-base-300 bg-base-300 rounded-full">
      <div class="absolute w-1/3 h-full rounded-full border-1 border-base-200 bg-base-100 brightness-200 left-0 [[data-theme=light]_&]:left-1/3 [[data-theme=dark]_&]:left-2/3 [[data-theme-source=system]_&]:!left-0 transition-[left]" />

      <button
        class="flex p-2 cursor-pointer w-1/3"
        phx-click={JS.dispatch("phx:set-theme")}
        data-phx-theme="system"
      >
        <.icon name="hero-computer-desktop-micro" class="size-4 opacity-75 hover:opacity-100" />
      </button>

      <button
        class="flex p-2 cursor-pointer w-1/3"
        phx-click={JS.dispatch("phx:set-theme")}
        data-phx-theme="light"
      >
        <.icon name="hero-sun-micro" class="size-4 opacity-75 hover:opacity-100" />
      </button>

      <button
        class="flex p-2 cursor-pointer w-1/3"
        phx-click={JS.dispatch("phx:set-theme")}
        data-phx-theme="dark"
      >
        <.icon name="hero-moon-micro" class="size-4 opacity-75 hover:opacity-100" />
      </button>
    </div>
    """
  end
end
