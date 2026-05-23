# Procedural Cognitive Distancing: Methodology Reference

## Definition

Procedural cognitive distancing is the process of internalizing a concept
from a source text and reconstructing it using entirely original
organizational logic. It is the opposite of "copy-and-paste drafting" (the
leading cause of accidental plagiarism) and the antidote to the statistical
predictability that triggers AI detectors.

## Why It Works

AI detectors and plagiarism checkers operate on different signals, but both
are defeated by the same mechanism: structural originality.

| Detector type | Signal | How distancing defeats it |
|--------------|--------|--------------------------|
| Plagiarism checkers | String matching (3+ identical words) | Reconstruction produces different phrasing and structure |
| AI detectors (GPTZero, etc.) | Low perplexity + low burstiness | Personal reconstruction naturally increases both |
| Forensic processing fingerprints | Token probability anomalies | Human-like logic breaks the statistical signature |

## The Cognitive Distancing Spectrum

```
Copy-paste         Synonym swap       Structural         Full cognitive
                   (mosaic plag)      patchwriting        distancing
     |─────────────────|───────────────────|──────────────────|
     High similarity                          Low similarity
     High detectability                       Low detectability
```

The goal is to operate at the far right end of this spectrum every time.

## Core Technique: Skim → Notes → Remove → Reconstruct

### Step 1: Skim for Essence

Read the source text to identify:
- **Core argument**: What is the single claim this passage makes?
- **Supporting points**: What evidence backs the claim? (data, citations, logic)
- **Logical flow**: How do the points connect? (chronological, causal, comparative)

Take point-form notes only. Never copy full sentences. A good note for a
paragraph should be 3-7 bullet points of key ideas.

**Example source paragraph:**
> "Early mobilization has been shown to reduce ICU length of stay and
> improve functional outcomes at discharge. However, the optimal timing
> and intensity of mobilization remain unclear. Smith et al. (2022)
> demonstrated that starting mobilization within 48 hours of admission
> reduced ICU stay by 2.3 days compared to standard care, while Jones
> (2023) found that higher intensity mobilization (3 sessions/day vs 1)
> improved 6-minute walk distance at discharge without increasing adverse
> events."

**Point-form notes:**
```
- Early mobilization → shorter ICU stays + better function
- Unclear: when to start, how much
- Smith (2022): start within 48h → 2.3 day reduction
- Jones (2023): 3x/day vs 1x/day → better walking distance, no more harm
```

### Step 2: Identify Shared Language

Mark terms that must be preserved verbatim. These are non-paraphrasable:

- **Field terminology**: "early mobilization," "ICU length of stay," "functional outcomes"
- **Operational definitions":** "6-minute walk distance"
- **Citation anchors**: "Smith et al. (2022)," "Jones (2023)"
- **Numerical values**: "2.3 days," "48 hours," "3 sessions/day"

Everything else is fair game for restructuring.

### Step 3: Source Removal

Put the original text away. Do not look at it again until the Recheck phase.
This is non-negotiable — looking at the source during reconstruction
inevitably produces structural patchwriting.

### Step 4: Reconstruct from Memory

Using only your point-form notes and shared language list, write the passage
from scratch.

**Key rule**: Do not try to "replicate" the original. You are writing a new
passage that conveys the same information. The structure, emphasis, and
narrative flow are yours.

**Example reconstruction (from the notes above):**

> "Two recent trials have clarified the benefits of early mobilization in
> the ICU, though questions about optimal protocols remain. Starting
> mobilization within 48 hours of admission reduced ICU length of stay by
> 2.3 days compared with standard care (Smith et al., 2022). Increasing
> session frequency to three times daily improved 6-minute walk distance at
> discharge without elevating adverse event rates (Jones, 2023). These
> findings suggest dose-responsive benefits, but the optimal combination of
> timing and intensity has yet to be established."

**How this differs from the original:**
- Starts with "Two recent trials" (people/results focus) instead of "Early
  mobilization has been shown" (abstraction focus)
- Groups findings by theme (timing vs intensity) rather than presenting them
  as a sequence
- Concludes with synthesis ("dose-responsive benefits") rather than ending
  with the second study
- Different sentence lengths and structure throughout

## Common Mistakes

| Mistake | Why it fails | Fix |
|---------|-------------|-----|
| Looking at source during reconstruction | Structural patchwriting guaranteed | Put the source in a different window/file and don't switch |
| Notes are too close to original sentences | You're copying, not distilling | Force point-form. If your notes have full sentences, redo them. |
| Keeping the original paragraph structure | Same organizational logic = same skeleton | Deliberately reorder the information flow |
| Only changing words, not logic | Mosaic plagiarism | Change what the paragraph leads with, what it ends with, and how points connect |
| Including too much shared language | Over-preservation limits restructuring | Only preserve genuine technical terms; paraphrase everything else |
| Rushing the Recheck | Missed 3-word strings | Do a methodical side-by-side comparison |

## The "Explain to a Peer" Mental Model

Before writing, imagine explaining the concept to a colleague in your field.
What would you say first? What detail would you add second? What caveat
would you mention?

This mental model forces:
- Natural emphasis (what you lead with reflects what you think is important)
- Organic sentence structures (spoken explanations differ from written ones)
- Appropriate level of detail (you include what's necessary, skip what's not)

If your reconstruction sounds like something you would actually say to a
colleague, you have achieved procedural cognitive distancing.

## Relationship to Other Techniques

| Technique | How it relates |
|-----------|---------------|
| Tell-a-Friend method | Same principle: explain from memory. Procedural distancing is the formalized version. |
| 4R's Strategy (Read/Restate/Recheck/Repair) | Distancing is the "Restate" step, done properly. |
| Entry point shifting | A specific tactic within distancing: start at a different semantic position. |
| Structural upheaval | The outcome of successful distancing: the new text has different organizational logic. |

## References

- Howard, R. M. (1995). Plagiarism: A review of the literature. *College & Research Libraries*, 56(3), 257-264. — Origin of the concept of patchwriting vs genuine paraphrase.
- Yamada, K. (2003). What prevents ESL/EFL writers from avoiding plagiarism?: Analysis of 10 Japanese-authored conference papers. — Empirical study showing source removal improves paraphrase quality.
- DIPPER: Krishna et al. (2023). Discourse-level paraphrasing. ACL 2023. — Demonstrates that paragraph-level reconstruction (not sentence-level) is essential for coherent paraphrase.
- HMGC: Zhou et al. (2024). Humanizing Machine-Generated Content: Evading AI-Text Detection through Adversarial Attack. COLING 2024. — Shows that statistical detection is defeated by structural, not lexical, changes.
