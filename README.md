# Gate

## Development shell

From the repository root, run `nix develop` to use Gate's pinned Elixir 1.20.4,
OTP 29, and PostgreSQL 18 tools. If you use direnv, run `direnv allow` once to
load that shell automatically when you enter the project. Check the versions with
`elixir --version` and `postgres --version`. The shell does not start PostgreSQL.

To start your Phoenix server:

* Run `mix setup` to install and setup dependencies
* Start Phoenix endpoint with `mix phx.server` or inside IEx with `iex -S mix phx.server`

Now you can visit [`localhost:4000`](http://localhost:4000) from your browser.

Ready to run in production? Please [check our deployment guides](https://phoenix.hexdocs.pm/deployment.html).

## Learn more

* Official website: https://www.phoenixframework.org/
* Guides: https://phoenix.hexdocs.pm/overview.html
* Docs: https://phoenix.hexdocs.pm
* Forum: https://elixirforum.com/c/phoenix-forum
* Source: https://github.com/phoenixframework/phoenix
