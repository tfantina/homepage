import Config

config :tableau, :config, url: "https://travisfantina.com"
config :tableau, Tableau.PostExtension, future: false, dir: ["_posts", "_projects"]
config :tableau, Tableau.PageExtension, dir: ["_pages"]
