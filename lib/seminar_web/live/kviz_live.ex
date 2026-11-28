defmodule SeminarWeb.KvizLive do
  use SeminarWeb, :live_view

  alias Seminar.Kviz
  alias Seminar.Kviz.Sudionik

  @impl true
  def mount(_params, _session, socket) do
    pitanja = Kviz.list_aktivna_pitanja()

    # Za svako aktivno pitanje jedan prazan odgovor, da forma ima polje za njega
    pocetni = %{"odgovori" => Enum.map(pitanja, &%{"pitanje_id" => &1.id})}

    {:ok,
     socket
     |> assign(:page_title, "Kviz")
     |> assign(:pitanja, Map.new(pitanja, &{&1.id, &1}))
     |> assign(:pocetak, sad())
     |> assign(:poslano, false)
     |> assign(:form, to_form(Kviz.change_kviz(%Sudionik{}, pocetni)))}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        Kviz
        <:subtitle>Upiši ime i odgovori na pitanja.</:subtitle>
      </.header>

      <div :if={@poslano} class="rounded-box bg-success/10 p-6 text-center">
        <p class="text-xl font-semibold">Hvala!</p>
        <p class="text-base-content/70">Tvoji odgovori su spremljeni.</p>
      </div>

      <p :if={!@poslano and @pitanja == %{}} class="text-base-content/70">
        Trenutno nema aktivnih pitanja.
      </p>

      <.form
        :if={!@poslano and @pitanja != %{}}
        for={@form}
        id="kviz-form"
        phx-change="validate"
        phx-submit="posalji"
        class="space-y-6"
      >
        <.input field={@form[:ime]} type="text" label="Ime i prezime" maxlength="30" />

        <.inputs_for :let={f} field={@form[:odgovori]}>
          <.polje_pitanja
            :if={pitanje = pitanje_za(f, @pitanja)}
            f={f}
            pitanje={pitanje}
            broj={f.index + 1}
          />
        </.inputs_for>

        <p class="text-sm text-base-content/60">
          Odgovori se spremaju zajedno s imenom za potrebe seminara.
        </p>

        <.button phx-disable-with="Šaljem..." variant="primary">Pošalji odgovore</.button>
      </.form>
    </Layouts.app>
    """
  end

  # Jedno pitanje: tekst + polje za odgovor ovisno o tipu
  attr :f, Phoenix.HTML.Form, required: true
  attr :pitanje, :map, required: true
  attr :broj, :integer, required: true

  defp polje_pitanja(assigns) do
    ~H"""
    <fieldset class="space-y-3 rounded-box border border-base-300 p-4">
      <legend class="px-1 font-semibold">{@broj}. {@pitanje.tekst}</legend>

      <input type="hidden" name={@f[:pitanje_id].name} value={@f[:pitanje_id].value} />

      <div :if={@pitanje.tip == :izbor} class="space-y-2">
        <label :for={opcija <- @pitanje.opcije} class="flex cursor-pointer items-center gap-3">
          <input
            type="radio"
            class="radio radio-sm"
            name={@f[:odgovor].name}
            value={opcija}
            checked={@f[:odgovor].value == opcija}
          />
          <span>{opcija}</span>
        </label>
      </div>

      <.input
        :if={@pitanje.tip == :slobodno}
        field={@f[:odgovor]}
        type="textarea"
        placeholder="Tvoj odgovor"
      />
    </fieldset>
    """
  end

  @impl true
  def handle_event("validate", %{"sudionik" => params}, socket) do
    params = Map.put(params, "pocetak", socket.assigns.pocetak)
    changeset = Kviz.change_kviz(%Sudionik{}, params)

    {:noreply, assign(socket, form: to_form(changeset, action: :validate))}
  end

  def handle_event("posalji", %{"sudionik" => params}, socket) do
    params =
      params
      |> Map.put("pocetak", socket.assigns.pocetak)
      |> Map.put("kraj", sad())

    case Kviz.posalji_kviz(params) do
      {:ok, _sudionik} ->
        {:noreply, assign(socket, poslano: true)}

      {:error, changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  # Pitanje kojem pripada ovaj dio forme. pitanje_id je broj (na početku)
  # ili string (nakon što forma pošalje podatke).
  defp pitanje_za(f, pitanja) do
    case f[:pitanje_id].value do
      id when is_integer(id) -> Map.get(pitanja, id)
      id when is_binary(id) -> Map.get(pitanja, String.to_integer(id))
      _ -> nil
    end
  end

  defp sad, do: DateTime.utc_now() |> DateTime.truncate(:second)
end
