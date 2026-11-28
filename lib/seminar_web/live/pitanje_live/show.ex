defmodule SeminarWeb.PitanjeLive.Show do
  use SeminarWeb, :live_view

  alias Seminar.Kviz

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        Pitanje {@pitanje.id}
        <:subtitle>This is a pitanje record from your database.</:subtitle>
        <:actions>
          <.button navigate={~p"/admin/pitanja"}>
            <.icon name="hero-arrow-left" />
          </.button>
          <.button variant="primary" navigate={~p"/admin/pitanja/#{@pitanje}/edit?return_to=show"}>
            <.icon name="hero-pencil-square" /> Edit pitanje
          </.button>
        </:actions>
      </.header>

      <.list>
        <:item title="Aktivno">{@pitanje.aktivno}</:item>
        <:item title="Tekst">{@pitanje.tekst}</:item>
        <:item title="Tip">{@pitanje.tip}</:item>
        <:item title="Opcije">{@pitanje.opcije}</:item>
        <:item title="Tocan odgovor">{@pitanje.tocan_odgovor}</:item>
        <:item title="Redoslijed">{@pitanje.redoslijed}</:item>
      </.list>
    </Layouts.app>
    """
  end

  @impl true
  def mount(%{"id" => id}, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Show Pitanje")
     |> assign(:pitanje, Kviz.get_pitanje!(id))}
  end
end
