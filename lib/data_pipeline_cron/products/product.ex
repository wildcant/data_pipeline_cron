defmodule DataPipelineCron.Products.Product do
  use Flow

  use Ash.Resource,
    domain: DataPipelineCron.Products,
    data_layer: AshPostgres.DataLayer,
    extensions: [AshOban]

  postgres do
    table "products"
    repo DataPipelineCron.Repo
  end

  oban do
    domain DataPipelineCron.Products

    scheduled_actions do
      schedule :summary, "*/1 * * * *",
        action: :summary,
        worker_module_name: DataPipelineCron.Products.Product.AshOban.ActionWorker.IngestProducts,
        queue: :default,
        debug?: true
    end
  end

  actions do
    create :create do
      primary? true
    end

    action :summary, :string do
      run fn input, _ ->
        IO.puts("Processing scheduled action")

        result =
          Req.get!("https://dummyjson.com/products").body["products"]
          |> Flow.from_enumerable()
          |> Flow.map(fn product ->
            %__MODULE__{
              title: product["title"],
              description: product["description"],
              price: Money.parse!(product["price"])
            }
          end)
          |> Enum.to_list()

        Enum.each(result, fn product ->
          __MODULE__
          |> Ash.Changeset.new()
          |> Ash.Changeset.for_create(:create, product)
          |> Ash.create!()
        end)

        {:ok, "done"}
      end
    end
  end

  attributes do
    uuid_primary_key :id
    attribute :title, :string
    attribute :description, :string
    attribute :price, :money
  end
end
