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

-- direct
fly launch --dockerfile=Dockerfile --secret="SECRET_KEY_BASE=T70tfqvoICAmdD8oKoHKLNXpVOqx2Th2v27HXwj74ztxpNjyX4FKjY2aR6EUY451" --secret="DATABASE_URL=postgresql://fly-user:InonceOJ3mO9Br4bDBQNyUDs@pgbouncer.z23750vxg4pr96d1.flympg.net/fly-db"

POOLED_DATABASE_URL=postgresql://fly-user:InonceOJ3mO9Br4bDBQNyUDs@pgbouncer.z23750vxg4pr96d1.flympg.net/fly-db
DIRECT_DATABASE_URL=postgresql://fly-user:InonceOJ3mO9Br4bDBQNyUDs@direct.z23750vxg4pr96d1.flympg.net/fly-db

in a direct connection we can use slightly higher pool sizes.

- Make sure the cron machine is always running
fly scale count 1 -a ash-data-pipeline-cron
fly machine update d899235aee51d8 --restart always
