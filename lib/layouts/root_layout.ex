defmodule TfStatic.RootLayout do
  use Tableau.Layout
  import TfStatic

  def template(assigns) do
    links = [
      %{name: "Home", link: "/index", active: false},
      %{name: "About", link: "/about", active: false},
      %{name: "Projects", link: "/projects", active: false},
      %{name: "Writing", link: "https://blog.travisfantina.com", active: false},
      %{name: "Say Hello", link: "/contact", active: false}
    ]

    links =
      Enum.map(links, fn %{link: permalink} = link ->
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
        <header>
          <div class="content d-flex">
          <div class="logo">
            <?xml version="1.0" encoding="UTF-8"?>
            <svg width="57px" height="78px" viewBox="0 0 57 78" version="1.1" xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink">
                <title>Logo</title>
                <g id="2027" stroke="none" stroke-width="1" fill="none" fill-rule="evenodd">
                    <g id="TF-Main" transform="translate(-122.000000, -27.000000)" fill-rule="nonzero">
                        <g id="Logo" transform="translate(122.000000, 27.000000)">
                            <path d="M30.8287293,13.1521739 L30.8287293,54.2028986 C30.8287293,54.6431255 30.4725359,55 30.0331492,55 L17.3038674,55 C16.8644806,55 16.5082873,54.6431255 16.5082873,54.2028986 L16.5082873,13.1521739 L0.79558011,13.1521739 C0.356193348,13.1521739 0,12.7952994 0,12.3550725 L0,0.797101449 C0,0.356874475 0.356193348,0 0.79558011,0 L36,0 L36,13.1521739 L30.8287293,13.1521739 Z" id="Combined-Shape" fill="var(--primary-accent)"></path>
                            <polygon id="Rectangle" fill="var(--primary-accent--muted)" points="36 0 57 5.9375 57 19 36 13.0625"></polygon>
                            <path d="M45.8,28.462404 L45.8,42.6519205 L56.3622436,34.8508085 C56.5398972,34.7195963 56.7903612,34.7571381 56.9216704,34.9346606 C56.9725452,35.0034404 57,35.0867132 57,35.1722414 L57,46.9652192 C57,47.3456011 56.8193894,47.7034224 56.5132692,47.9295179 L45.8,55.8421753 L45.8,69.6217697 C45.8,70.0799628 45.5754602,70.5091143 45.1989192,70.7705853 L34.942394,77.8927392 C34.670276,78.0816986 34.2963856,78.014448 34.1072868,77.7425309 C34.0374366,77.6420891 34,77.5227024 34,77.4003897 L34,37.1777042 L34,23.9874494 L57,7 L57,20.1902548 L45.8,28.462404 Z" id="Combined-Shape" fill="var(--primary-accent--light)"></path>
                        </g>
                    </g>
                </g>
            </svg>
            </div>
            <h1><%= @page[:title] || "Travis Fantina" %></h1>
          </div>
        </header>
        <div class="body-texture"></div>
        <div class="body-wrapper">
          <nav>
            <input class="mobile-nav-toggle" type="checkbox" id="nav-menu" />
            <label class="mobile-nav-menu" for="nav-menu">
              <span></span>
              <span></span>
              <span></span>
            </label>
            <div class="nav-items">
              <%= for link <- links do %>
                <span class="nav-btn-bg">
                  <a href="<%= link.link %>" class="<%= if link.active, do: 'active' %>"> <%= link.name %></a>
                </span>
              <% end %>
            </div>
          </nav>
          <main>
            <%= render @inner_content %>
          </main>
        </div>
        <footer>
          <span><a href="/uses">uses</a></span>
          <span><a href="/colophon">colophon</a></span>
          <span><a href="/now">now</a></span>
          <span>Travis Fantina copyright 2009-2026</span>
          <span>Made with ❤️ not 🤖</span>
        </footer>
      </body>

      <%= if Mix.env() == :dev do %>
        <%= Tableau.live_reload(assigns) %>
      <% end %>
    </html>
    """
  end
end
