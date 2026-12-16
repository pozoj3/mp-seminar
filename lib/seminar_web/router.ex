defmodule SeminarWeb.Router do
  use SeminarWeb, :router

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, html: {SeminarWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
  end

  pipeline :api do
    plug :accepts, ["json"]
  end

  pipeline :admin do
    plug :admin_auth
  end

  scope "/", SeminarWeb do
    pipe_through :browser

    get "/seminar", PageController, :seminar
    get "/kod", PageController, :kod
    get "/dokazi", PageController, :dokazi
    get "/izvori", PageController, :izvori
    get "/rjecnik", PageController, :rjecnik

    live "/kviz", KvizLive

    get "/kviz/hvala", KvizController, :hvala

    get "/", PageController, :home
  end

  scope "/admin", SeminarWeb.Admin do
    pipe_through [:browser, :admin]

    get "/", AdminController, :home

    delete "/sudionici/:id", AdminController, :delete_sudionik

    #get "/login", AdminController, :login

    get "/index", AdminController, :index

    #get "/kviz", AdminController, :kviz
  end

  scope "/admin", SeminarWeb do
    pipe_through [:browser, :admin]

    live "/pitanja", PitanjeLive.Index, :index
    live "/pitanja/new", PitanjeLive.Form, :new
    live "/pitanja/:id", PitanjeLive.Show, :show
    live "/pitanja/:id/edit", PitanjeLive.Form, :edit
  end

  # Other scopes may use custom stacks.
  # scope "/api", SeminarWeb do
  #   pipe_through :api
  # end

  # Enable LiveDashboard and Swoosh mailbox preview in development
  if Application.compile_env(:seminar, :dev_routes) do
    # If you want to use the LiveDashboard in production, you should put
    # it behind authentication and allow only admins to access it.
    # If your application does not have an admins-only section yet,
    # you can use Plug.BasicAuth to set up some basic authentication
    # as long as you are also using SSL (which you should anyway).
    import Phoenix.LiveDashboard.Router

    scope "/dev" do
      pipe_through :browser

      live_dashboard "/dashboard", metrics: SeminarWeb.Telemetry
      forward "/mailbox", Plug.Swoosh.MailboxPreview
    end
  end

  defp admin_auth(conn, _opts) do
    Plug.BasicAuth.basic_auth(conn,
      username: "admin",
      password: Application.fetch_env!(:seminar, :admin_password)
    )
  end
end
