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

    has_many :odgovori, Seminar.Kviz.Odgovor

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(pitanje, attrs) do
    pitanje
    |> cast(attrs, [:aktivno, :tekst, :tip, :opcije, :tocan_odgovor, :redoslijed])
    |> validate_required([:tekst, :tip])
    |> validate_izbor()
  end

  defp validate_izbor(changeset) do
    if get_field(changeset, :tip) == :izbor do
      opcije = get_field(changeset, :opcije) || []
      tocan = get_field(changeset, :tocan_odgovor)

      changeset
      |> provjeri(length(opcije) >= 2, :opcije, "treba barem dvije opcije")
      |> provjeri(is_nil(tocan) or tocan in opcije, :tocan_odgovor, "mora biti jedna od opcija")
    else
      changeset
    end
  end

  defp provjeri(changeset, true, _polje, _poruka), do: changeset
  defp provjeri(changeset, false, polje, poruka), do: add_error(changeset, polje, poruka)
end
