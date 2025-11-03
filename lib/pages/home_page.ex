defmodule TfStatic.HomePage do
  use Tableau.Page,
    layout: TfStatic.RootLayout,
    permalink: "/"

  import TfStatic

  def template(assigns) do
    ~H"""
    <p>
      hello, world!
    </p>
    """
  end
end
