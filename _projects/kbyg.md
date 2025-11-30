---
layout: TfStatic.RootLayout
title: "KBYG"
permalink: /projects/:title/
date: 2023-11-02 
meta: "Marketing for a non-profit promoting avalanche safety, partnering with Sherpas Cinema to release a film"
tech: ["JavaScript", "Svelte", "GSAP"]
---
![KBYG Header Gif](/images/kbyg.gif)
# Know Before You Go

* Apr - Oct 2022
* SvelteKit
* GSAP
* [KBYG.org](https://kbyg.org)


The Know Before You Go program brings avalanche awareness and backcountry safety to classrooms and organizations around the world. Having 
partnered with Academy Award winners, Sherpas Cinemas, KBYG launched a full rebrand of their course as well as a feature documentary, __To the Hills and Back__. I was the lead developer on the project. I worked closely with the lead designer at [Objective](http://objective.dev) as well as the client to 
refine the vision and bring the site to life.

Having worked with Svelte on some personal projects I felt that the framework was both mature and robust enough to be used in production. 
Svelte comes with a lot of handy features out of the box such as data stores, animations and SSR which made some of the features unique to 
the project much easier. KBYG featured more animation then I had ever worked with before and there were instances where GSAP was 
an absolute necessity but in most cases I found Svelte’s built in animation library did the trick.

I partnered with [Lance](https://www.lancesnider.com/) for some of the animated transitions on the home page, almost everything else was my own hand.

One of the most challenging aspects was meeing a design spec which required a horizontal accordian; fairly common vertically it's not something you see often on this axis. I found several libraries that accomplished something _like_ this, but nothing that did exactly this and was capeable of rendering such rich dynamic content. This necessitated a ground up solution to fit the spec.

![KBYG's unique horizontal accordian](/images/horizontal-accordion.gif)

The designer; Alyssa, put so much thought into every single element. In an animated film, everything on the screen is there intentionally, somebody took the time to draw it carefully considering how it should look over the course of some 100,000+ frames. This project felt like making an animated film; we got to control every pixel on the screen. From the typography to these jaunty rectangular unordered list line items:

![Detail from KYBG's landing page](/images/kbyg-detail.png)

As mentioned above, Svelte's built in animations power a lot of the effects like the falling snow but there were a few elements where GSAP proved invaluable