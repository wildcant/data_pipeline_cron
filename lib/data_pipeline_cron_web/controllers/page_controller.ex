defmodule DataPipelineCronWeb.PageController do
  use DataPipelineCronWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
