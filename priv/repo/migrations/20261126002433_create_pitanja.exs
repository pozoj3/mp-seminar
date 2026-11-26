defmodule Seminar.Repo.Migrations.CreatePitanja do
  use Ecto.Migration

  def change do
    create table(:pitanja) do
      add :aktivno, :boolean, default: false, null: false
      add :tekst, :text, null: false
      add :tip, :string, null: false
      add :opcije, {:array, :string}, default: [], null: false
      add :tocan_odgovor, :string
      add :redoslijed, :integer, default: 0, null: false

      timestamps(type: :utc_datetime)
    end
  end
end
