---
name: academic-transformer
version: 1.0.0
description: |
  Orchestrated academic text transformation pipeline. Takes any academic or
  general prose and rewrites it through 5 phases: cognitive distancing,
  meaning-based paraphrase (4R's cycle), statistical optimization (burstiness/
  perplexity engineering), citation verification, and compliance auditing.
  Supports 4 tone profiles (Traditional Q1, Modern Scholarly, Critical/
  Provocative, Understated). Interactive pipeline with review gates at each
  phase. Delegates to humanizer, plagiarism-reducer, academic-writing, and
  humano skills for specialized transformations. Use when you need to rewrite
  text to sound human-written, avoid plagiarism and AI detection, and maintain
  academic rigor.
license: MIT
compatibility: opencode
allowed-tools:
  - Read
  - Write
  - Edit
  - Grep
  - Bash
  - Task
  - WebSearch
  - WebFetch
  - Question
---

# academic-transformer: Orchestrated Text Transformation Pipeline

PLEASE LOAD THESE RELATED SKILLS IF YOU DO NOT ALREADY HAVE THEM IN CONTEXT:
- `humanizer` — general AI writing pattern removal
- `humano` — clinical/academic AI text humanization
- `plagiarism-reducer` — paraphrasing, citation audit, self-plagiarism check
- `academic-writing` — academic prose production principles

## When to Use

Activate when the user asks to:
- "Rewrite this to sound human-written / not AI-generated"
- "Paraphrase this to avoid plagiarism / Turnitin detection"
- "Humanize this academic text"
- "Make this sound like a real academic wrote it"
- "Transform this passage with [tone profile] voice"
- "Rewrite for journal submission avoiding AI flags"

Do NOT activate for:
- Simple proofreading or grammar fixes (use /proofread)
- General text humanization without academic context (use humanizer directly)
- Starting a manuscript from scratch (use academic-writing)

## Architecture

```
INPUT: Source text + tone profile + context
         │
    ┌────▼──────────────────────────────────────┐
    │ Phase 0 — Intake & Assessment              │
    │  (gather params, confirm scope)            │
    └───────────────────┬───────────────────────┘
                    GATE 0: Confirm
                        │
    ┌────▼──────────────────────────────────────┐
    │ Phase 1 — Procedural Cognitive Distancing │
    │  (skim → notes → source removal →         │
    │   reconstruct from memory)                │
    └───────────────────┬───────────────────────┘
                    GATE 1: Review
                        │
    ┌────▼──────────────────────────────────────┐
    │ Phase 2 — The 4R's Cycle                  │
    │  (Read → Restate → Recheck → Repair)      │
    └───────────────────┬───────────────────────┘
                    GATE 2: Review
                        │
    ┌────▼──────────────────────────────────────┐
    │ Phase 3 — Statistical Optimization        │
    │  (burstiness, perplexity, entry shifting, │
    │   transition transformation, cross-model) │
    └───────────────────┬───────────────────────┘
                    GATE 3: Review
                        │
    ┌────▼──────────────────────────────────────┐
    │ Phase 4 — Verification & Compliance       │
    │  (citation audit, similarity diagnostic,  │
    │   AI disclosure, accountability check)    │
    └───────────────────┬───────────────────────┘
                    GATE 4: Final sign-off
                        │
    OUTPUT: Final text + diagnostic report
```

---

## Tone Profiles (Selection Reference)

Four profiles available. The user selects at Phase 0. Each profile calibrates all phases differently.

| Parameter | A (Traditional Q1) | B (Modern Scholarly) | C (Critical) | D (Understated) |
|-----------|-------------------|---------------------|-------------|-----------------|
| Contractions | None | Occasional | Yes, freely | None |
| Burstiness range | 15-35 words | 5-40 words | 3-50 words | 15-25 words |
| Sentence length variance | +/-30% | +/-100% | +/-200% | +/-10% |
| Voice (Intro/Results/Disc) | Active "we" | Strong active | Almost all active | Mostly passive |
| Voice (Methods) | Passive | Active preferred | Active | Passive |
| Authorial presence | First-person plural | Strong "we" | "We argue / I contend" | Impersonal |
| Imperfections | Minimal | Light | Deliberate, frequent | None |
| AI-ism strictness | High | Very high | Extreme | Medium |
| Entry point shifting | Moderate | Aggressive | Radical | Minimal |
| Parenthetical asides | Rare | Occasional | Frequent | Never |
| Rhetorical questions | Never | Rare | Occasional | Never |
| Contractions allowed | No | don't, can't, it's | All natural ones | No |
| Sentence-start "And"/"But" | No | Occasional | Yes | No |
| Best for | High-prestige journals | General academic | Essays, perspectives | Technical reports |

