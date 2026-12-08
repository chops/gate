defmodule Gate.Repo do
  use Ecto.Repo,
    otp_app: :gate,
    adapter: Ecto.Adapters.Postgres
end
