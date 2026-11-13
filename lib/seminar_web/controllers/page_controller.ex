defmodule SeminarWeb.PageController do
  use SeminarWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