Detailed specs → `references/tone-profiles.md`

---

## Phase 0: Intake & Assessment

### Step 0.1 — Gather Parameters

Ask the user these questions. Present as a single block:

```
1. TEXT TYPE: [research manuscript / essay / literature review / general prose / other]
2. DISCIPLINE: [STEM / social sciences / humanities / clinical / interdisciplinary / general]
3. TONE PROFILE: [A / B / C / D] → show the summary table above
4. PIPELINE DEPTH: [light / moderate / deep]
   - light: Phases 1+2 only (paraphrase + check)
   - moderate: Phases 1-3 (add tone + stat optimization)
   - deep: Phases 1-4 (add citation audit + compliance)
5. CITATIONS PRESENT? [yes / no] → if no, skip citation sub-phases
6. CROSS-MODEL REWRITE? [yes / no] → if yes, note source model family
7. TARGET DETECTION CONTEXT: [Turnitin / GPTZero / Originality / journal submission / none specified]
8. TELEGRAM EXPORT: [yes / no / use saved]
   - If yes: ask for bot token and chat ID, offer to save them
   - If use saved: load from `~/.config/opencode/academic-transformer-telegram.json`
   - If no: skip Telegram setup

Before asking, check if a saved config exists:
```bash
if [[ -f ~/.config/opencode/academic-transformer-telegram.json ]]; then
  # Use jq for faster JSON parsing (~60x faster than python3)
  # '// ""' ensures missing keys return an empty string instead of "null"
  TELEGRAM_BOT_TOKEN=$(jq -r '.bot_token // ""' "$HOME/.config/opencode/academic-transformer-telegram.json")
  TELEGRAM_CHAT_ID=$(jq -r '.chat_id // ""' "$HOME/.config/opencode/academic-transformer-telegram.json")
fi
```
If loaded successfully and the user chose "use saved" or answered yes previously, skip the credential prompts.

When the user provides new credentials, offer to save:
```
Save these credentials for future sessions? [yes / no]
```
If yes:
```bash
mkdir -p ~/.config/opencode
# Use jq for faster JSON writing (~60x faster than python3)
jq -n \
  --arg bt "$TELEGRAM_BOT_TOKEN" \
  --arg ci "$TELEGRAM_CHAT_ID" \
  '{bot_token: $bt, chat_id: $ci}' \
  > ~/.config/opencode/academic-transformer-telegram.json

