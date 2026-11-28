defmodule SeminarWeb.PitanjeLiveTest do
  use SeminarWeb.ConnCase

  import Phoenix.LiveViewTest
  import Seminar.KvizFixtures

  setup %{conn: conn} do
    lozinka = Application.fetch_env!(:seminar, :admin_password)
    auth = Plug.BasicAuth.encode_basic_auth("admin", lozinka)
    %{conn: put_req_header(conn, "authorization", auth)}
  end

  # Pitanja sa slobodnim odgovorom, jer kod njih forma nema polja za opcije.
  # Pitanja s izborom testiraju se u test/seminar/kviz_test.exs.
  @create_attrs %{aktivno: true, tekst: "some tekst", tip: :slobodno, redoslijed: 42}
  @update_attrs %{aktivno: false, tekst: "some updated tekst", tip: :slobodno, redoslijed: 43}
  @invalid_attrs %{aktivno: false, tekst: nil, tip: nil, redoslijed: nil}

  defp create_pitanje(_) do
    pitanje = pitanje_fixture()

    %{pitanje: pitanje}
  end

  describe "Index" do
    setup [:create_pitanje]

    test "lists all pitanja", %{conn: conn, pitanje: pitanje} do
      {:ok, _index_live, html} = live(conn, ~p"/admin/pitanja")

      assert html =~ "Listing Pitanja"
      assert html =~ pitanje.tekst
    end

    test "saves new pitanje", %{conn: conn} do
      {:ok, index_live, _html} = live(conn, ~p"/admin/pitanja")

      assert {:ok, form_live, _} =
               index_live
               |> element("a", "New Pitanje")
               |> render_click()
               |> follow_redirect(conn, ~p"/admin/pitanja/new")

      assert render(form_live) =~ "Novo pitanje"

      assert form_live
             |> form("#pitanje-form", pitanje: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert {:ok, index_live, _html} =
               form_live
               |> form("#pitanje-form", pitanje: @create_attrs)
               |> render_submit()
               |> follow_redirect(conn, ~p"/admin/pitanja")

      html = render(index_live)
      assert html =~ "Pitanje je dodano"
      assert html =~ "some tekst"
    end

    test "updates pitanje in listing", %{conn: conn, pitanje: pitanje} do
      {:ok, index_live, _html} = live(conn, ~p"/admin/pitanja")

      assert {:ok, form_live, _html} =
               index_live
               |> element("#pitanja-#{pitanje.id} a", "Edit")
               |> render_click()
               |> follow_redirect(conn, ~p"/admin/pitanja/#{pitanje}/edit")

      assert render(form_live) =~ "Uredi pitanje"

      assert form_live
             |> form("#pitanje-form", pitanje: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert {:ok, index_live, _html} =
               form_live
               |> form("#pitanje-form", pitanje: @update_attrs)
               |> render_submit()
               |> follow_redirect(conn, ~p"/admin/pitanja")

      html = render(index_live)
      assert html =~ "Pitanje je spremljeno"
      assert html =~ "some updated tekst"
    end

    test "deletes pitanje in listing", %{conn: conn, pitanje: pitanje} do
      {:ok, index_live, _html} = live(conn, ~p"/admin/pitanja")

      assert index_live |> element("#pitanja-#{pitanje.id} a", "Obriši") |> render_click()
      refute has_element?(index_live, "#pitanja-#{pitanje.id}")
    end

    test "toggles aktivno in listing", %{conn: conn, pitanje: pitanje} do
      {:ok, index_live, _html} = live(conn, ~p"/admin/pitanja")
      gumb = if pitanje.aktivno, do: "Deaktiviraj", else: "Aktiviraj"
      novi = if pitanje.aktivno, do: "Aktiviraj", else: "Deaktiviraj"

      index_live |> element("#pitanja-#{pitanje.id} a", gumb) |> render_click()

      assert has_element?(index_live, "#pitanja-#{pitanje.id} a", novi)
      assert Seminar.Kviz.get_pitanje!(pitanje.id).aktivno == !pitanje.aktivno
    end
  end

  describe "Show" do
    setup [:create_pitanje]

    test "displays pitanje", %{conn: conn, pitanje: pitanje} do
      {:ok, _show_live, html} = live(conn, ~p"/admin/pitanja/#{pitanje}")

      assert html =~ "Show Pitanje"
      assert html =~ pitanje.tekst
    end

    test "updates pitanje and returns to show", %{conn: conn, pitanje: pitanje} do
      {:ok, show_live, _html} = live(conn, ~p"/admin/pitanja/#{pitanje}")

      assert {:ok, form_live, _} =
               show_live
               |> element("a", "Edit")
               |> render_click()
               |> follow_redirect(conn, ~p"/admin/pitanja/#{pitanje}/edit?return_to=show")

      assert render(form_live) =~ "Uredi pitanje"

      assert form_live
             |> form("#pitanje-form", pitanje: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert {:ok, show_live, _html} =
               form_live
               |> form("#pitanje-form", pitanje: @update_attrs)
               |> render_submit()
               |> follow_redirect(conn, ~p"/admin/pitanja/#{pitanje}")

      html = render(show_live)
      assert html =~ "Pitanje je spremljeno"
      assert html =~ "some updated tekst"
    end
  end
end
