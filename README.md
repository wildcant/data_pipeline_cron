# DataPipelineCron

To start your Phoenix server:

* Run `mix setup` to install and setup dependencies
* Start Phoenix endpoint with `mix phx.server` or inside IEx with `iex -S mix phx.server`

Now you can visit [`localhost:4000`](http://localhost:4000) from your browser.

Ready to run in production? Please [check our deployment guides](https://hexdocs.pm/phoenix/deployment.html).

## Learn more

* Official website: https://www.phoenixframework.org/
* Guides: https://hexdocs.pm/phoenix/overview.html
* Docs: https://hexdocs.pm/phoenix
* Forum: https://elixirforum.com/c/phoenix-forum
* Source: https://github.com/phoenixframework/phoenix

- Run production mode in local.
MIX_ENV=prod DATABASE_URL=postgres://postgres:postgres@localhost:5432/data_pipeline_cron_dev SECRET_KEY_BASE=f4e7a3c4b3f6e0a96c8bffbb29ad13ec84782b3c9af9d92d6725cf3b6f0bcd89a7fce0e0d61a21771d82d746f8d90b51 TOKEN_SIGNING_SECRET=f4e7a3c4b3f6e0a96c8bffbb29ad13ec84782b3c9af9d92d6725cf3b6f0bcd89a7fce0e0d61a21771d82d746f8d90b51 PHX_HOST=localhost PORT=4000 OBAN_QUEUES="default,10" iex -S mix phx.server 

-- bouncer
fly launch --dockerfile=Dockerfile --secret="SECRET_KEY_BASE=T70tfqvoICAmdD8oKoHKLNXpVOqx2Th2v27HXwj74ztxpNjyX4FKjY2aR6EUY451" --secret="DATABASE_URL=postgresql://fly-user:k5UJaQG90iWkwgdiz3efJqIV@pgbouncer.nlkxjo58pzloy93v.flympg.net/bouncer"

The recommended setup with Ecto behind PgBouncer connection with transaction is to set prepare: :unnamed to avoid protocol and idle disconnect issues (docs)[https://hexdocs.pm/postgrex/Postgrex.html#start_link/1-pgbouncer].
On the Basic plan it’s best to keep pool sizes pretty modest (e.g. 8 for API, 6 for Oban), since oversized pools can sit idle and trigger the tcp recv (idle) errors you’re seeing.
Postgres LISTEN/NOTIFY doesn’t work through PgBouncer in transaction mode (github issue)[https://github.com/pgbouncer/pgbouncer/issues/655], so for Oban you’ll either need to enable the (Repeater)[https://hexdocs.pm/oban/2.6.0/Oban.Plugins.Repeater.html] plugin or run Oban’s notifier through a small direct connection while leaving everything else pooled.

- Make sure the cron machine is always running
fly scale count 1 -a data-pipeline-cron-bouncer
fly machine update d8d453da256008 --restart always