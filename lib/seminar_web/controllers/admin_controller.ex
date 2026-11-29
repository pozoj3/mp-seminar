defmodule SeminarWeb.Admin.AdminController do
  use SeminarWeb, :controller

  def index(conn, _params) do
    render(conn, :index,
      pitanja: Seminar.Kviz.list_aktivna_pitanja_s_odgovorima(),
      sudionici: Seminar.Kviz.list_sudionici_s_odgovorima()
    )
  end

  def login(conn, _params) do
    render(conn, :login)
  end

  def home(conn, _params) do
    redirect(conn, to: ~p"/admin/index")
  end

  def kviz(conn, _params) do
    redirect(conn, to: ~p"/admin/index")
  end

  def delete_sudionik(conn, %{"id" => id}) do
  sudionik = Seminar.Kviz.get_sudionik!(id)
  {:ok, _} = Seminar.Kviz.delete_sudionik(sudionik)

  conn
  |> put_flash(:info, "Obrisan sudionik: #{sudionik.ime}")
  |> redirect(to: ~p"/admin/index")
end
end
