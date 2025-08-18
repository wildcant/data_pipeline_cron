defmodule DataPipelineCron.Repo.Migrations.CreateProduct do
  use Ecto.Migration

  def change do
    create table(:products, primary_key: false) do
      add :id, :uuid, null: false, default: fragment("gen_random_uuid()"), primary_key: true
      add :title, :string
      add :price, :integer
      add :description, :string

      timestamps(default: fragment("(now() AT TIME ZONE 'utc')"))
    end
  end
end
