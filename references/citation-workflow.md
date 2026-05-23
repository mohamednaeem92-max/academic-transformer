# Citation Verification Workflow

## Purpose

Prevent citation hallucinations (fabricated or mangled references) — one of
the highest-risk failure modes of AI-assisted academic writing.

## When to Run

Phase 4 of the academic-transformer pipeline. Skip if the source text
contains no citations.

## Workflow

### Step 1: Extract Citation List

Parse the text for all cited references. Cover these formats:

- **Author-date**: "Smith et al. (2020)", "(Smith, 2020)", "(Smith & Jones, 2021)"
- **Numeric**: "[1]", "[2-4]", "(1)", "(2,3)"
- **Footnotes**: Superscript numbers, footnote markers

Extract to a structured list:

```
1. Smith, J. et al. (2020). Title. Journal. DOI: 10.xxxx/xxxxx
2. Jones, A. (2021). Title. Journal.
3. ...
```

### Step 2: Resolve Identifiers

For each citation, extract any identifiers present:
- **DOI**: Best case — use directly
- **Title + author + year**: Fallback — use for search
- **URL**: Verify it resolves to a real paper
- **No identifier**: Highest risk — must search by title/author

### Step 3: Live API Lookup

Use one or more of these registries. Choose based on discipline:

#### Crossref (general, recommended first)

```bash
curl -s "https://api.crossref.org/works/{DOI}" | jq '.message'
```

For title search:
```bash
curl -s "https://api.crossref.org/works?query.title={ENCODED_TITLE}&rows=1"
```

Returns: title, author, journal, year, DOI, abstract (if available).

#### Semantic Scholar (general + citation graph)

```bash
curl -s "https://api.semanticscholar.org/graph/v1/paper/{DOI}?fields=title,authors,year,abstract,externalIds"
```

For title search:
```bash
curl -s "https://api.semanticscholar.org/graph/v1/paper/search?query={ENCODED_TITLE}&limit=1"
```

Returns: title, authors, year, abstract, citation count, venue.

#### PubMed (biomedical only)

```bash
curl -s "https://eutils.ncbi.nlm.nih.gov/entrez/eutils/esummary.fcgi?db=pubmed&id={PMID}&retmode=json"
```

For DOI-to-PMID resolution:
```bash
curl -s "https://eutils.ncbi.nlm.nih.gov/entrez/eutils/esearch.fcgi?db=pubmed&term={DOI}[doi]&retmode=json"
```

### Step 4: Validate Against Expected Values

For each citation, compare:

| Field | Check |
|-------|-------|
| Title | Does the API return title match what's in the reference list? |
| Authors | Do the author names match (at least first author + year)? |
| Year | Does the publication year match the in-text citation year? |
| Journal | Does the venue name match? |
| Abstract | Does the abstract support the claim made in the text? |

### Step 5: Claim Validation

For key citations (citations backing specific claims), read the abstract and
verify the claim is actually supported.

**Example:**
- Text says: "Smith (2020) found that early mobilization reduced ICU stay by 2.3 days."
- Abstract says: "Early mobilization was associated with shorter ICU stay
  (mean difference 2.3 days, 95% CI 1.1-3.5)."
- **Verdict**: ✅ Verified

**Counterexample:**
- Text says: "Smith (2020) demonstrated that early mobilization reduced mortality."
- Abstract says: "No significant difference in mortality was observed between groups."
- **Verdict**: ❌ Unsupported claim — flag for user correction

### Step 6: Classification

Classify each citation into one of:

| Status | Meaning | Action |
|--------|---------|--------|
| ✅ Verified | DOI confirmed, title/author/year match, claim supported | Include in clean list |
| ⚠ Partial match | Author + year match but title differs (possible different paper) | Flag for manual review |
| ❌ Hallucinated | DOI resolves to different paper, or no record found | Remove or correct |
| ❌ Mangled DOI | DOI format is wrong or doesn't resolve | Try title search; flag if unfixable |
| ❌ Unsupported claim | Paper exists but doesn't support the claim | Flag for author correction |
| 🔄 Unverifiable | No API available, no DOI, or rate-limited | Flag as "manual check required" |

### Step 7: Generate Citation Audit Report

```
CITATION AUDIT REPORT
═══════════════════════════════════════════════════
Total references: 12

✅ Verified:       8
⚠ Partial match:   2 (see details below)
❌ Hallucinated:   1 (removed)
❌ Unsupported:    1 (flagged)
🔄 Unverifiable:   0

DETAILS:
  [3] Smith et al. (2020) — ⚠ Title mismatch. DOI resolves to
      "Early mobilization in surgical patients" but reference
      says "Early mobilization in medical patients."

  [7] Johnson (2022) — ❌ DOI 10.xxxx/yyyy does not resolve.
      No matching title found on Crossref or Semantic Scholar.
      RECOMMENDATION: Remove or replace with real source.

  [11] Patel (2021) — ❌ Claim "reduced mortality" not supported.
       Abstract: "No significant difference in mortality (p=0.34)."
       RECOMMENDATION: Correct the claim or remove citation.

═══════════════════════════════════════════════════
```

## Offline Fallback

If no API access is available (offline, rate-limited, no network):

1. Flag ALL citations as "unverified"
2. For each, note what identifier was available (DOI / title / none)
3. Generate warning: "N references could not be verified. Manual
   verification required before submission."

## Anti-Patterns

| Anti-pattern | Why it fails |
|-------------|-------------|
| Generating citations from memory | AI hallucination rate on citations is ~40% — unacceptable for submission |
| Single-source lookup | API outages happen; always try 2+ registries |
| Skipping claim validation | A real citation supporting a different claim is still an error |
| Trusting in-text attribution | Authors may be cited for claims their paper does not support |
| Assuming DOI accuracy | DOIs can be mangled by AI — always resolve and check the title |

## API References

- Crossref REST API: https://api.crossref.org/swagger-ui/index.html
- Semantic Scholar API: https://api.semanticscholar.org/api-docs/
- PubMed E-utilities: https://www.ncbi.nlm.nih.gov/books/NBK25501/