chmod 600 ~/.config/opencode/academic-transformer-telegram.json
echo "Credentials saved to ~/.config/opencode/academic-transformer-telegram.json"
```

### Step 0.2 — Read Source Text

If the user provided the text inline, capture it. If it's in a file, read the file. If not yet provided, ask for it.

### Step 0.3 — Present Confirmation

Show a summary of the parameters and the text to be transformed. Ask:
> "Proceed with these parameters? [yes / modify]"

If modify, adjust and reconfirm. If yes, proceed to Phase 1.

---

## Phase 1: Procedural Cognitive Distancing

**Goal**: Break the structural connection to the source text by internalizing the meaning and reconstructing from scratch.

**Tone profile applied**: Entry point shifting aggressiveness, voice distribution

### Step 1.1 — Skim for Essence

Read the entire source text. Extract only the following into brief point-form notes:
- Core argument(s)
- Key supporting points (evidence, data, examples)
- Logical flow (how points connect)
- Any unique terminology that qualifies as "shared language" (do NOT paraphrase these)

Store these notes. Do NOT store full sentences from the source.

### Step 1.2 — Shared Language Identification

Identify and mark terms that should NOT be paraphrased:
- Technical terminology ("chronic low-back pain," "myocardial infarction")
- Established field terminology ("randomized controlled trial," "effect size")
- Proper names, model names, chemical compounds, formal definitions
- Operationalized variables

These will be preserved verbatim through all phases.

### Step 1.3 — Source Removal

PUT THE ORIGINAL SOURCE TEXT AWAY. Do not refer to it during the reconstruction.

### Step 1.4 — Reconstruct from Memory

Using ONLY your point-form notes and shared language list, write a full reconstruction of the passage.

Apply tone profile settings from the calibration table:
- **Entry point shifting**: Per the profile's aggressiveness level, ensure every sentence starts at a different semantic position than the implied original.
- **Voice distribution**: Use active/passive per the profile spec.
- **Authorial presence**: Apply "we," "I," or impersonal as specified.

### REVIEW GATE 1

Present the reconstructed text. Ask:
> "Review Phase 1 output. [approve / retry / modify parameters]"

If approved, proceed to Phase 2. If retry, adjust and re-run Phase 1.

---

## Phase 2: The 4R's Cycle

**Goal**: Apply meaning-based rewriting with a structured verification loop to catch patchwriting and mosaic plagiarism.

**Delegates to**: An agent loaded with the `plagiarism-reducer` skill for technique library access.

### Step 2.1 — READ

Perform a deep analysis of the Phase 1 output as a holistic unit. Identify:
- The core claim of each paragraph
- How each paragraph transitions to the next
- Where citations appear (if any)

### Step 2.2 — RESTATE

Using the `plagiarism-reducer` paraphrasing technique library, apply a mix of:
- **Voice transformation** (active ↔ passive per tone profile)
- **Chunking and recombining** (split long sentences, combine short ones)
- **Positive ↔ negative flip** (sparingly, max 1 per paragraph)
- **Information reordering** (change narrative sequence)
- **Tell-a-Friend method** (full recomprehension from memory)

Apply tone profile settings:
- **Burstiness calibration**: Sentence length range per profile. Intentionally include short sentences (3-10 words for B/C, 10-15 for A/D) and long sentences (25-35 for A/D, 30-50 for B/C).
- **Contractions**: Add or remove per profile spec.

### Step 2.3 — RECHECK

Conduct a side-by-side comparison against the ORIGINAL source text (re-read it now for this step only):

1. **3-word string test**: Scan for any 3+ consecutive words identical to the source. If found → repair needed.
2. **Structural patchwriting check**: Compare sentence skeletons. If the grammatical structure matches the source despite different words → repair needed.
3. **Shared language verification**: Confirm all preserved technical terms are justified.
4. **Citation integrity**: If citations present, verify they are correctly attributed (factual check only — API verification comes in Phase 4).

### Step 2.4 — REPAIR

For each flagged issue:
- **3-word string match**: Radically restructure the sentence. Options:
  - Change the entry point
  - Change the grammatical voice
  - Split into multiple sentences
  - Use a direct quotation with citation if the phrasing is irreplaceable
- **Structural patchwriting**: Rewrite paragraph from scratch using a different organizational logic
- **Shared language overuse**: Consider if common alternatives exist

Repeat steps 2.3-2.4 until no 3-word string matches remain and structural skeletons differ from the source.

### REVIEW GATE 2

Present the 4R output plus a brief diagnostic:
```
3-word string matches found: 0
Structural patchwriting: [clean / N issues fixed]
Sentences restructured: [count]
```

Ask:
> "Review Phase 2 output. [approve / retry / modify parameters]"

If approved, proceed to Phase 3.

---

## Phase 3: Statistical Optimization

**Goal**: Engineer burstiness and perplexity to eliminate statistical detection markers while maintaining the tone profile.

**Delegates to**: An agent loaded with the `humanizer` skill. If clinical/medical text, also load `humano`.

### Step 3.1 — Burstiness Engineering

Analyze the sentence length distribution. Apply corrections per tone profile:

```
For profiles with HIGH burstiness needs (B, C):
  - Identify 2-3 long sentences (30+ words) and break each into 
    one short fragment (3-10 words) followed by a medium sentence
  - Ensure at least 1 sentence of <8 words per paragraph
  - Ensure at least 1 sentence of >30 words per paragraph
  - Target variance ratio >2.5 (longest/ shortest)

For profiles with MODERATE burstiness (A):
  - Vary within 15-35 word range
  - Avoid 3+ consecutive sentences within 5 words of each other
  - Target variance ratio >1.5

For LOW burstiness profiles (D):
  - Keep 15-25 word range
  - Minor variation only — don't draw attention
