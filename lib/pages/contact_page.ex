defmodule TfStatic.ContactPage do
  use Tableau.Page,
    layout: TfStatic.RootLayout,
    permalink: "/contact"

  import TfStatic

  def template(assigns) do
    ~H"""
    <div class="content">
      <h2>I'd like to chat with you...</h2>
      <p>
        My schedule is mostly filled with consulting work but I'm always open to new oppertunities especially working with Elixir or for 
        non-profits trying to make the world a better place. If that sounds like you drop a dime. 
      </p>
      <p>
        I'm also happy to just get to know people; technology is allowing us to drift apart don't let it happen. Reach out, say hi, get to know
        know someone. It doesn't have to be me but I'd be flattered if it was.
      <p>
        <ul>
          <li>You can email me <a href="mailto:hi@travisfantina.com">hi[at]travisfantina[dot]com</a></li>
          <li>Find me on Signal <i>tfantina.05</i>
          <li>Arrange a meeting via <a href="https://calendly.com/tfantina">Calendly</a></li>
        </ul>
      </p>
    </div>
    """
  end
end
