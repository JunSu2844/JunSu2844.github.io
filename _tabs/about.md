---
permalink: /about/
description: HRZN의 관심 분야와 기술 스택, 교육 이력 및 연락처를 소개합니다. 주요 분야는 모의해킹, 레드팀 운영, 취약점 연구입니다.
seo:
  type: AboutPage
layout: portfolio
title: About
---

<div class="bio">
  <h1>안녕하세요, <strong>HRZN</strong>입니다.</h1>
  <p>웹·모바일 애플리케이션을 대상으로 모의해킹과 취약점 분석을 수행합니다.<br> 주요 관심 분야는 <span>Penetration Testing</span>, <span>Red Teaming</span>, <span>Vulnerability Research</span>입니다.<br> 이 블로그에는 취약점 분석 사례와 보안 연구 결과를 기록합니다.</p>
</div>
<figure class="landscape" aria-hidden="true">{% include hrzn-horizon.svg %}</figure>

{% comment %}연구, 프로젝트, 경력, 자격증은 _data/profile.yml의 주석 예시를 참고하세요.{% endcomment %}
{% include profile-work.html %}

## Training

<ol class="training">
  <li>
    <h3>Security Academy <span>5기</span></h3>
    <div><time datetime="2025-02">2025.02</time> – <time datetime="2025-06">2025.06</time></div>
    <small>취약점 진단분석 트랙 수료</small>
  </li>
  <li>
    <h3>Best of the Best (BoB) <span>10기</span></h3>
    <div><time datetime="2021">2021</time></div>
    <small>디지털 포렌식 트랙 수료</small>
  </li>
</ol>

{% if site.data.profile.certifications.size > 0 %}
## Certifications

{% for cert in site.data.profile.certifications %}
<div class="item">
  <svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="12" cy="9" r="7"/><path d="M8 15l-1 7 5-3 5 3-1-7M9 9l2 2 4-4"/></svg>
  <div><strong>{{ cert.name | escape }}</strong><p>{{ cert.issuer | escape }}</p></div>
  <time>{{ cert.month | escape }}</time>
</div>
{% endfor %}
{% endif %}

## Skills & Interests

<table class="skills" aria-label="Skills & Interests">
  <thead><tr><th scope="col">Category</th><th scope="col">Tech Stack</th></tr></thead>
  <tbody>
    <tr>
      <th scope="row">Domains</th>
      <td><ul>
        <li class="web">{% include profile-icon.html name="web" %}Web Hacking</li>
        <li class="mobile">{% include profile-icon.html name="mobile" %}Mobile Security</li>
        <li class="system">{% include profile-icon.html name="system" %}System Hacking</li>
        <li class="red">{% include profile-icon.html name="red" %}Red Teaming</li>
        <li class="research">{% include profile-icon.html name="research" %}Vulnerability Research</li>
      </ul></td>
    </tr>
    <tr>
      <th scope="row">Tools</th>
      <td><ul>
        <li class="python">{% include profile-icon.html name="python" %}Python</li>
        <li class="c">{% include profile-icon.html name="c" %}C</li>
        <li class="burp">{% include profile-icon.html name="burp" %}Burp Suite</li>
        <li class="frida">Frida</li>
        <li class="git">{% include profile-icon.html name="git" %}Git</li>
      </ul></td>
    </tr>
  </tbody>
</table>

## Contact

<div class="contact">
  <a href="mailto:{{ site.social.email }}">{% include profile-icon.html name="mail" %}Email</a>
  <a href="https://github.com/{{ site.github.username }}">{% include profile-icon.html name="github" %}GitHub</a>
  <a href="https://www.linkedin.com/in/junsu-bok-600219134/">{% include profile-icon.html name="linkedin" %}LinkedIn</a>
</div>
