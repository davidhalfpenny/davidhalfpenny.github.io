---
layout: single
title: "Other Work"
permalink: /other-work/
author_profile: true
writing:
  - image_path: /assets/images/srikant-sahoo-r2L6vCKaVRk-unsplash.jpg
    alt: "Placeholder image for a non-comedy article"
    title: "Non-comedy article title"
    publication: "Publication name"
    excerpt: "A short description of the article, essay or project will go here."
    url: "https://example.com/other-work-one"
  - image_path: /assets/images/Headshot.PNG
    alt: "Placeholder image for a non-comedy article"
    title: "Another piece of writing"
    publication: "Publication name"
    excerpt: "A concise summary will introduce this piece once the final work is selected."
    url: "https://example.com/other-work-two"
---

Writing and creative projects beyond comedy, collected here for work that follows a different line of thought.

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
        <p><a href="{{ item.url }}" class="btn btn--primary" rel="noopener noreferrer">Read the piece</a></p>
      </div>
    </div>
  </div>
{% endfor %}
</div>

{% comment %}
Future Video and Audio sections can be added below when content exists.
Keeping them out of the rendered page avoids empty sections.
{% endcomment %}
