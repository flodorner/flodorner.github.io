---
layout: home
permalink: /
title: "About"
author_profile: false
redirect_from: 
  - /about/
  - /about.html
---

{% include base_path %}

<div class="profile-hero">

  <div class="profile-hero__card">
    <img src="{{ base_path }}/images/2022_04_17_6936_crop.JPG" alt="Florian E. Dorner">
    <div class="profile-hero__address">
      Max Planck Institute<br>for Intelligent Systems<br>
      ETH Zürich<br>
      Tübingen / Zürich<br>
      <a href="mailto:{{ site.author.email }}">{{ site.author.email }}</a>
    </div>
  </div>

  <h1 class="profile-hero__name">Florian E. Dorner</h1>
  <p class="profile-hero__tagline">{{ site.author.bio }}</p>

  <div class="profile-hero__bio">
    <p>I am Florian Dorner, a doctoral fellow with the Max Planck ETH Center for Learning Systems advised by Moritz Hardt and Fanny Yang. I hold an MSc. in Mathematics from FU Berlin and an MSc. in Science, Technology and Policy from ETH Zurich.</p>

    <p>I am interested in understanding the societal impacts of Artificial Intelligence. These days, most of my work focuses on the role of data quality in various parts of the Machine Learning pipeline, with a particular focus on benchmarking and evaluation.</p>
  </div>

  {% include profile-links.html %}

  <aside class="job-market">
    <span class="job-market-dot" aria-hidden="true"></span>
    <p><strong>On the job market for 2027</strong><span class="job-market-sep"> &middot; </span><span class="job-market-roles">Postdocs or research-first roles in industry</span></p>
    {%- if site.cv_url %}<a class="job-market-cv" href="{{ site.cv_url }}" target="_blank" rel="noopener">View CV &rarr;</a>{% endif -%}
  </aside>
</div>

{% include news.html %}

<h2 class="section-heading"><a href="{{ base_path }}/Publications/">selected publications</a></h2>

{%- assign pubs = site.Publications | where: 'selected', true | sort: 'date' | reverse -%}

<ul class="pub-list">
{%- for post in pubs -%}
  {% include pub-entry.html post=post %}
{%- endfor -%}
</ul>

<a class="more-link" href="{{ base_path }}/Publications/">All publications &rarr;</a>
