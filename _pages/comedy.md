---
layout: single
title: "Comedy"
permalink: /comedy/
author_profile: true
writing:
  - title: "Meek-Maxxing"
    publication: "The Haven"
    excerpt: "A self-improvement influencer discovers the ultimate return on investment in the Beatitudes."
    url: "https://medium.com/the-haven/meek-maxxing-5aa882f047da"
    image_path: "https://miro.medium.com/v2/da%3Atrue/resize%3Afill%3A320%3A214/0%2Ab_xDqrQEpBCxbLPS"
    alt: "A camera filming a presenter"
    image_credit: "Detail .co on Unsplash"
  - title: "Close Encounters of the Pantless Kind"
    publication: "Hot List Energy"
    excerpt: "Hollywood’s naked aliens raise some surprisingly awkward questions about extraterrestrial biology."
    url: "https://medium.com/hot-list-energy/close-encounters-of-the-pantless-kind-56eda1ec16e6"
    image_path: "https://miro.medium.com/v2/da%3Atrue/resize%3Afill%3A320%3A214/0%2Ape0y7TqijdB1RC6f"
    alt: "Close-up of a green alien face"
    image_credit: "Leo_Visions on Unsplash"
  - title: "No, My Wife Does Not Snore"
    publication: "MuddyUm"
    excerpt: "A husband offers a succession of increasingly improbable explanations for a very noisy night."
    url: "https://medium.com/muddyum/no-my-wife-does-not-snore-e20c809987c2"
    image_path: "https://miro.medium.com/v2/da%3Atrue/resize%3Afill%3A320%3A214/0%2Ag1Svch1yKmt0hFLK"
    alt: "A woman asleep in bed"
    image_credit: "Slaapwijsheid.nl on Unsplash"
  - title: "Starving Artist Chic Is Back"
    publication: "MuddyUm"
    excerpt: "A satirical survival guide for creatives trying to make a living in the age of AI."
    url: "https://medium.com/muddyum/starving-artist-chic-is-back-b20d860aaabb"
    image_path: "https://miro.medium.com/v2/da%3Atrue/resize%3Afill%3A320%3A214/0%2A8ImiXIGGjn2W6CLM"
    alt: "An artist working on a painting"
    image_credit: "Frankie Cordoba on Unsplash"
  - title: "Dispatches From The End Times: My Family’s Descent Into Madness During A Temporary Network Failure"
    publication: "SlackJaw"
    excerpt: "One family faces the apparent end of civilisation when the internet goes down."
    url: "https://medium.com/slackjaw/dispatches-from-the-end-times-my-familys-descent-into-madness-during-a-temporary-network-failure-7017094b3402"
    image_path: "https://miro.medium.com/v2/da%3Atrue/resize%3Afill%3A320%3A214/0%2APz7LHmRieShYFhZo"
    alt: "A television showing static"
    image_credit: "TopSphere Media on Unsplash"
  - title: "Daves Are Going Extinct"
    publication: "Robot Butt"
    excerpt: "A warning about the dwindling population of Daves, and what that means for the future of the barbecue."
    url: "https://www.robotbutt.com/2025/05/27/daves-are-going-extinct/"
    image_path: "/assets/images/bio-photo.jpg"
    alt: "David Halfpenny"
---

Comedy writing and video from David Halfpenny: sharp observations, sideways ideas and experiments in finding the funny part.

## Writing

<div class="feature__wrapper">
{% for item in page.writing %}
  <div class="feature__item">
    <div class="archive__item">
      <div class="archive__item-teaser">
        {% if item.image_path contains "://" %}
          <img src="{{ item.image_path | escape }}" alt="{{ item.alt | escape }}" loading="lazy" style="width: 100%; aspect-ratio: 320 / 214; object-fit: cover;">
        {% else %}
          <img src="{{ item.image_path | relative_url }}" alt="{{ item.alt | escape }}" loading="lazy" style="width: 100%; aspect-ratio: 320 / 214; object-fit: cover;">
        {% endif %}
      </div>
      <div class="archive__item-body">
        <h3 class="archive__item-title">{{ item.title }}</h3>
        <p><strong>{{ item.publication }}</strong></p>
        <div class="archive__item-excerpt"><p>{{ item.excerpt }}</p></div>
        <p><a href="{{ item.url }}" class="btn btn--primary" rel="noopener noreferrer">Read the article</a></p>
        {% if item.image_credit %}<p><small>Photo: {{ item.image_credit }}</small></p>{% endif %}
      </div>
    </div>
  </div>
{% endfor %}
</div>

## Video

### My Wife Does Not Snore: A Marital Fairy Tale

{% include video id="sr0JlBGOZTw" provider="youtube" %}

An illustrated fairy tale about a happily married man, a very loud bedroom and a wife who is clearly not snoring.

[Watch on YouTube](https://youtu.be/sr0JlBGOZTw)

### The Dream

{% include video id="dWg3RkcbL-4" provider="youtube" %}

A cyclist’s fantasy, brought to life in a short illustrated comedy film.

[Watch on YouTube](https://youtu.be/dWg3RkcbL-4)

### You're Running For The Cure, I'm Running For The Cake.

{% include video id="ItBS5U2L7GQ" provider="youtube" %}

A runner finds motivation in the one thing that really matters: cake.

[Watch on YouTube](https://youtu.be/ItBS5U2L7GQ)

### Corn - 3 Minute Short Film | Shot on iPhone

{% include video id="qRtC4zrNnCo" provider="youtube" %}

My first solo short comedy film, shot on an iPhone 14 Max apart from credited stock footage.

[Watch on YouTube](https://youtu.be/qRtC4zrNnCo)

{% comment %}
Future Audio section: add the heading and entries here when audio content exists.
Keeping it inside this Liquid comment prevents an empty section from rendering.
{% endcomment %}
