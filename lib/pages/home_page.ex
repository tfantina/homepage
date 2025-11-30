defmodule TfStatic.HomePage do
  use Tableau.Page,
    layout: TfStatic.RootLayout,
    permalink: "/"

  import TfStatic

  def template(assigns) do
    ~H"""
    <div class="floating-title">
      <h1>Travis Fantina</h1>
      <h2 class="small-text">a virtual home and garden</h2>
    </div>
    <p>
      Hi, my name is Travis Fantina. I'm programmer who has worked extensively with Elixir for the past 6 years. I'm intersted in a lot but my main 
      interest is my family; at least that's where most of my time goes.  
    </p>
    <p>
      When I get a few free moments I enjoy building dumb websites like this, making art, hiking, biking, writing, taking photos, watching movies, and a host of 
      other activities mostly in that order.
    </p>
    <p>
      This is my home on the web; I share my thoughts here, but I also catalog the stuff I'm working on, books I've read, etc. That's mostly for personal reference but if it intrests you feel free to take a look!  The site is organized in the following ways:
      <ul>
        <li><a href="/about">/about</a> is just about me, ie. boring. </li>
        <li><a href="/projects">/projects</a> mostly contains things I've done with computers; some for work and some for fun but you can learn more about my life as a programmer there. </li>
        <li><a href="/writing">/writing</a> is more day to day things captured on my microblog along with some longer thoughts.</li>
      </ul>
    </p>
    <p>
      Feel free to look around, make yourself comfortable, can I get you anything?
    </p>
    """
  end
end
