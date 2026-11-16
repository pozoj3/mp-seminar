defmodule SeminarWeb.PageController do
  use SeminarWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end

  def seminar(conn, _params) do
    render(conn, :seminar)
  end

  def kod(conn, _params) do
    render(conn, :kod)
  end
end
