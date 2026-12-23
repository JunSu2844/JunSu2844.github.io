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
  <p>주요 관심 분야는 <span>Penetration Testing,</span> <span>Red Team Operations,</span> <span>Vulnerability Research입니다.</span><br>이 블로그에는 취약점 분석 사례와 보안 연구 결과를 기록합니다.</p>
</div>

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
        <li class="red">{% include profile-icon.html name="red" %}Red Team</li>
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

## Contact

<div class="contact">
  <a href="mailto:{{ site.social.email }}">{% include profile-icon.html name="mail" %}Email</a>
  <a href="https://github.com/{{ site.github.username }}">{% include profile-icon.html name="github" %}GitHub</a>
  <a href="https://www.linkedin.com/in/junsu-bok-600219134/">{% include profile-icon.html name="linkedin" %}LinkedIn</a>
</div>

{% comment %}

---

## 💼 Career

* **Company Name** (YYYY.MM ~ Present)
  * **Role:** Security Consultant / Penetration Tester
  * **Description:** 웹/모바일 애플리케이션 취약점 진단 및 인프라 보안 진단 수행

<br>

---

## 💻 Projects

* **Project Name** (YYYY.MM ~ YYYY.MM)
  * **Description:** 프로젝트에 대한 간단한 설명 (예: 악성코드 분석 자동화 도구 개발)
  * **Tech Stack:** Python, Flask, Docker
  * **Link:** [GitHub Repository](https://github.com/...)

<br>

{% endcomment %}

{% comment %}

---

## 🏆 Achievements & CVE

### CTF & Awards

| Date | Event / Description |
| :--- | :--- |
| **202X.XX** | 대회명(CTF Name) **본선 진출 / 수상 내역** |
| **202X.XX** | 버그바운티 플랫폼(Bug Bounty Platform) **Hall of Fame** |

<br>

### CVE

| CVE ID | Vulnerability Description |
| :--- | :--- |
| **CVE-202X-XXXX** | 취약점 대상 및 설명 (Description of the vulnerability) |
| **CVE-202X-XXXX** | 취약점 대상 및 설명 |

<br>

{% endcomment %}
