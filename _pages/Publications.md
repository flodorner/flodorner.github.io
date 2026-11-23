---
layout: archive
title: "Publications"
permalink: /Publications/
author_profile: false
---
{% include base_path %}

{%- comment -%}
Order by submission date, then bucket into venue-year groups. `group_by`
preserves the input order inside each bucket, so entries stay newest-first
within a year while the year headings run in descending order.
Every line of markup below must start at column 0: a four-space indent would
make Kramdown treat it as a code block.
{%- endcomment -%}

{%- assign pubs = site.Publications | sort: 'date' | reverse -%}
{%- assign groups = pubs | group_by: 'year' | sort: 'name' | reverse -%}

{%- for group in groups -%}
<h2 class="pub-year">{{ group.name }}</h2>
<ul class="pub-list">
{%- for post in group.items -%}
{% include pub-entry.html post=post %}
{%- endfor -%}
</ul>
{%- endfor -%}
