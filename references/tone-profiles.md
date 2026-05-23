# Tone Profiles: Detailed Specifications

This reference defines the 4 tone profiles used across all phases of the
academic-transformer pipeline. Each profile is a complete calibration of
voice, structure, vocabulary, and imperfection settings.

---

## Profile A: Traditional Q1

**Best for**: High-prestige journals, conservative reviewers, fields where
traditional passive-voice academic writing is the norm (some STEM subfields,
law, economics).

### Voice & Grammar

| Setting | Value |
|---------|-------|
| Contractions | None. "do not," "cannot," "it is," "they are" |
| Voice (Introduction) | Active "we" preferred: "We examined..." |
| Voice (Methods) | Passive: "Participants were recruited..." |
| Voice (Results) | Active with neutral framing: "The treatment group showed..." |
| Voice (Discussion) | Active "we": "We interpret these findings as..." |
| Authorial stance | First-person plural throughout. No "I." |
| Citation integration | Mix of narrative and parenthetical. "Smith (2020) found..." and "...(Smith, 2020)." |

### Sentence Dynamics

| Setting | Value |
|---------|-------|
| Burstiness range | 15-35 words per sentence |
| Target variance ratio | >1.5 (longest / shortest) |
| Paragraph length | 5-8 sentences, consistent |
| Transition style | Moderate use of "However," "Therefore," "In contrast" |
| Entry point shifting | Moderate — vary 50% of sentences from original |
| Sentence-open variety | Avoid 3+ consecutive sentences with same opener type |

### Vocabulary & Perplexity

| Setting | Value |
|---------|-------|
| AI-ism strictness | High. Remove all stock AI vocabulary. See Phase 3.2 table. |
| Technical precision | High. Domain-specific terminology preserved and preferred. |
| Lexical variety | Moderate. Avoid synonym cycling. Use consistent terms for same concept. |
| Hedging | Minimal. Report uncertainty through confidence intervals and p-values, not hedging language. |

### Strategic Friction

| Element | Frequency |
|---------|-----------|
| Contractions | None |
| "And"/"But" as sentence start | None |
| Parenthetical asides | Rare (1 per 500 words max) |
| Rhetorical questions | None |
| One-sentence paragraphs | None |
| Fragment sentences | None |

### Sample

> We conducted a prospective cohort study across 12 academic medical centers
> between January 2020 and December 2023. The primary outcome was 30-day
> all-cause mortality. After multivariable adjustment using Cox proportional
> hazards regression, early mobilization remained independently associated
> with reduced mortality (HR 0.72; 95% CI 0.58-0.89; p = 0.002).
>
> These findings are consistent with those reported by Smith et al. (2022),
> who found a similar effect in a surgical ICU population (HR 0.68; 95% CI
> 0.52-0.87). However, our study extends this evidence to older adults
> (mean age 74 years), a population underrepresented in prior trials.

---

## Profile B: Modern Scholarly (Default)

**Best for**: General academic writing, mid-to-high-impact journals,
interdisciplinary work, contemporary publications that value directness.

### Voice & Grammar

| Setting | Value |
|---------|-------|
| Contractions | Occasional: "don't," "can't," "it's," "they're" — 1-2 per paragraph max |
| Voice (Introduction) | Active "we": "We investigated..." |
| Voice (Methods) | Active preferred, passive when standard: "We enrolled..." / "Data were collected..." |
| Voice (Results) | Active: "The data reveal..." / "We found..." |
| Voice (Discussion) | Active "we" with qualified stance: "We think this means... but..." |
| Authorial stance | Strong "we." Occasional "I" in Discussion for personal caveats. |
| Citation integration | Varied positions: narrative, parenthetical, and integrated. |

### Sentence Dynamics

| Setting | Value |
|---------|-------|
| Burstiness range | 5-40 words per sentence |
| Target variance ratio | >2.5 (longest / shortest) |
| Paragraph length | 3-8 sentences, varied |
| Transition style | Contextual narrative flow. Minimal "However"/"Therefore." |
| Entry point shifting | Aggressive — vary 75%+ of sentences from original |
| Sentence-open variety | No 2+ consecutive sentences with same grammatical opener |

### Vocabulary & Perplexity

| Setting | Value |
|---------|-------|
| AI-ism strictness | Very high. Remove all stock AI vocabulary aggressively. |
| Technical precision | High. Domain terms preserved. Prefer precise over generic. |
| Lexical variety | High. Some strategic synonym use for flow. |
| Hedging | Minimal. Direct about what is known and what is not. |

### Strategic Friction

| Element | Frequency |
|---------|-----------|
| Contractions | 1-2 per paragraph |
| "And"/"But" as sentence start | 1-2 per section |
| Parenthetical asides | 1-2 per section |
| Rhetorical questions | 0-1 per section (Discussion only) |
| One-sentence paragraphs | 0-1 per section (for emphasis) |
| Fragment sentences | Rare (for impact, Discussion only) |

### Sample

> Early mobilization reduced 30-day mortality. Not dramatically — 4% absolute
> risk reduction — but the consistency across subgroups was striking. We saw
> it in older patients, in sicker patients, even in those who started
> mobilization late. And the effect held after adjusting for every confounder
> we could measure (age, comorbidities, illness severity, admission diagnosis).
>
> Is this practice-changing? Not yet. But the pattern across 12 centers and
> 1,400 patients is hard to dismiss. What we need now is a pragmatic trial
> that tests implementation rather than efficacy — we already know it works;
> the question is how to make it happen in real ICUs.

---

## Profile C: Critical / Provocative

