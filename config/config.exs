# This file is responsible for configuring your application
# and its dependencies with the aid of the Config module.
#
# This configuration file is loaded before any dependency and
# is restricted to this project.

# General application configuration
import Config

defmodule CronExpression do
  def every_minute, do: "*/1 * * * *"
  def every_5_minutes, do: "*/5 * * * *"
  def every_10_minutes, do: "*/10 * * * *"
  def every_30_minutes, do: "*/30 * * * *"
  def every_hour, do: "0 0-23/1 * * *"
  def every_2_hours, do: "0 0-23/2 * * *"
  def every_3_hours, do: "0 0-23/3 * * *"
  def every_4_hours, do: "0 0-23/4 * * *"
  def every_5_hours, do: "0 0-23/5 * * *"
  def every_6_hours, do: "0 0-23/6 * * *"
  def every_7_hours, do: "0 0-23/7 * * *"
  def every_8_hours, do: "0 0-23/8 * * *"
  def every_9_hours, do: "0 0-23/9 * * *"
  def every_10_hours, do: "0 0-23/10 * * *"
  def every_11_hours, do: "0 0-23/11 * * *"
  def every_12_hours, do: "0 0-23/12 * * *"
  def every_day_at_1am, do: "0 01 * * *"
  def every_day_at_2am, do: "0 02 * * *"
  def every_day_at_3am, do: "0 03 * * *"
  def every_day_at_4am, do: "0 04 * * *"
  def every_day_at_5am, do: "0 05 * * *"
  def every_day_at_6am, do: "0 06 * * *"
  def every_day_at_7am, do: "0 07 * * *"
  def every_day_at_8am, do: "0 08 * * *"
  def every_day_at_9am, do: "0 09 * * *"
  def every_day_at_10am, do: "0 10 * * *"
  def every_day_at_11am, do: "0 11 * * *"
  def every_day_at_noon, do: "0 12 * * *"
  def every_day_at_1pm, do: "0 13 * * *"
  def every_day_at_2pm, do: "0 14 * * *"
  def every_day_at_3pm, do: "0 15 * * *"
  def every_day_at_4pm, do: "0 16 * * *"
  def every_day_at_5pm, do: "0 17 * * *"
  def every_day_at_6pm, do: "0 18 * * *"
  def every_day_at_7pm, do: "0 19 * * *"
  def every_day_at_8pm, do: "0 20 * * *"
  def every_day_at_9pm, do: "0 21 * * *"
  def every_day_at_10pm, do: "0 22 * * *"
  def every_day_at_11pm, do: "0 23 * * *"
  def every_day_at_midnight, do: "0 0 * * *"
  def every_week, do: "0 0 * * 0"
  def every_weekday, do: "0 0 * * 1-5"
  def every_weekend, do: "0 0 * * 6,0"
  def every_1st_day_of_month_at_midnight, do: "0 0 1 * *"
  def every_1st_day_of_month_at_noon, do: "0 12 1 * *"
  def every_2nd_hour, do: "0 */2 * * *"
  def every_2nd_hour_from_1am_through_11pm, do: "0 1-23/2 * * *"
  def every_2nd_month, do: "0 0 1 */2 *"
  def every_quarter, do: "0 0 1 */3 *"
  def every_6_months, do: "0 0 1 */6 *"
  def every_year, do: "0 0 1 0 *"
  def every_30_minutes_between_9am_and_5pm, do: "0 */30 9-17 * * *"
  def every_30_minutes_between_9am_and_6pm, do: "0 */30 9-18 * * *"
  def every_30_minutes_between_10am_and_7pm, do: "0 */30 10-19 * * *"
  def monday_to_friday_at_1am, do: "0 0 01 * * 1-5"
  def monday_to_friday_at_2am, do: "0 0 02 * * 1-5"
  def monday_to_friday_at_3am, do: "0 0 03 * * 1-5"
  def monday_to_friday_at_4am, do: "0 0 04 * * 1-5"
  def monday_to_friday_at_5am, do: "0 0 05 * * 1-5"
  def monday_to_friday_at_6am, do: "0 0 06 * * 1-5"
  def monday_to_friday_at_7am, do: "0 0 07 * * 1-5"
  def monday_to_friday_at_8am, do: "0 0 08 * * 1-5"
  def monday_to_friday_at_9am, do: "0 0 09 * * 1-5"
  def monday_to_friday_at_09_30am, do: "0 30 09 * * 1-5"
  def monday_to_friday_at_10am, do: "0 0 10 * * 1-5"
  def monday_to_friday_at_11am, do: "0 0 11 * * 1-5"
  def monday_to_friday_at_11_30am, do: "0 30 11 * * 1-5"
  def monday_to_friday_at_12pm, do: "0 0 12 * * 1-5"
  def monday_to_friday_at_1pm, do: "0 0 13 * * 1-5"
  def monday_to_friday_at_2pm, do: "0 0 14 * * 1-5"
  def monday_to_friday_at_3pm, do: "0 0 15 * * 1-5"
  def monday_to_friday_at_4pm, do: "0 0 16 * * 1-5"
  def monday_to_friday_at_5pm, do: "0 0 17 * * 1-5"
  def monday_to_friday_at_6pm, do: "0 0 18 * * 1-5"
  def monday_to_friday_at_7pm, do: "0 0 19 * * 1-5"
  def monday_to_friday_at_8pm, do: "0 0 20 * * 1-5"
  def monday_to_friday_at_9pm, do: "0 0 21 * * 1-5"
  def monday_to_friday_at_10pm, do: "0 0 22 * * 1-5"
  def monday_to_friday_at_11pm, do: "0 0 23 * * 1-5"