```

### Step 3.2 — Perplexity Inflation

Apply the `humanizer` pattern catalog to remove stock AI vocabulary:

**Remove these AI-isms** (replace with natural alternatives):
| Avoid | Prefer |
|-------|--------|
| delve | examine, explore |
| pivotal | important, key |
| testament to | evidence of |
| tapestry | range, variety |
| landscape (abstract) | field, area, context |
| navigate | address, handle |
| realm | area, domain |
| underscores | emphasizes, shows |
| elucidate | explain, clarify |
| robust (finding) | consistent, strong |
| leverage | use |
| foster | encourage, build |
| showcase | show, demonstrate |
| meticulously | carefully |
| a myriad of | many, numerous |

**Apply tone-perplexity calibration:**
- Profiles A/B: High strictness — remove all AI-isms aggressively
- Profile C: Extreme — remove AI-isms + inject distinctive vocabulary
- Profile D: Medium — only remove the most obvious AI-isms

### Step 3.3 — Entry Point Shifting (Final Pass)

Scan every sentence in sequence. If 3+ consecutive sentences start with the same grammatical pattern (e.g., "The study... / The results... / The authors..."), rewrite at least 2 of them to start differently.

Techniques:
- Start with the subjects/participants instead of abstractions
- Start with a temporal clause ("After adjusting for...")
- Start with the outcome instead of the predictor
- Start with a concession ("Although X is well established...")
- Start with a rhetorical connector ("What matters is...")

### Step 3.4 — Transition Transformation

Scan for formulaic transitions. Remove or replace:

| Remove | Replace with |
|--------|-------------|
| Furthermore, | [nothing — let next sentence stand] |
| Moreover, | [nothing or "Additionally," sparingly] |
| In conclusion, | [nothing — start with the finding] |
| It is important to note that | [delete — just state the fact] |
| It is worth mentioning that | [delete] |
| Interestingly, | [delete or specify what is interesting] |
| Of note, | [delete] |
| As previously mentioned, | [delete or use "As noted,"] |

Apply per profile:
- Profiles A/D: Minimum acceptable replacements
- Profiles B/C: Aggressive removal — prefer contextual narrative flow over any explicit transition

### Step 3.5 — Cross-Model Rewrite (If Enabled)

If the user indicated cross-model rewrite in Phase 0:
- Document: "Cross-model rewrite recommended [source family → target family]"
- This Phase 3 output will serve as the source for a rewrite pass in a different model family
- Flag in the output for the user to execute

### Step 3.6 — Strategic Friction Injection

Per tone profile, add subtle human markers:

| Friction element | Profile A | Profile B | Profile C | Profile D |
|-----------------|-----------|-----------|-----------|-----------|
| Contractions | None | Occasional | Yes, freely | None |
| "And"/"But" start | No | 1-2 per section | 3-5 per section | No |
| Parenthetical asides | Rare | 1-2 per section | Frequent | Never |
| Rhetorical questions | Never | 0-1 per section | 1-2 per section | Never |
| One-sentence paragraph | Never | 0-1 per section | 1-2 per section | Never |
| Fragment sentences | Never | Rare | Occasional | Never |

### REVIEW GATE 3

Present the Phase 3 output plus metrics:
```
Burstiness: avg length=[N] range=[min-max] variance=[ratio]
AI-isms removed: [count]
Transitions cleaned: [count]
Entry points shifted: [count]
Strategic frictions injected: [contractions, and/but, asides, etc.]
```

Ask:
> "Review Phase 3 output. [approve / retry / modify parameters]"

If approved, proceed to Phase 4.

---

## Phase 4: Verification & Compliance

**Goal**: Ensure citation integrity, similarity safety, institutional compliance, and human accountability.

### Step 4.1 — Citation Audit (if citations present)

If the text contains citations, run this verification pipeline:

**4.1a — Extract citation list**: Collect every cited reference.

**4.1b — Live API lookup**: For each reference, verify against at least one of:
- Crossref API: `https://api.crossref.org/works/{doi}`
- Semantic Scholar API: `https://api.semanticscholar.org/graph/v1/paper/{id}`
- PubMed API (for biomedical): `https://eutils.ncbi.nlm.nih.gov/entrez/eutils/esummary.fcgi`

Use `WebFetch` or `Bash` with curl for lookups. Try DOI first, then title search.

**4.1c — Claim validation**: For key claims backed by citations, fetch the abstract and check that the cited paper actually supports the claim made.

**4.1d — Flag issues**:
- ❌ Hallucinated (non-existent) citations
- ❌ Mangled DOIs or URLs
- ⚠ Claims unsupported by the cited source
- ✅ Verified citations with confirmed DOIs

**4.1e — If no live API available** (offline/rate-limited): Flag all citations as "unverified — manual check required."

Detailed protocol → `references/citation-workflow.md`

### Step 4.2 — Similarity Diagnostic

Run the final forensic scan:

1. **3-word string scan**: Re-check against the original source. Report any remaining overlaps.
2. **Processing fingerprint check**: Look for markers of automated humanization:
   - Overly uniform synonym substitution ("thesaurus-heavy" passages)
   - Perfect sentence restructuring (every sentence restructured = suspicious)
   - Unnatural word choices from aggressive perplexity inflation
3. **Structural template check**: Does the text follow a rigid "topic → support → conclusion" pattern in every paragraph? If so, flag for structural variation.

### Step 4.3 — AI Disclosure Statement

Generate a journal-ready AI disclosure statement:

