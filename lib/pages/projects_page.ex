defmodule TfStatic.ProjectsPage do
  use Tableau.Page,
    layout: TfStatic.RootLayout,
    permalink: "/projects",
    title: "Projects"

  import TfStatic

  def template(assigns) do
    projects = Enum.filter(assigns.posts, &  String.match?(&1.permalink, ~r/^\/projects.+/))

        assigns = Map.merge(assigns, %{projects: projects})
    ~H"""
    <p>
      My preference is working in Elixir, I've been developing with Elixir, professionally, for about six years now. The language clicks, it's powerful and fun. 
      Most of my Elixir stuff has been for private clients, helping build large B2B sales portals managing millions in daily sales. Unfortuntally, I can't get into many details here but you can see a few projects below and for Elixir thoughts check out my <a href="https://tfantina.micro.blog/categories/elixir/">microblog#elixir</a>.
    </p>
    <p>
      Elixir aside, over the years I've been able to work with some dozen+ frameworks, languages, and technologies, mostly working for an agency. I've included some of the public facing work below as well as my own ongoing projects and exprements.
    <ul>
        <%= for project <- @projects do %>
          <li>
              <a href="<%= project.permalink %>"> <%= project.title %></a>
              <%= project.meta %>
              <br />
              Technologies used:
              <%= for tag <- project.tech do %>
                <span><%= tag %></span>
              <% end %>
          </li>
        <% end %>
    <ul>

    """
  end
end
