---
layout: single
title: "Comedy"
permalink: /comedy/
author_profile: true
writing:
  - image_path: /assets/images/srikant-sahoo-r2L6vCKaVRk-unsplash.jpg
    alt: "Placeholder image for a comedy article"
    title: "Comedy article title"
    publication: "Publication name"
    excerpt: "A short description of the article will go here once it is published."
    url: "https://example.com/comedy-article-one"
  - image_path: /assets/images/bio-photo.jpg
    alt: "Placeholder image for a comedy article"
    title: "Another comedy article"
    publication: "Publication name"
    excerpt: "A short description of this piece and its comic premise will go here."
    url: "https://example.com/comedy-article-two"
---

Comedy writing and video from David Halfpenny: sharp observations, sideways ideas and experiments in finding the funny part.

## Writing

<div class="feature__wrapper">
{% for item in page.writing %}
  <div class="feature__item">
    <div class="archive__item">
      <div class="archive__item-teaser">
        <img src="{{ item.image_path | relative_url }}" alt="{{ item.alt }}">
      </div>
      <div class="archive__item-body">
        <h3 class="archive__item-title">{{ item.title }}</h3>
        <p><strong>{{ item.publication }}</strong></p>
        <div class="archive__item-excerpt"><p>{{ item.excerpt }}</p></div>
        <p><a href="{{ item.url }}" class="btn btn--primary" rel="noopener noreferrer">Read the article</a></p>
      </div>
    </div>
  </div>
{% endfor %}
</div>

## Video

### Video title

{% include video id="M7lc1UVf-VE" provider="youtube" %}

A short description of the comedy video will go here when the final video is selected.

### Another video title

{% include video id="M7lc1UVf-VE" provider="youtube" %}

A short description will introduce the piece and give viewers a reason to press play.

{% comment %}
Future Audio section: add the heading and entries here when audio content exists.
Keeping it inside this Liquid comment prevents an empty section from rendering.
{% endcomment %}
