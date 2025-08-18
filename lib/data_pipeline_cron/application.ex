defmodule DataPipelineCron.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    oban_options = oban_opts()
    IO.inspect("Oban options: #{inspect(oban_options)}", label: "Oban options")

    children = [
      DataPipelineCronWeb.Telemetry,
      DataPipelineCron.Repo,
      {Oban, oban_options},
      {DNSCluster,
       query: Application.get_env(:data_pipeline_cron, :dns_cluster_query) || :ignore},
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

  defp oban_opts do
    env_queues = System.get_env("OBAN_QUEUES")

    :data_pipeline_cron
    |> Application.get_env(Oban)
    |> Keyword.update(:queues, [], &queues(env_queues, &1))
  end

  defp queues("*", defaults), do: defaults
  defp queues(nil, defaults), do: defaults
  defp queues(_, false), do: false

  defp queues(values, _defaults) when is_binary(values) do
    values
    |> String.split(" ", trim: true)
    |> Enum.map(&String.split(&1, ",", trim: true))
    |> Keyword.new(fn [queue, limit] ->
      {String.to_existing_atom(queue), String.to_integer(limit)}
    end)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    DataPipelineCronWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
