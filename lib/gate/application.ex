defmodule Gate.Application do
  # See https://elixir.hexdocs.pm/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      GateWeb.Telemetry,
      Gate.Repo,
      {DNSCluster, query: Application.get_env(:gate, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: Gate.PubSub},
      # Start a worker by calling: Gate.Worker.start_link(arg)
      # {Gate.Worker, arg},
      # Start to serve requests, typically the last entry
      GateWeb.Endpoint
    ]

    # See https://elixir.hexdocs.pm/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: Gate.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    GateWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
