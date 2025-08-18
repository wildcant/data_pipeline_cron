defmodule DataPipelineCron.Products.ProductPipeline do
  use Flow

  def sync_products! do
    result =
      Req.get!("https://dummyjson.com/products").body["products"]
      |> Flow.from_enumerable()
      |> Flow.map(fn product ->
        %DataPipelineCron.Products.Product{
          title: product["title"],
          description: product["description"],
          price: Money.parse!(product["price"])
        }
      end)
      |> Enum.to_list()

    Enum.each(result, fn product ->
      product
      |> DataPipelineCron.Products.Product.changeset()
      |> DataPipelineCron.ObanRepo.insert()
    end)

    {:ok}
  end
end