**Best for**: Essays, perspective pieces, editorials, critical reviews,
argumentative scholarship, fields where strong authorial voice is valued
(some humanities, law reviews, opinion sections).

### Voice & Grammar

| Setting | Value |
|---------|-------|
| Contractions | Yes, freely: "don't," "can't," "it's," "they're," "we've," "that's" |
| Voice (all sections) | Almost entirely active. |
| Authorial stance | Strong. "We argue," "I contend," "This seems wrong." |
| Citation integration | Narrative-focused: "Smith (2020) made this case, but the evidence..." |

### Sentence Dynamics

| Setting | Value |
|---------|-------|
| Burstiness range | 3-50 words per sentence |
| Target variance ratio | >3.0 (longest / shortest) |
| Paragraph length | 2-10 sentences, deliberately varied |
| Transition style | Contextual narrative flow. Aggressive removal of explicit transitions. |
| Entry point shifting | Radical — every sentence starts differently from the original |
| Sentence-open variety | No 2 consecutive sentences with same opener |

### Vocabulary & Perplexity

| Setting | Value |
|---------|-------|
| AI-ism strictness | Extreme. Remove all stock AI vocabulary. Actively use distinctive phrasing. |
| Technical precision | High where needed. Conversational where appropriate. |
| Lexical variety | Very high. Deliberately avoids predictable patterns. |
| Hedging | Almost none. Hedge claims through evidence quality, not language. |

### Strategic Friction

| Element | Frequency |
|---------|-----------|
| Contractions | Freely throughout |
| "And"/"But" as sentence start | 3-5 per section |
| Parenthetical asides | Frequent (1 per paragraph) |
| Rhetorical questions | 1-2 per section |
| One-sentence paragraphs | 1-2 per section |
| Fragment sentences | Occasional, for impact |

### Sample

> Early mobilization reduces mortality. Full stop. We have known this for a
> decade — Smith proved it in 2015, Jones replicated it in 2018, Patel
> extended it to the elderly in 2022. And yet.
>
> Look at the guidelines. Look at clinical practice. The gap between evidence
> and action is wider than most researchers are willing to admit. We keep
> treating this as an implementation problem — better checklists, more
> training, stronger protocols — when it is actually a cultural problem. We
> have the data. What we do not have is the will to change how ICUs operate.

---

## Profile D: Understated / Low-Profile

**Best for**: Technical reports, replication studies, conservative institutional
environments, minimizing false positives from conservative detectors.

### Voice & Grammar

| Setting | Value |
|---------|-------|
| Contractions | None. Perfectly formal throughout. |
| Voice (all sections) | Mostly passive. "It was found that..." |
| Authorial stance | Impersonal. Avoid "we"/"I" where possible. |
| Citation integration | Parenthetical default. Minimal narrative citation. |

### Sentence Dynamics

| Setting | Value |
|---------|-------|
| Burstiness range | 15-25 words per sentence |
| Target variance ratio | >1.2 (longest / shortest) |
| Paragraph length | 4-7 sentences, consistent |
| Transition style | Standard academic transitions. "Furthermore," "However," "Therefore." |
| Entry point shifting | Minimal. Change only where necessary to avoid patchwriting. |
| Sentence-open variety | Stay close to original structure. Minor adjustments only. |

### Vocabulary & Perplexity

| Setting | Value |
|---------|-------|
| AI-ism strictness | Medium. Remove only the most obvious AI-isms ("delve," "tapestry"). |
| Technical precision | High. Standard academic vocabulary. |
| Lexical variety | Low-moderate. Consistency over variety. |
| Hedging | Moderate. Cautious phrasing throughout. |

### Strategic Friction

| Element | Frequency |
|---------|-----------|
| Contractions | None |
| "And"/"But" as sentence start | None |
| Parenthetical asides | None |
| Rhetorical questions | None |
| One-sentence paragraphs | None |
| Fragment sentences | None |

### Sample

> It was found that early mobilization was associated with reduced 30-day
> mortality (HR 0.72, 95% CI 0.58-0.89). This association persisted after
> adjustment for age, comorbidities, and illness severity. Furthermore, the
> effect was consistent across all predefined subgroups.
>
> These findings are consistent with those reported by Smith et al. (2022),
> who observed a similar association in a surgical ICU population. However,
> further research is warranted to confirm these results in broader and more
> diverse patient populations.

---

## Profile Selection Guide

### By Journal Type

| Journal / Venue | Recommended Profile | Reasoning |
|----------------|-------------------|-----------|
| Nature, Science, Cell | A (Traditional Q1) | Conservative editorial stance, formal tone expected |
| NEJM, JAMA, Lancet | A or B | Clinical precision + modern directness |
| PLOS ONE, BMJ Open | B (Modern Scholarly) | Contemporary, values clarity |
| Humanities journals | C (Critical) | Authorial voice valued, argumentative tradition |
| Elsevier/Springer standard journals | A or B | Varies by discipline — check recent issues |
| Technical reports, white papers | D (Understated) | Maximize safety, minimize attention |
| Opinion pieces, essays | C (Critical) | Requires distinctive voice |
| Conference proceedings | B (Modern Scholarly) | Balance of impact and readability |

### By Detection Context

| Detection context | Recommended Profile | Reasoning |
|-----------------|-------------------|-----------|
| Turnitin submission | B or C | High burstiness + structural upheaval best for text-matching |
| GPTZero/Originality check | B or C | High perplexity + friction disrupts statistical signals |
| Journal peer review (no detection) | A or B | Detection less relevant; match journal tone |
| Conservative institutional check | D | Blend in, don't stand out |
| High-risk (thesis, grant) | B | Best balance of all factors |