> **Default template (modify based on journal requirements):**
>
> *"During the preparation of this work, the author(s) used [TOOL NAME] for the purpose of [paraphrasing / improving clarity and language / restructuring sentences]. The author(s) reviewed and edited the content as needed and take(s) full responsibility for the content of the publication."*

Present this to the user for inclusion in the Methods section or Acknowledgments.

### Step 4.4 — Accountability Reminder

Present this statement:
> **REMINDER**: You, the human author, are ultimately responsible for the accuracy, integrity, and originality of this work. AI-assisted writing tools are co-pilots, not authors. Verify all claims, citations, and data before submission. Check your target journal's specific AI disclosure requirements — they vary by publisher.

### REVIEW GATE 4 (Final)

Present complete output package:

```
═══════════════════════════════════════════════════════════
ACADEMIC-TRANSFORMER — OUTPUT PACKAGE
═══════════════════════════════════════════════════════════

TONE PROFILE: [A/B/C/D]
PIPELINE DEPTH: [light/moderate/deep]
PHRASES START → FINISH: [word count change]

SIMILARITY DIAGNOSTIC:
  3-word string matches: [N] (target: 0)
  Structural patchwriting: [clean / flagged]
  Processing fingerprint risk: [low / medium / high]

CITATION AUDIT:
  References found: [N]
  Verified: [N]
  Flagged: [N]
  Unverifiable: [N]

AI DISCLOSURE STATEMENT:
  [generated text]

╔══════════════════════════════════════════════════════╗
║  FINAL TEXT                                          ║
║  [the transformed output follows]                    ║
╚══════════════════════════════════════════════════════╝

═══════════════════════════════════════════════════════
```

Ask:
> "Final review. [approve / modify and retry / export / telegram]"

- **approve**: Present final text.
- **modify and retry**: Return to adjustment.
- **export**: Write to local file(s).
- **telegram**: Send the final text as .md and .txt files to Telegram via the bot configured in Phase 0.

### Telegram Export (triggered by "telegram")
Prerequisites: TELEGRAM_BOT_TOKEN and TELEGRAM_CHAT_ID were captured in Phase 0.

Run:
```bash
TELEGRAM_BOT_TOKEN="$TELEGRAM_BOT_TOKEN" \
TELEGRAM_CHAT_ID="$TELEGRAM_CHAT_ID" \
bash "$SKILL_DIR/scripts/send_to_telegram.sh" "<final text>"
```

If the user chose "no" for Telegram export in Phase 0 but picks "telegram" at this gate, prompt them for the credentials inline:

> "Telegram credentials not configured. Enter bot token and chat ID, or choose another option."

Then set TELEGRAM_BOT_TOKEN and TELEGRAM_CHAT_ID and re-run the script.

After sending, report the result:
```
Telegram export:
  output.md — [sent / failed]
  output.txt — [sent / failed]
```

Then return to the final gate for any remaining action.

---

## Anti-Patterns

| Anti-pattern | Why it fails | Instead |
|---|---|---|
| Word-for-word synonym substitution | Creates "mosaic plagiarism" — detectors flag identical skeletons | Use procedural cognitive distancing: full restructure from memory |
| Aggressive AI-ism removal only | Removes surface tells but statistical markers (burstiness, perplexity) remain | Fix sentence dynamics AND vocabulary simultaneously |
| Uniform sentence restructuring | Every sentence perfectly restructured is itself a detection marker | Leave some sentences structurally close (with different words) for natural variety |
| Citation generation from memory | Hallucinated references are an immediate red flag for reviewers and editors | Always verify citations against live APIs |
| Ignoring shared language | Paraphrasing technical terms creates awkward, suspicious phrasing | Identify and preserve field-standard terminology |
| Over-humanizing (all techniques maxed) | Creates "thesaurus-heavy" output with unnatural word choices | Apply techniques proportionate to the tone profile |
| Bypassing review gates | Each gate catches issues the previous phase missed | Always pause and present at each gate |
| Perfect grammar throughout | Paradoxically, "too perfect" text is a detection marker | Allow tone-appropriate minor imperfections per profile spec |

## Cross-References

- `humanizer` skill — for Phase 3 statistical optimization pattern removal
- `humano` skill — for clinical/medical text patterns (load alongside humanizer)
- `plagiarism-reducer` skill — for Phase 2 4R's cycle and paraphrasing technique library
- `academic-writing` skill — for Phase 1 tone calibration and anti-pattern diagnostics
- `references/tone-profiles.md` — detailed profile parameter specifications
- `references/procedural-cognitive-distancing.md` — methodology deep reference
- `references/citation-workflow.md` — live API verification protocol
