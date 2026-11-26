defmodule Seminar.Kviz.Sudionik do
  use Ecto.Schema
  import Ecto.Changeset

  schema "sudionici" do
    field :ime, :string
    field :pocetak, :utc_datetime
    field :kraj, :utc_datetime

    has_many :odgovori, Seminar.Kviz.Odgovor

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(sudionik, attrs) do
    sudionik
    |> cast(attrs, [:ime, :pocetak, :kraj])
    |> update_change(:ime, &trim_ime/1)
    |> validate_required([:ime, :pocetak])
    |> validate_length(:ime, max: 30, message: "najviše 30 znakova")
    |> validate_kraj()
  end

  defp validate_kraj(changeset) do
    pocetak = get_field(changeset, :pocetak)
    kraj = get_field(changeset, :kraj)

    if pocetak && kraj && DateTime.compare(kraj, pocetak) == :lt do
      add_error(changeset, :kraj, "ne smije biti prije početka")
    else
      changeset
    end
  end

  defp trim_ime(ime) when is_binary(ime), do: String.trim(ime)
  defp trim_ime(ime), do: ime

  @doc """
  Changeset za slanje cijelog kviza: sudionik zajedno sa svim odgovorima.
  """
  def kviz_changeset(sudionik, attrs) do
    sudionik
    |> changeset(attrs)
    |> cast_assoc(:odgovori, with: &Seminar.Kviz.Odgovor.kviz_changeset/2)
  end
end
