defmodule Seminar.Kviz do
  @moduledoc """
  The Kviz context.
  """

  import Ecto.Query, warn: false
  alias Seminar.Repo

  alias Seminar.Kviz.Pitanje

  @doc """
  Returns the list of pitanja.

  ## Examples

      iex> list_pitanja()
      [%Pitanje{}, ...]

  """
  def list_pitanja do
    Repo.all(Pitanje)
  end

  @doc """
  Return the list of pitanja which have status :aktivno as true.
  """
  def list_aktivna_pitanja do
    Pitanje
    |> where(aktivno: true)
    |> order_by(:redoslijed)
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
    Repo.delete(pitanje)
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
end
