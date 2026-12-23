---
layout: page
permalink: /research/
title: research
nav: true
nav_order: 2
---

<!-- _pages/research.md
     publications: _bibliography/papers.bib · standards: _data/standards.yml · patents: _data/patents.yml -->

<p class="research-toc"><a href="#publications">publications</a><span>·</span><a href="#standards">standards</a><span>·</span><a href="#patents">patents</a></p>

<h2 id="publications" class="research-section">selected publications</h2>

<p class="research-intro">For a complete list of publications, see <a href="https://scholar.google.com/citations?user=CjWtXBAAAAAJ">Google Scholar</a>.</p>

<div class="publications compact">

{% bibliography --query @*[listed!=false] %}

</div>

<h2 id="standards" class="research-section">standards contributions</h2>

{% include standards.liquid %}

<h2 id="patents" class="research-section">patents and published applications</h2>

{% include patents.liquid %}
