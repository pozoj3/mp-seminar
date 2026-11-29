defmodule SeminarWeb.KvizController do
  use SeminarWeb, :controller

  def hvala(conn, _params) do
    conn
    |> put_session(:kviz_poslan, true)
    |> render(:hvala)
  end
end
