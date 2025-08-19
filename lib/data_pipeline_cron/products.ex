defmodule DataPipelineCron.Products do
  use Ash.Domain,
    otp_app: :data_pipeline_cron

  resources do
    resource DataPipelineCron.Products.Product
  end
end
