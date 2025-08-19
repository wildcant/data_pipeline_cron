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
      schedule :ingestion_cron, "*/1 * * * *",
        action: :ingest_products,
        worker_module_name: DataPipelineCron.Products.Product.AshOban.ActionWorker.Ingestion,
        queue: :default,
        debug?: true
    end
  end

  actions do
    create :create do
      accept [:title, :description, :price, :external_id]
      primary? true
    end

    # Test with: Ash.ActionInput.for_action(DataPipelineCron.Products.Product, :summary, %{}) |> Ash.run_action()
    action :ingest_products, :string do
      run fn input, _ ->
        IO.puts("Processing scheduled action")

        Req.get!("https://dummyjson.com/products").body["products"]
        |> Flow.from_enumerable()
        |> Flow.map(fn product ->
          %{
            title: product["title"],
            description: product["description"],
            price: Money.from_float!(:USD, product["price"]),
            external_id: product["id"]
          }
        end)
        |> Enum.to_list()
        |> (&Ash.bulk_create(&1, __MODULE__, :create,
              upsert?: true,
              upsert_identity: :external_id,
              upsert_fields: [:description, :price, :title]
            )).()

        IO.puts("Successfully ingested products")

        {:ok, "done"}
      end
    end
  end

  attributes do
    uuid_primary_key :id
    attribute :title, :string
    attribute :description, :string
    attribute :price, :money
    attribute :external_id, :integer
  end

  identities do
    identity :external_id, [:external_id]
  end
end
