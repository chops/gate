defmodule GateWeb.PageController do
  use GateWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
