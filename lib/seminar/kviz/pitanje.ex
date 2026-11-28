defmodule Seminar.Kviz.Pitanje do
  use Ecto.Schema
  import Ecto.Changeset

  schema "pitanja" do
    field :aktivno, :boolean, default: false
    field :tekst, :string
    field :tip, Ecto.Enum, values: [:slobodno, :izbor]
    field :opcije, {:array, :string}, default: []
    field :tocan_odgovor, :string
    field :redoslijed, :integer, default: 0
    field :opcije_tekst, :string, virtual: true

    has_many :odgovori, Seminar.Kviz.Odgovor

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(pitanje, attrs) do
    pitanje
    |> cast(attrs, [:aktivno, :tekst, :tip, :opcije, :tocan_odgovor, :redoslijed])
    |> cast(attrs, [:opcije_tekst], empty_values: [])
    |> opcije_iz_teksta()
    |> validate_required([:tekst, :tip])
    |> ocisti_slobodno()
    |> validate_izbor()
  end

  # "Split\nZagreb\n\nRijeka " -> ["Split", "Zagreb", "Rijeka"]
  defp opcije_iz_teksta(changeset) do
    case get_change(changeset, :opcije_tekst) do
      nil ->
        changeset

      tekst ->
        opcije =
          tekst
          |> String.split("\n")
          |> Enum.map(&String.trim/1)
          |> Enum.reject(&(&1 == ""))

        put_change(changeset, :opcije, opcije)
    end
  end

  # Pitanje sa slobodnim odgovorom nema opcija ni točnog odgovora
  defp ocisti_slobodno(changeset) do
    if get_field(changeset, :tip) == :slobodno do
      changeset
      |> put_change(:opcije, [])
      |> put_change(:tocan_odgovor, nil)
    else
      changeset
    end
  end

  defp validate_izbor(changeset) do
    if get_field(changeset, :tip) == :izbor do
      opcije = get_field(changeset, :opcije) || []
      tocan = get_field(changeset, :tocan_odgovor)

      changeset
      |> provjeri(length(opcije) >= 2, :opcije_tekst, "treba barem dvije opcije")
      |> provjeri(is_nil(tocan) or tocan in opcije, :tocan_odgovor, "mora biti jedna od opcija")
    else
      changeset
    end
  end

  defp provjeri(changeset, true, _polje, _poruka), do: changeset
  defp provjeri(changeset, false, polje, poruka), do: add_error(changeset, polje, poruka)
end
