defmodule Seminar.Repo do
  use Ecto.Repo,
    otp_app: :seminar,
    adapter: Ecto.Adapters.Postgres
end
