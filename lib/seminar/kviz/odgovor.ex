defmodule Seminar.Kviz.Odgovor do
  use Ecto.Schema
  import Ecto.Changeset

  schema "odgovori" do
    field :odgovor, :string
    belongs_to :sudionik, Seminar.Kviz.Sudionik
    belongs_to :pitanje, Seminar.Kviz.Pitanje

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(odgovor, attrs) do
    odgovor
    |> cast(attrs, [:odgovor, :sudionik_id, :pitanje_id])
    |> validate_required([:sudionik_id, :pitanje_id])
    |> assoc_constraint(:sudionik)
    |> assoc_constraint(:pitanje)
    |> unique_constraint([:sudionik_id, :pitanje_id],
      message: "već postoji odgovor na ovo pitanje"
    )
  end

  @doc """
  Changeset za odgovor koji se sprema zajedno sa sudionikom (vidi `Kviz.posalji_kviz/1`).
  `sudionik_id` ne treba zadavati, Ecto ga postavi sam.
  """
  def kviz_changeset(odgovor, attrs) do
    odgovor
    |> cast(attrs, [:odgovor, :pitanje_id])
    |> validate_required([:pitanje_id])
    |> assoc_constraint(:pitanje)
    |> unique_constraint([:sudionik_id, :pitanje_id],
      message: "već postoji odgovor na ovo pitanje"
    )
  end
end
