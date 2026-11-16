defmodule SeminarWeb.PageControllerTest do
  use SeminarWeb.ConnCase

  test "GET / preusmjerava na /seminar", %{conn: conn} do
    conn = get(conn, ~p"/")
    assert redirected_to(conn) == ~p"/seminar"
  end
end
