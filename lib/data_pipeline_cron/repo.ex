defmodule DataPipelineCron.Repo do
  use Ecto.Repo,
    otp_app: :data_pipeline_cron,
    adapter: Ecto.Adapters.Postgres
end
