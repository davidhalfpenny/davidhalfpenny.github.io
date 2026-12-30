---
layout: splash
title: "David Halfpenny"
permalink: /
header:
  overlay_color: "#111"
  overlay_filter: "0.45"
  overlay_image: /assets/images/srikant-sahoo-r2L6vCKaVRk-unsplash.jpg
  actions:
    - label: "Explore the work"
      url: "#creative-work"
excerpt: >-
  Comedy, writing and creative projects from David Halfpenny.
feature_row:
  - image_path: "https://miro.medium.com/v2/resize%3Afill%3A320%3A214/g%3Afp%3A0.5%3A0/1%2AzD9oc1BH8wqq0XkwEI0G7Q.png"
    alt: "Illustrated artwork from David’s comedy film The Dream"
    title: "Comedy"
    excerpt: "Writing, performances and video made with a taste for the unexpected."
    url: /comedy/
    btn_label: "Explore comedy"
    btn_class: "btn--primary"
  - image_path: "https://substackcdn.com/image/fetch/%24s_%21wju9%21%2Cw_88%2Ch_88%2Cc_fill%2Cf_auto%2Cq_auto%3Agood%2Cfl_progressive%3Asteep/https%3A%2F%2Fsubstack-post-media.s3.amazonaws.com%2Fpublic%2Fimages%2Ff63eedbb-654f-42ef-87dd-8dd2da4961d5_1024x1024.png"
    alt: "Subversive Management logo: a necktie surrounded by flames"
    title: "Subversive Management"
    excerpt: "A project exploring work, management and better ways to think about both."
    url: https://subversivemanagement.com
    btn_label: "Visit the site"
    btn_class: "btn--primary"
  - image_path: "https://miro.medium.com/v2/da%3Atrue/resize%3Afill%3A320%3A214/0%2A0LFQ4brLwsLmz2is"
    alt: "Cardboard boxes beside a window, from David’s personal essay in Pitfall"
    image_caption: "Photo by Alicia Christin Gerald on Unsplash"
    title: "Other Work"
    excerpt: "Non-comedy writing and creative projects that do not fit neatly in a box."
    url: /other-work/
    btn_label: "See other work"
    btn_class: "btn--primary"
---

<span id="creative-work"></span>

# Personal, creative and occasionally sideways

This is the home of David Halfpenny’s comedy, writing and independent creative work. Choose a thread below and follow it wherever it leads.

<style>
  .feature__wrapper .archive__item-teaser {
    aspect-ratio: 320 / 214;
    overflow: hidden;
    display: flex;
    align-items: center;
    justify-content: center;
    background: #1c2028;
  }
  .feature__wrapper .archive__item-teaser img {
    width: 100%;
    height: 100%;
    object-fit: cover;
  }
  .feature__wrapper .feature__item:nth-child(2) .archive__item-teaser img {
    width: clamp(88px, 38%, 120px);
    height: auto;
    max-height: 82%;
    object-fit: contain;
  }
</style>

{% include feature_row %}
