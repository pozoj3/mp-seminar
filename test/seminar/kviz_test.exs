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

  describe "sudionici" do
    alias Seminar.Kviz.Sudionik

    import Seminar.KvizFixtures

    @invalid_attrs %{ime: nil, pocetak: nil, kraj: nil}

    test "list_sudionici/0 returns all sudionici" do
      sudionik = sudionik_fixture()
      assert Kviz.list_sudionici() == [sudionik]
    end

    test "get_sudionik!/1 returns the sudionik with given id" do
      sudionik = sudionik_fixture()
      assert Kviz.get_sudionik!(sudionik.id) == sudionik
    end

    test "create_sudionik/1 with valid data creates a sudionik" do
      valid_attrs = %{
        ime: "some ime",
        pocetak: ~U[2026-11-25 11:08:00Z],
        kraj: ~U[2026-11-25 11:08:00Z]
      }

      assert {:ok, %Sudionik{} = sudionik} = Kviz.create_sudionik(valid_attrs)
      assert sudionik.ime == "some ime"
      assert sudionik.pocetak == ~U[2026-11-25 11:08:00Z]
      assert sudionik.kraj == ~U[2026-11-25 11:08:00Z]
    end

    test "create_sudionik/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Kviz.create_sudionik(@invalid_attrs)
    end

    test "update_sudionik/2 with valid data updates the sudionik" do
      sudionik = sudionik_fixture()

      update_attrs = %{
        ime: "some updated ime",
        pocetak: ~U[2026-11-26 11:08:00Z],
        kraj: ~U[2026-11-26 11:08:00Z]
      }

      assert {:ok, %Sudionik{} = sudionik} = Kviz.update_sudionik(sudionik, update_attrs)
      assert sudionik.ime == "some updated ime"
      assert sudionik.pocetak == ~U[2026-11-26 11:08:00Z]
      assert sudionik.kraj == ~U[2026-11-26 11:08:00Z]
    end

    test "update_sudionik/2 with invalid data returns error changeset" do
      sudionik = sudionik_fixture()
      assert {:error, %Ecto.Changeset{}} = Kviz.update_sudionik(sudionik, @invalid_attrs)
      assert sudionik == Kviz.get_sudionik!(sudionik.id)
    end

    test "delete_sudionik/1 deletes the sudionik" do
      sudionik = sudionik_fixture()
      assert {:ok, %Sudionik{}} = Kviz.delete_sudionik(sudionik)
      assert_raise Ecto.NoResultsError, fn -> Kviz.get_sudionik!(sudionik.id) end
    end

    test "change_sudionik/1 returns a sudionik changeset" do
      sudionik = sudionik_fixture()
      assert %Ecto.Changeset{} = Kviz.change_sudionik(sudionik)
    end
  end

  describe "odgovori" do
    alias Seminar.Kviz.Odgovor

    import Seminar.KvizFixtures

    test "create_odgovor/1 sprema odgovor sudionika na pitanje" do
      sudionik = sudionik_fixture()
      pitanje = pitanje_fixture()

      assert {:ok, %Odgovor{} = odgovor} =
               Kviz.create_odgovor(%{
                 odgovor: "Zagreb",
                 sudionik_id: sudionik.id,
                 pitanje_id: pitanje.id
               })

      assert odgovor.odgovor == "Zagreb"
    end

    test "create_odgovor/1 bez sudionika i pitanja vraća grešku" do
      assert {:error, %Ecto.Changeset{}} = Kviz.create_odgovor(%{odgovor: "x"})
    end

    test "isti sudionik ne može dvaput odgovoriti na isto pitanje" do
      odgovor = odgovor_fixture()

      assert {:error, changeset} =
               Kviz.create_odgovor(%{
                 odgovor: "y",
                 sudionik_id: odgovor.sudionik_id,
                 pitanje_id: odgovor.pitanje_id
               })

      assert "već postoji odgovor na ovo pitanje" in errors_on(changeset).sudionik_id
    end

    test "brisanje sudionika briše i njegove odgovore" do
      odgovor = odgovor_fixture()
      sudionik = Kviz.get_sudionik!(odgovor.sudionik_id)

      assert {:ok, _} = Kviz.delete_sudionik(sudionik)
      assert_raise Ecto.NoResultsError, fn -> Kviz.get_odgovor!(odgovor.id) end
    end
  end
end
