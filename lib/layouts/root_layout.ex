defmodule TfStatic.RootLayout do
  use Tableau.Layout
  import TfStatic

  def template(assigns) do
    links = [
        %{name: "Home", link: "/", active: false}, 
        %{name: "About", link: "/about", active: false},
        %{name: "Projects", link: "/projects", active: false}, 
        %{name: "Writing", link: "https://tfantina.micro.blog", active: false}
      ]
    links = Enum.map(links, fn %{link: permalink} = link -> 
      if permalink == assigns.page[:permalink] do 
        Map.put(link, :active, true)  
      else 
        link
      end 
    end)

    ~H"""
    <!DOCTYPE html>
    <html lang="en">
      <head>
        <meta charset="utf-8" />
        <meta http_equiv="X-UA-Compatible" content="IE=edge" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0" />

        <title>
          <%= [@page[:title], "Travis Fantina"]
              |> Enum.filter(& &1)
              |> Enum.intersperse("|")
              |> Enum.join(" ") %>
        </title>

        <link rel="stylesheet" href="/css/site.css" />
        <script src="/js/site.js"></script>
      </head>

      <body>
        <div class="body-wrapper">
          <nav>
            <%= for link <- links do %>
              <span class="nav-btn-bg">
                <a href="<%= link.link %>" class="<%= if link.active, do: 'active' %>"> <%= link.name %></a>
              </span>
            <% end %>
          </nav>
          <main>
            <div class="floating-title">
              <h1><%= @page[:title] %></h1>
            </div>
            <%= render @inner_content %>
          </main>
        </div>
        <footer>
          <a href="/uses">uses</a> | <a href="/colophon">colophon</a> | Travis Fantina copyright 2009-2025
        </footer>
      </body>

      <%= if Mix.env() == :dev do %>
        <%= Tableau.live_reload(assigns) %>
      <% end %>
    </html>
    """
  end
end

