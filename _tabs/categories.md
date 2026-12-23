---
permalink: /categories/
description: HRZN 블로그의 기술 글을 카테고리별로 찾아보세요.
layout: portfolio
seo:
  type: CollectionPage
title: Categories
---
<h1>Categories<span>.</span></h1>
{% assign categories = site.categories | sort %}
{% for category in categories %}
  <p><a href="{{ '/categories/' | relative_url }}{{ category[0] | slugify }}/">{{ category[0] | escape }}</a></p>
{% endfor %}
