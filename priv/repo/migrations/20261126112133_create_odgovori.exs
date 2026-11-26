defmodule Seminar.Repo.Migrations.CreateOdgovori do
  use Ecto.Migration

  def change do
    create table(:odgovori) do
      add :odgovor, :text
      add :sudionik_id, references(:sudionici, on_delete: :delete_all), null: false
      add :pitanje_id, references(:pitanja, on_delete: :restrict), null: false
      timestamps(type: :utc_datetime)
    end

    create index(:odgovori, [:pitanje_id])
    create unique_index(:odgovori, [:sudionik_id, :pitanje_id])
  end
end
