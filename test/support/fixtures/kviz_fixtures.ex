defmodule Seminar.KvizFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `Seminar.Kviz` context.
  """

  @doc """
  Generate a pitanje.
  """
  def pitanje_fixture(attrs \\ %{}) do
    {:ok, pitanje} =
      attrs
      |> Enum.into(%{
        aktivno: true,
        opcije: ["option1", "option2"],
        redoslijed: 42,
        tekst: "some tekst",
        tip: :slobodno,
        tocan_odgovor: "some tocan_odgovor"
      })
      |> Seminar.Kviz.create_pitanje()

    pitanje
  end
end
