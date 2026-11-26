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

  @doc """
  Generate a sudionik.
  """
  def sudionik_fixture(attrs \\ %{}) do
    {:ok, sudionik} =
      attrs
      |> Enum.into(%{
        ime: "some ime",
        kraj: ~U[2026-11-25 11:08:00Z],
        pocetak: ~U[2026-11-25 11:08:00Z]
      })
      |> Seminar.Kviz.create_sudionik()

    sudionik
  end
end
