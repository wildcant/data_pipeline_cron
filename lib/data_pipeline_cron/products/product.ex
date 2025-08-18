defmodule DataPipelineCron.Products.Product do
  use Ecto.Schema

  @primary_key {:id, :binary_id, autogenerate: true}
  @foreign_key_type :binary_id

  schema "products" do
    field :title, :string
    field :price, Money.Ecto.Amount.Type
    field :description, :string
  end

  def changeset(product, params \\ %{}) do
    product
    |> Ecto.Changeset.cast(params, [:title, :price, :description])
    |> Ecto.Changeset.validate_required([:title, :price, :description])
  end
end
