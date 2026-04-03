# Reference Landscape 2026-04-03

## Product Analogs

### Ground News

Official site: <https://ground.news/mission>

Why it matters:

- direct comparison of how the same story is covered
- bias and blindspot framing
- strong multi-source clustering model

What to borrow:

- compare coverage, not just show a flat feed
- expose source spread and missing angles

### Particle

Official site: <https://particle.news/blog/introducing-particle-the-news-organized>

Why it matters:

- organizes coverage into story objects instead of isolated articles
- offers summary modes, follow-up questions, timelines, quotes, and source links

What to borrow:

- story-centric information architecture
- grounded Q&A around a story
- timelines and related entities

### AllSides

Official site: <https://www.allsides.com/unbiased-balanced-news>

Why it matters:

- explicit left/center/right comparison
- headline roundups across outlets

What to borrow:

- comparison cards for the same event
- source diversity visible in the UI

### News Minimalist

Official site: <https://www.newsminimalist.com/>

Why it matters:

- ranks news by significance
- uses AI to score a very large article stream
- supports filtering by significance, coverage, latest, topic, and custom feed rules

What to borrow:

- significance-first ranking
- personal feed thresholds
- strong noise reduction

### NewsCord

Official site: <https://www.newscord.org/>

Why it matters:

- explicitly compares sources and exposes bias framing
- shows multi-source counts per story

What to borrow:

- side-by-side source comparison
- bias-tracker style surfaces

### NewsDiffs

Official site: <https://newsdiffs.org/>

Why it matters:

- it is the closest match to the "news shown as diff" idea
- tracks how a story changes over time inside the same publication

What to borrow:

- version history for important stories
- change log view for evolving reporting

Important distinction:

- `NewsDiffs` compares revisions of the same article over time
- `Ground News` / `AllSides` / `NewsCord` compare coverage across different outlets

### Folo

Official site: <https://folo.is/>

Why it matters:

- AI RSS reader with web product and open-source repo
- supports multiple source types beyond classic RSS

What to borrow:

- reader focus
- feed hygiene
- multi-source intake mindset

### NewsCatcher

Official site: <https://www.newscatcherapi.com/>

Why it matters:

- infrastructure reference, not direct UI competitor
- strong example of how large-scale ingestion, enrichment, clustering, and delivery can be productized

What to borrow:

- source and entity enrichment direction
- separation between ingestion engine and downstream products

## GitHub References

### FreshRSS

Repo: <https://github.com/FreshRSS/FreshRSS>

Use as reference for:

- mature feed aggregation
- self-hosted reader patterns

### RSSHub

Repo: <https://github.com/DIYgod/RSSHub>

Use as reference for:

- adapter ecosystem for turning many sites into feeds
- source connector design

### news-please

Repo: <https://github.com/fhamborg/news-please>

Use as reference for:

- news crawling and article extraction
- Python extraction stack

### newspaper

Repo: <https://github.com/codelucas/newspaper>

Use as reference for:

- lightweight article extraction utilities

### UglyFeed

Repo: <https://github.com/fabriziosalmi/UglyFeed>

Use as reference for:

- AI aggregation and summarization
- feed transformation experiments

### Folo

Repo: <https://github.com/RSSNext/Folo>

Use as reference for:

- open product architecture for AI-assisted reading
- UI and feed interactions

### auto-news

Repo: <https://github.com/finaldie/auto-news>

Use as reference for:

- multi-source automated aggregation with LLM support
- YouTube-adjacent direction

## Practical Conclusion

There is no exact open-source or commercial match for this full combination:

- AI-focused topic curation
- verification-first pipeline
- reader flow plus knowledge flow
- feedback loop back into ranking
- future YouTube ingestion
- modular vertical engine

The closest practical combination today is:

- `Ground News` for comparison and blindspot ideas
- `Particle` for story-centric UX and grounded Q&A
- `News Minimalist` for significance scoring
- `NewsDiffs` for revision/diff thinking
- `Folo` and `RSSHub` for feed/product infrastructure
