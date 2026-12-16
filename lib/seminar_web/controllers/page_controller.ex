defmodule SeminarWeb.PageController do
  use SeminarWeb, :controller

  def home(conn, _params) do
    redirect(conn, to: ~p"/seminar")
  end

  def seminar(conn, _params) do
    render(conn, :seminar)
  end

  def kod(conn, _params) do
    render(conn, :kod)
  end

  def dokazi(conn, _params) do
    render(conn, :dokazi)
  end

  def izvori(conn, _params) do
    render(conn, :izvori)
  end

  def rjecnik(conn, _params) do
    render(conn, :rjecnik)
  end

  def kviz(conn, _params) do
    render(conn, :kviz)
  end
end
