defmodule SeminarWeb.AdminController do
  use SeminarWeb, :controller

  def index(conn, _params) do
    render(conn, :index)
  end
end
