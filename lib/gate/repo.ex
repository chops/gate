defmodule Gate.Repo do
  use AshPostgres.Repo, otp_app: :gate

  def min_pg_version, do: %Version{major: 18, minor: 0, patch: 0}
  def installed_extensions, do: ["ash-functions"]
end
