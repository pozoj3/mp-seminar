defmodule Seminar.Repo.Migrations.CreateSudionici do
  use Ecto.Migration

  def change do
    create table(:sudionici) do
      add :ime, :string, size: 30, null: false
      add :pocetak, :utc_datetime, null: false
      add :kraj, :utc_datetime

      timestamps(type: :utc_datetime)
    end
  end
end
