defmodule Gate.Runs do
  use Ash.Domain, otp_app: :gate

  resources do
    resource Gate.Runs.Run
  end
end
