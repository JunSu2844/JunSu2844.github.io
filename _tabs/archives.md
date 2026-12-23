---
permalink: /archives/
description: HRZN 블로그에 게시한 기술 글을 연도별로 모았습니다.
layout: portfolio
seo:
  type: CollectionPage
title: Archives
---
<h1>Archives<span>.</span></h1>
{% assign years = site.posts | where_exp: 'item', 'item.hidden != true' | group_by_exp: 'item', "item.date | date: '%Y'" %}
{% for year in years %}
  <h2>{{ year.name }}</h2>
  {% include entries.html entries=year.items %}
{% endfor %}