end

config :data_pipeline_cron,
  ecto_repos: [DataPipelineCron.Repo, DataPipelineCron.ObanRepo],
  generators: [timestamp_type: :utc_datetime]

# Configures the endpoint
config :data_pipeline_cron, DataPipelineCronWeb.Endpoint,
  url: [host: "localhost"],
  adapter: Bandit.PhoenixAdapter,
  render_errors: [
    formats: [html: DataPipelineCronWeb.ErrorHTML, json: DataPipelineCronWeb.ErrorJSON],
    layout: false
  ],
  pubsub_server: DataPipelineCron.PubSub,
  live_view: [signing_salt: "Ekrx5ywH"]

config :data_pipeline_cron, Oban,
  engine: Oban.Engines.Basic,
  notifier: Oban.Notifiers.Postgres,
  queues: [default: 10],
  repo: DataPipelineCron.ObanRepo,
  plugins: [
    {Oban.Plugins.Cron,
     crontab: [
       {CronExpression.every_minute(), DataPipelineCron.Worker, args: %{}}
     ]},
    {Oban.Plugins.Pruner, max_age: 60 * 60 * 24 * 7},
    Oban.Plugins.Repeater
  ]

# Configures the mailer
#
# By default it uses the "Local" adapter which stores the emails
# locally. You can see the emails in your browser, at "/dev/mailbox".
#
# For production it's recommended to configure a different adapter
# at the `config/runtime.exs`.
config :data_pipeline_cron, DataPipelineCron.Mailer, adapter: Swoosh.Adapters.Local

# Configure esbuild (the version is required)
config :esbuild,
  version: "0.25.4",
  data_pipeline_cron: [
    args:
      ~w(js/app.js --bundle --target=es2022 --outdir=../priv/static/assets/js --external:/fonts/* --external:/images/* --alias:@=.),
    cd: Path.expand("../assets", __DIR__),
    env: %{"NODE_PATH" => [Path.expand("../deps", __DIR__), Mix.Project.build_path()]}
  ]

# Configure tailwind (the version is required)
config :tailwind,
  version: "4.1.7",
  data_pipeline_cron: [
    args: ~w(
      --input=assets/css/app.css
      --output=priv/static/assets/css/app.css
    ),
    cd: Path.expand("..", __DIR__)
  ]

# Configures Elixir's Logger
config :logger, :default_formatter,
  format: "$time $metadata[$level] $message\n",
  metadata: [:request_id]

# Use Jason for JSON parsing in Phoenix
config :phoenix, :json_library, Jason

# Import environment specific config. This must remain at the bottom
# of this file so it overrides the configuration defined above.
import_config "#{config_env()}.exs"

config :money, default_currency: :USD
