defmodule DataPipelineCron.Worker do
  use Oban.Worker, queue: :default, max_attempts: 3

  @impl Oban.Worker
  def perform(%Oban.Job{}) do
    IO.puts("Syncing products")

    DataPipelineCron.Products.ProductPipeline.sync_products!()

    :ok
  end
end
