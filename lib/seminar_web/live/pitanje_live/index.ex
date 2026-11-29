defmodule SeminarWeb.PitanjeLive.Index do
  use SeminarWeb, :live_view

  alias Seminar.Kviz

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
    <.header>
      Pitanja
      <:actions>
        <.button navigate={~p"/admin/index"}>
          <.icon name="hero-arrow-left" /> Rezultati
        </.button>
        <.button variant="primary" navigate={~p"/admin/pitanja/new"}>
          <.icon name="hero-plus" /> New Pitanje
        </.button>
      </:actions>
    </.header>

      <.table
        id="pitanja"
        rows={@streams.pitanja}
        row_click={fn {_id, pitanje} -> JS.navigate(~p"/admin/pitanja/#{pitanje}") end}
      >
        <:col :let={{_id, pitanje}} label="Aktivno">{if pitanje.aktivno, do: "Da", else: "Ne"}</:col>
        <:col :let={{_id, pitanje}} label="Tekst">{pitanje.tekst}</:col>
        <:col :let={{_id, pitanje}} label="Opcije">{Enum.join(pitanje.opcije, ", ")}</:col>
        <:col :let={{_id, pitanje}} label="Tip">
          {if pitanje.tip == :izbor, do: "Izbor", else: "Slobodan"}
        </:col>
        <:col :let={{_id, pitanje}} label="Redoslijed">{pitanje.redoslijed}</:col>
        <:action :let={{_id, pitanje}}>
          <div class="sr-only">
            <.link navigate={~p"/admin/pitanja/#{pitanje}"}>Show</.link>
          </div>
          <.link navigate={~p"/admin/pitanja/#{pitanje}/edit"}>Edit</.link>
        </:action>
        <:action :let={{id, pitanje}}>
          <.link phx-click={JS.push("toggle", value: %{id: pitanje.id})}>
            {if pitanje.aktivno, do: "Deaktiviraj", else: "Aktiviraj"}
          </.link>
        </:action>
        <:action :let={{_id, pitanje}}>
          <.link
            phx-click={JS.push("delete", value: %{id: pitanje.id})}
            data-confirm="Sigurno obrisati pitanje?"
          >
            Obriši
          </.link>
        </:action>
      </.table>
    </Layouts.app>
    """
  end

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Pitanja")
     |> stream(:pitanja, list_pitanja())}
  end

  @impl true
  def handle_event("delete", %{"id" => id}, socket) do
    pitanje = Kviz.get_pitanje!(id)

    case Kviz.delete_pitanje(pitanje) do
      {:ok, _} ->
        {:noreply, stream_delete(socket, :pitanja, pitanje)}

      {:error, _changeset} ->
        {:noreply,
         put_flash(socket, :error, "Pitanje ima odgovore pa se ne može obrisati. Deaktiviraj ga.")}
    end
  end

  def handle_event("toggle", %{"id" => id}, socket) do
    pitanje = Kviz.get_pitanje!(id)
    {:ok, pitanje} = Kviz.update_pitanje(pitanje, %{aktivno: !pitanje.aktivno})

    {:noreply, stream_insert(socket, :pitanja, pitanje)}
  end

  defp list_pitanja() do
    Kviz.list_pitanja()
  end
end
