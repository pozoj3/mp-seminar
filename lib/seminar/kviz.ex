defmodule Seminar.Kviz do
  @moduledoc """
  The Kviz context.
  """

  import Ecto.Query, warn: false
  alias Seminar.Repo

  alias Seminar.Kviz.Pitanje

  def sljedeci_redoslijed do
    (Repo.aggregate(Pitanje, :max, :redoslijed) || 0) + 1
  end

  @doc """
  Returns the list of pitanja.

  ## Examples

      iex> list_pitanja()
      [%Pitanje{}, ...]

  """
  def list_pitanja do
    Pitanje
    |> order_by([:redoslijed, :id])
    |> Repo.all()
  end

  @doc """
  Return the list of pitanja which have status :aktivno as true.
  """
  def list_aktivna_pitanja do
    Pitanje
    |> where(aktivno: true)
    |> order_by([:redoslijed, :id])
    |> Repo.all()
  end

  @doc """
  Gets a single pitanje.

  Raises `Ecto.NoResultsError` if the Pitanje does not exist.

  ## Examples

      iex> get_pitanje!(123)
      %Pitanje{}

      iex> get_pitanje!(456)
      ** (Ecto.NoResultsError)

  """
  def get_pitanje!(id), do: Repo.get!(Pitanje, id)

  @doc """
  Creates a pitanje.

  ## Examples

      iex> create_pitanje(%{field: value})
      {:ok, %Pitanje{}}

      iex> create_pitanje(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_pitanje(attrs) do
    %Pitanje{}
    |> Pitanje.changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Updates a pitanje.

  ## Examples

      iex> update_pitanje(pitanje, %{field: new_value})
      {:ok, %Pitanje{}}

      iex> update_pitanje(pitanje, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_pitanje(%Pitanje{} = pitanje, attrs) do
    pitanje
    |> Pitanje.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deletes a pitanje.

  ## Examples

      iex> delete_pitanje(pitanje)
      {:ok, %Pitanje{}}

      iex> delete_pitanje(pitanje)
      {:error, %Ecto.Changeset{}}

  """
  def delete_pitanje(%Pitanje{} = pitanje) do
    pitanje
    |> Ecto.Changeset.change()
    |> Ecto.Changeset.no_assoc_constraint(:odgovori,
      message: "pitanje ima odgovore, deaktiviraj ga umjesto brisanja"
    )
    |> Repo.delete()
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking pitanje changes.

  ## Examples

      iex> change_pitanje(pitanje)
      %Ecto.Changeset{data: %Pitanje{}}

  """
  def change_pitanje(%Pitanje{} = pitanje, attrs \\ %{}) do
    Pitanje.changeset(pitanje, attrs)
  end

  alias Seminar.Kviz.Sudionik

  @doc """
  Returns the list of sudionici.

  ## Examples

      iex> list_sudionici()
      [%Sudionik{}, ...]

  """
  def list_sudionici do
    Repo.all(Sudionik)
  end

  @doc """
  Gets a single sudionik.

  Raises `Ecto.NoResultsError` if the Sudionik does not exist.

  ## Examples

      iex> get_sudionik!(123)
      %Sudionik{}

      iex> get_sudionik!(456)
      ** (Ecto.NoResultsError)

  """
  def get_sudionik!(id), do: Repo.get!(Sudionik, id)

  @doc """
  Creates a sudionik.

  ## Examples

      iex> create_sudionik(%{field: value})
      {:ok, %Sudionik{}}

      iex> create_sudionik(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_sudionik(attrs) do
    %Sudionik{}
    |> Sudionik.changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Updates a sudionik.

  ## Examples

      iex> update_sudionik(sudionik, %{field: new_value})
      {:ok, %Sudionik{}}

      iex> update_sudionik(sudionik, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_sudionik(%Sudionik{} = sudionik, attrs) do
    sudionik
    |> Sudionik.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deletes a sudionik.

  ## Examples

      iex> delete_sudionik(sudionik)
      {:ok, %Sudionik{}}

      iex> delete_sudionik(sudionik)
      {:error, %Ecto.Changeset{}}

  """
  def delete_sudionik(%Sudionik{} = sudionik) do
    Repo.delete(sudionik)
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking sudionik changes.

  ## Examples

      iex> change_sudionik(sudionik)
      %Ecto.Changeset{data: %Sudionik{}}

  """
  def change_sudionik(%Sudionik{} = sudionik, attrs \\ %{}) do
    Sudionik.changeset(sudionik, attrs)
  end

  alias Seminar.Kviz.Odgovor

  @doc """
  Returns the list of odgovori.

  ## Examples

      iex> list_odgovori()
      [%Odgovor{}, ...]

  """
  def list_odgovori do
    Repo.all(Odgovor)
  end

  @doc """
  Gets a single odgovor.

  Raises `Ecto.NoResultsError` if the Odgovor does not exist.

  ## Examples

      iex> get_odgovor!(123)
      %Odgovor{}

      iex> get_odgovor!(456)
      ** (Ecto.NoResultsError)

  """
  def get_odgovor!(id), do: Repo.get!(Odgovor, id)

  @doc """
  Creates a odgovor.

  ## Examples

      iex> create_odgovor(%{field: value})
      {:ok, %Odgovor{}}

      iex> create_odgovor(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_odgovor(attrs) do
    %Odgovor{}
    |> Odgovor.changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Updates a odgovor.

  ## Examples

      iex> update_odgovor(odgovor, %{field: new_value})
      {:ok, %Odgovor{}}

      iex> update_odgovor(odgovor, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_odgovor(%Odgovor{} = odgovor, attrs) do
    odgovor
    |> Odgovor.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deletes a odgovor.

  ## Examples

      iex> delete_odgovor(odgovor)
      {:ok, %Odgovor{}}

      iex> delete_odgovor(odgovor)
      {:error, %Ecto.Changeset{}}

  """
  def delete_odgovor(%Odgovor{} = odgovor) do
    Repo.delete(odgovor)
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking odgovor changes.

  ## Examples

      iex> change_odgovor(odgovor)
      %Ecto.Changeset{data: %Odgovor{}}

  """
  def change_odgovor(%Odgovor{} = odgovor, attrs \\ %{}) do
    Odgovor.changeset(odgovor, attrs)
  end

  @doc """
  Sprema sudionika i sve njegove odgovore odjednom.

  Vraća `{:ok, sudionik}` ili `{:error, changeset}`. Ako bilo što nije ispravno,
  ništa se ne sprema.
  """
  def posalji_kviz(attrs) do
    %Sudionik{}
    |> Sudionik.kviz_changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Vraća changeset za formu kviza. Koristit će ga LiveView.
  """
  def change_kviz(%Sudionik{} = sudionik \\ %Sudionik{}, attrs \\ %{}) do
    Sudionik.kviz_changeset(sudionik, attrs)
  end

  @doc """
  Aktivna pitanja, svako sa svojim odgovorima (i sudionikom uz svaki odgovor).
  """
  def list_aktivna_pitanja_s_odgovorima do
    odgovori = from(o in Odgovor, order_by: o.inserted_at, preload: :sudionik)

    Pitanje
    |> where(aktivno: true)
    |> order_by([:redoslijed, :id])
    |> preload(odgovori: ^odgovori)
    |> Repo.all()
  end

  @doc """
  Svi sudionici, najnoviji prvi, svaki sa svojim odgovorima (i pitanjem uz svaki odgovor).
  """
  def list_sudionici_s_odgovorima do
    Sudionik
    |> order_by(desc: :inserted_at)
    |> preload(odgovori: :pitanje)
    |> Repo.all()
  end
end
