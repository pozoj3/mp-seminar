defmodule SeminarWeb.PitanjeLive.Form do
  use SeminarWeb, :live_view

  alias Seminar.Kviz
  alias Seminar.Kviz.Pitanje

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        {@page_title}
        <:subtitle>Tekst, tip, opcije i točan odgovor pitanja.</:subtitle>
      </.header>

      <.form for={@form} id="pitanje-form" phx-change="validate" phx-submit="save">
        <.input field={@form[:aktivno]} type="checkbox" label="Aktivno (prikazuje se u kvizu)" />
        <.input field={@form[:tekst]} type="textarea" label="Tekst pitanja" />
        <.input
          field={@form[:tip]}
          type="select"
          label="Tip"
          prompt="Odaberi tip"
          options={[{"Slobodan odgovor", :slobodno}, {"Izbor (a, b, c… ili da/ne)", :izbor}]}
        />

        <div :if={izbor?(@form)} class="space-y-4">
          <.input
            field={@form[:opcije_tekst]}
            type="textarea"
            label="Opcije (jedna po redu)"
          />
          <.input
            field={@form[:tocan_odgovor]}
            type="select"
            label="Točan odgovor"
            prompt="Odaberi točan odgovor"
            options={opcije(@form)}
          />
        </div>

        <.input field={@form[:redoslijed]} type="number" label="Redoslijed" />

        <footer>
          <.button phx-disable-with="Spremam..." variant="primary">Spremi pitanje</.button>
          <.button navigate={return_path(@return_to, @pitanje)}>Odustani</.button>
        </footer>
      </.form>
    </Layouts.app>
    """
  end

  @impl true
  def mount(params, _session, socket) do
    {:ok,
     socket
     |> assign(:return_to, return_to(params["return_to"]))
     |> apply_action(socket.assigns.live_action, params)}
  end

  defp return_to("show"), do: "show"
  defp return_to(_), do: "index"

  defp apply_action(socket, :edit, %{"id" => id}) do
    pitanje = Kviz.get_pitanje!(id)
    pitanje = %{pitanje | opcije_tekst: Enum.join(pitanje.opcije, "\n")}

    socket
    |> assign(:page_title, "Uredi pitanje")
    |> assign(:pitanje, pitanje)
    |> assign(:form, to_form(Kviz.change_pitanje(pitanje)))
  end

  defp apply_action(socket, :new, _params) do
    pitanje = %Pitanje{redoslijed: Kviz.sljedeci_redoslijed()}

    socket
    |> assign(:page_title, "Novo pitanje")
    |> assign(:pitanje, pitanje)
    |> assign(:form, to_form(Kviz.change_pitanje(pitanje)))
  end

  @impl true
  def handle_event("validate", %{"pitanje" => pitanje_params}, socket) do
    changeset = Kviz.change_pitanje(socket.assigns.pitanje, pitanje_params)
    {:noreply, assign(socket, form: to_form(changeset, action: :validate))}
  end

  def handle_event("save", %{"pitanje" => pitanje_params}, socket) do
    save_pitanje(socket, socket.assigns.live_action, pitanje_params)
  end

  defp save_pitanje(socket, :edit, pitanje_params) do
    case Kviz.update_pitanje(socket.assigns.pitanje, pitanje_params) do
      {:ok, pitanje} ->
        {:noreply,
         socket
         |> put_flash(:info, "Pitanje je spremljeno")
         |> push_navigate(to: return_path(socket.assigns.return_to, pitanje))}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp save_pitanje(socket, :new, pitanje_params) do
    case Kviz.create_pitanje(pitanje_params) do
      {:ok, pitanje} ->
        {:noreply,
         socket
         |> put_flash(:info, "Pitanje je dodano")
         |> push_navigate(to: return_path(socket.assigns.return_to, pitanje))}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp return_path("index", _pitanje), do: ~p"/admin/pitanja"
  defp return_path("show", pitanje), do: ~p"/admin/pitanja/#{pitanje}"

  # Je li u formi odabran tip "izbor"? Vrijednost je atom (iz baze) ili string (iz forme).
  defp izbor?(form), do: to_string(form[:tip].value) == "izbor"

  # Trenutne opcije iz changeseta, za izbornik točnog odgovora
  defp opcije(form), do: Ecto.Changeset.get_field(form.source, :opcije) || []
end
