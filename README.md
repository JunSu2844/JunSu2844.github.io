# HRZN Blog 작성 가이드

## 1. 새 글 만들기

저장소 루트의 `_posts/`에 UTF-8 마크다운 파일을 만든다. 파일명은 `YYYY-MM-DD-영문-주제.md` 형식으로 정한다. 예시는 `_posts/2026-12-23-http-headers.md`다. 날짜는 실제 발행일로 바꾼다. 파일명 뒷부분이 주소에 쓰이므로 발행 후에는 유지한다.

Git Bash에서 다음 명령으로 저장소로 이동한다.

```bash
cd ~/Documents/GitHub/junsu2844.github.io
git status -sb
git pull --ff-only origin master
```

작업 중인 변경 사항이 있다면 먼저 확인한다. pull이 실패하면 원인을 확인한 뒤 진행한다.

## 2. 복사해서 쓸 글 양식

첫 줄부터 아래 내용을 붙여 넣는다. 발행 시각은 한국 시간 기준이며 미래 시각이면 해당 시각이 지난 뒤 다시 빌드해야 한다.

````markdown
---
layout: post
title: "[Web] HTTP 보안 헤더 정리"
date: 2026-12-23 09:00:00 +0900
description: "브라우저가 HTTP 보안 헤더를 처리하는 방식을 정리한다."
categories: [Security]
tags: [Web, HTTP, Security Headers]
---

HTTP 응답 헤더를 예로 들어 각 설정의 의미를 살펴본다.

## 1. 응답 헤더

~~~http
X-Content-Type-Options: nosniff
~~~

### 작동 원리

브라우저가 응답의 콘텐츠 유형을 처리하는 방식을 설명한다.

## 2. 확인 방법

~~~bash
curl -I https://junsu2844.github.io/
~~~
````

- 제목은 자동으로 표시된다. 본문은 `##`부터 시작하면 목차에 반영된다.
- `description`은 Blog 목록의 요약이다. `categories`는 선택 사항이다.
- 태그는 분야, 주제, 세부 주제 순으로 정한다. 기존 표기인 `Web`, `XSS`, `Blind XSS`를 유지한다. 태그 앞에 #을 붙이지 않는다. Tag 목록과 태그별 페이지는 빌드할 때 자동 생성된다.
- 코드 위에 물결표 세 개와 언어 이름을 쓰고 아래에는 물결표 세 개만 쓴다. `javascript`, `python`, `bash`, `html`, `http`, `json`, `text` 등을 사용할 수 있다. 줄 번호와 복사 버튼은 자동으로 붙는다.
- 이미지는 예를 들어 `assets/img/posts/http-headers/example.png`에 넣고 `![응답 헤더 예시](/assets/img/posts/http-headers/example.png)`로 표시한다. 토큰, 쿠키, 개인 정보가 포함되지 않았는지 확인한다.

## 3. 로컬 확인 및 GitHub 업로드

Ruby와 Bundler가 설치된 환경에서 처음에는 `bundle install`을 실행한다. 아래 검사는 저장소 루트에서 진행한다.

```bash
JEKYLL_ENV=production bundle exec jekyll build && bundle exec ruby tools/check-site.rb
```

화면도 확인하려면 `bundle exec jekyll serve --port 4000` 실행 후 http://127.0.0.1:4000/blog/ 를 연다. 종료는 Ctrl+C로 한다.

아래 파일명은 실제 작성한 경로로 교체한다. 이미지가 있다면 해당 이미지도 git add로 추가한다.

```bash
git status -sb
git add -- "_posts/2026-12-23-http-headers.md"
git diff --cached --stat
git diff --cached --check
```

변경 목록을 확인하고 검사 오류가 없으면 커밋한다.

```bash
git commit -m "Post: HTTP 보안 헤더 정리"
git push origin master
```

[Actions](https://github.com/JunSu2844/JunSu2844.github.io/actions)에서 해당 커밋의 Build and Deploy가 성공한 뒤 [Blog](https://junsu2844.github.io/blog/)와 [Tag](https://junsu2844.github.io/tags/)를 확인한다. 인증 창이 뜨면 GitHub 브라우저 로그인을 진행한다.

## 4. 기존 방문자의 캐시 전환

루트의 `sw.min.js`는 이전 Chirpy 서비스 워커를 해제하는 파일이다. 오랜만에 돌아오는 방문자도 업데이트를 받을 수 있도록 같은 주소에 유지한다. 새 디자인에서는 서비스 워커를 등록하지 않는다.

기존 방문자가 온라인으로 접속하면 브라우저가 업데이트를 확인한 뒤 이전 Chirpy 캐시를 정리하고 해당 블로그 탭을 다시 불러온다. 브라우저의 업데이트 확인 시점에 따라 첫 화면에는 이전 디자인이 잠시 보일 수 있다.
