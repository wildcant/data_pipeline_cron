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
fly launch --dockerfile=Dockerfile --secret="SECRET_KEY_BASE=T70tfqvoICAmdD8oKoHKLNXpVOqx2Th2v27HXwj74ztxpNjyX4FKjY2aR6EUY451" --secret="DATABASE_URL=postgresql://fly-user:MqULIbq4S5Igq5U3Yy3Gfhum@direct.82ylg0197nmrzx19.flympg.net/fly-db"

in a direct connection we can use slightly higher pool sizes.

- Make sure the cron machine is always running
fly scale count 1 -a data-pipeline-cron-direct
fly machine update d899235aee51d8 --restart always