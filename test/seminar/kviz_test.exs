defmodule Seminar.KvizTest do
  use Seminar.DataCase

  alias Seminar.Kviz

  describe "pitanja" do
    alias Seminar.Kviz.Pitanje

    import Seminar.KvizFixtures

    @invalid_attrs %{
      aktivno: nil,
      tekst: nil,
      tip: nil,
      opcije: nil,
      tocan_odgovor: nil,
      redoslijed: nil
    }

    test "list_pitanja/0 returns all pitanja" do
      pitanje = pitanje_fixture()
      assert Kviz.list_pitanja() == [pitanje]
    end

    test "get_pitanje!/1 returns the pitanje with given id" do
      pitanje = pitanje_fixture()
      assert Kviz.get_pitanje!(pitanje.id) == pitanje
    end

    test "create_pitanje/1 with valid data creates a pitanje" do
      valid_attrs = %{
        aktivno: true,
        tekst: "some tekst",
        tip: :slobodno,
        opcije: ["option1", "option2"],
        tocan_odgovor: "some tocan_odgovor",
        redoslijed: 42
      }

      assert {:ok, %Pitanje{} = pitanje} = Kviz.create_pitanje(valid_attrs)
      assert pitanje.aktivno == true
      assert pitanje.tekst == "some tekst"
      assert pitanje.tip == :slobodno
      assert pitanje.opcije == ["option1", "option2"]
      assert pitanje.tocan_odgovor == "some tocan_odgovor"
      assert pitanje.redoslijed == 42
    end

    test "create_pitanje/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Kviz.create_pitanje(@invalid_attrs)
    end

    test "update_pitanje/2 with valid data updates the pitanje" do
      pitanje = pitanje_fixture()

      update_attrs = %{
        aktivno: false,
        tekst: "some updated tekst",
        tip: :izbor,
        opcije: ["option1", "option2"],
        tocan_odgovor: "option2",
        redoslijed: 43
      }

      assert {:ok, %Pitanje{} = pitanje} = Kviz.update_pitanje(pitanje, update_attrs)
      assert pitanje.aktivno == false
      assert pitanje.tekst == "some updated tekst"
      assert pitanje.tip == :izbor
      assert pitanje.opcije == ["option1", "option2"]
      assert pitanje.tocan_odgovor == "option2"
      assert pitanje.redoslijed == 43
    end

    test "update_pitanje/2 with invalid data returns error changeset" do
      pitanje = pitanje_fixture()
      assert {:error, %Ecto.Changeset{}} = Kviz.update_pitanje(pitanje, @invalid_attrs)
      assert pitanje == Kviz.get_pitanje!(pitanje.id)
    end

    test "delete_pitanje/1 deletes the pitanje" do
      pitanje = pitanje_fixture()
      assert {:ok, %Pitanje{}} = Kviz.delete_pitanje(pitanje)
      assert_raise Ecto.NoResultsError, fn -> Kviz.get_pitanje!(pitanje.id) end
    end

    test "change_pitanje/1 returns a pitanje changeset" do
      pitanje = pitanje_fixture()
      assert %Ecto.Changeset{} = Kviz.change_pitanje(pitanje)
    end
  end
end
