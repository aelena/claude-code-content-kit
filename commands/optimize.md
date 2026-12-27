---
description: Format a finished piece for its platform, or refresh the platform rules
argument-hint: "[file or title] | rules"
disable-model-invocation: true
---

Prepare for its platform: $ARGUMENTS

## Platform rules
Platforms change often. If `platforms.md` exists in the working folder, follow it instead of the defaults below.

If the argument is `rules`, look up the current rules for the platforms I use, official help pages first, and save them to `platforms.md` with a link and a date for each. Separate documented limits from advice and from guesses about the algorithm. Then stop.

Defaults, checked December 2026:

**LinkedIn article**
- Clear title, a cover image idea, descriptive subheadings, short paragraphs.
- Keep source links in the article. The evidence about links and reach concerns posts.
- Draft the post that will share it. In a [Buffer study of 3.1 million link posts](https://buffer.com/resources/data-linkedin-links/), a link in the text went with about 16% fewer impressions and a link preview card with about 28% fewer. Putting the link in the first comment looked better, but that evidence is weaker. A useful link can be worth the cost.

**Substack**
- Subject line and preview text that work as a pair.
- The first paragraph has to earn the scroll, since it is what an email reader sees.
- One request to the reader, not several.
- If I publish paid posts, suggest where the free part should end: after something complete.
- Readers can [scan posts for AI-written text](https://www.npr.org/2026/08/12/nx-s1-5919251/substacks-new-ai-detection-feature-has-divided-its-community).

**Medium**
- Subtitle, up to 5 tags, and a first paragraph that works without images.
- Medium [restricts AI-written stories](https://help.medium.com/hc/en-us/articles/22576852947223-Artificial-Intelligence-AI-content-policy). `/publish` covers this.

## Search
Google says there is [no special format for AI search](https://developers.google.com/search/docs/fundamentals/ai-optimization-guide): no ideal length, no need to break text into chunks and no need for keyword variants. What helps is a clear title, honest headings and something the reader can't find elsewhere. Don't repeat a keyword for the sake of it.

## Apply
Read the piece from `drafts/` or `content/`. Change formatting, not argument. If the wording needs work, say so and leave it to `/revise`. Keep the voice.

Add to the frontmatter:

```yaml
seo_title: [about 60 characters]
meta_description: [about 155 characters, saying what the reader gets]
tags: [only if the platform uses them]
image_alt: [description of the cover, if there is one]
reading_time: [X min]
status: optimized
```

Save to `content/<platform>/<slug>.md`, leave the draft untouched, and list what you changed. Suggest `/blurb` and `/publish`.
