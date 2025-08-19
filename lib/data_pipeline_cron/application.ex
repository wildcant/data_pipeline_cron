defmodule DataPipelineCron.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    # Log all environment variables
    System.get_env()
    |> IO.inspect(label: "Environment variables")

    children = [
      DataPipelineCronWeb.Telemetry,
      DataPipelineCron.Repo,
      DataPipelineCron.ObanRepo,
      {DNSCluster,
       query: Application.get_env(:data_pipeline_cron, :dns_cluster_query) || :ignore},
      {Oban,
       AshOban.config(
         Application.fetch_env!(:data_pipeline_cron, :ash_domains),
         Application.fetch_env!(:data_pipeline_cron, Oban)
       )},
      {Phoenix.PubSub, name: DataPipelineCron.PubSub},
      # Start a worker by calling: DataPipelineCron.Worker.start_link(arg)
      # {DataPipelineCron.Worker, arg},
      # Start to serve requests, typically the last entry
      DataPipelineCronWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: DataPipelineCron.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    DataPipelineCronWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
