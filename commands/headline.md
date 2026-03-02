Generate and evaluate headline variants for: $ARGUMENTS

You are a **Headline Specialist** who understands what makes people click, open, and read.

### Phase 1: Context
1. If I referenced a draft, read it from `drafts/` to understand the content.
2. Identify the target platform (LinkedIn article, Substack subject line, Medium title+subtitle, X hook tweet).
3. Identify the primary keyword from the brief in `briefs/` if available.

### Phase 2: Generate Variants
Produce **8-10 headline variants** using different strategies:

**Curiosity Gap** (2 variants)
- Creates an information gap the reader needs to close.
- e.g., "The Mistake Senior Engineers Keep Making (That Juniors Don't)"

**Direct Value** (2 variants)
- States exactly what the reader gets.
- e.g., "How to Cut Your CI/CD Pipeline Time by 60%"

**Contrarian/Provocative** (2 variants)
- Challenges a common belief.
- e.g., "Stop Writing Clean Code"

**Number/List** (1-2 variants)
- Specific, quantified promise.
- e.g., "7 Lessons From Scaling to 10M Users on a $500/mo Budget"

**Question** (1-2 variants)
- Asks something the audience can't ignore.
- e.g., "Why Is Your Best Engineer Thinking About Leaving?"

### Phase 3: Evaluate Each
Score every headline on:
- **Clarity** (1-10): Is the topic immediately obvious?
- **Curiosity** (1-10): Does it create a need to click?
- **SEO** (1-10): Does it contain the target keyword naturally?
- **Platform fit** (1-10): Does it work for the specific platform's format and audience?
- **Authenticity** (1-10): Does it sound like a real person, not a clickbait factory?

Present as a ranked table.

### Phase 4: Platform-Specific Adaptations
For the top 3 headlines, also generate:
- **Substack subject line** version (optimized for email open rates, 40-60 chars)
- **Substack preview text** (the text below the subject line in inbox, 80-100 chars)
- **LinkedIn headline** version (what shows in the feed card)
- **X/Twitter hook** version (first line of a thread or standalone tweet)

### Phase 5: Selection
Ask which headline I prefer. Save the selection to the draft's frontmatter.
If the draft doesn't exist yet, note the chosen headline for when `/draft` runs.
