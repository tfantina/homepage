defmodule TfStatic.HomePage do
  use Tableau.Page,
    layout: TfStatic.RootLayout,
    permalink: "/"

  import TfStatic

  def template(assigns) do
    ~H"""
    <div class="split-layout">
      <div class="content">
        <p>
          Hi, my name is Travis Fantina. I'm programmer who has worked extensively with Elixir for the past seven years. I'm intersted in a lot but my main
          interest is my family; at least that's where most of my time goes.
        </p>
        <p>
          When I get a few free moments I enjoy building dumb websites like this, making art, hiking, biking, writing, taking photos, watching movies, and a host of other activities.
        </p>
        <p>
          This is my home on the web; I share my thoughts here, but I also catalog the stuff I'm working on, books I've read, etc. That's mostly for personal reference but if it intrests you feel free to take a look!  The site is organized in the following ways:
          <ul>
            <li><a href="/about">/about</a> is just about me, ie. boring. </li>
            <li><a href="/projects">/projects</a> mostly contains things I've done with computers; some for work and some for fun but you can learn more about my life as a programmer there. </li>
            <li><a href="blog.travisfantina.com">/writing</a> is more day to day things captured on my microblog along with some longer thoughts.</li>
          </ul>
        </p>
        <p>
          Feel free to look around, make yourself comfortable, can I get you anything?
        </p>
        <p>
          I will be speaking at BEAM Europe about my experience working in Elixir codebases built by Ruby developers, anti-patterns, and why the migration from Ruby to Elixir
          is not always as smooth as it may sound.
          <br />
          <img src="/images/beam.jpg" alt="BEAM Europe">
        </p>
      </div>
      <div class="photo">
        <img src="images/author-photo.jpg" alt="A photo of Travis Fantina seductively eating tempura yams somewhere in Fukuoka" />
      </div>
    </div>
    """
  end
end
