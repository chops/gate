defmodule Gate.Runs.Run do
  use Ash.Resource,
    otp_app: :gate,
    domain: Gate.Runs,
    data_layer: AshPostgres.DataLayer

  postgres do
    table "runs"
    repo Gate.Repo
  end

  attributes do
    uuid_primary_key :id
    attribute :prompt, :string do
      allow_nil? false
      constraints trim?: false
    end
    attribute :reply, :string
    attribute :error, :string
  end

  actions do
    defaults [:read]

    create :create do
      accept [:prompt]
    end
  end
end
