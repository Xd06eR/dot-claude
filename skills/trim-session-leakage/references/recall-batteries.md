# Recall batteries

Probes for [the taxonomy](../SKILL.md#taxonomy). Every hit needs semantic judgment: the batteries over-match by design and under-match by nature, so pair them with an unpatterned read of the densest prose in scope.

## Invocation rules

- Run with `--hidden --glob '!.git/**'`; ripgrep skips dot-directories by default, and dot-directories hold harness files and notes. `--hidden` alone also searches `.git` internals, hence the explicit exclusion.
- Exclusions go last so a later include cannot re-admit them: `--glob '!vendor/**' --glob '!node_modules/**'`, plus recorded fixture and snapshot directories in scope, any archived-notes directory, and this skill's own directory (it quotes leaked wording as calibration; judge its self-hits as evidence, never usage).
- Natural-language lines carry `-i` so sentence-initial capitals hit ("This PR adds…", "Probably fine…"); the first line, which matches code patterns, stays case-sensitive: `-i` would turn `\bT\d\b` and `\bP-I\b` into noise.
- Bound complete phrases: `\bthis PR\b` must match "this PR adds" without matching "this project", "this process", or "this provider".
- A zero-hit pattern proves nothing until it matches a known positive, and a noisy pattern proves nothing until it rejects a near-miss negative. Calibrate both before trusting a corpus result.

## Battery

```sh
rg -n --hidden '\(decision \d|\(audit [A-Z]\d|design §|plan §|design ledger|\(B ruling|\bP-I\b|\bW\d\b|\bT\d\b' ...   # dead session citations
rg -n --hidden -i '\bthis PR\b|\bthis branch\b|\bthis stack\b|\blater PRs?\b|\bprevious commits?\b|\bthis commit\b' ...   # stack and PR vantage
rg -n --hidden -i '\bused to\b|\bno longer\b|\bpreviously\b|\bthe old\b|\bwas renamed\b|\bwas moved\b' ...   # change narration
rg -n --hidden -i '\bv1\b|this cut|\bcut \d|\btoday\b|\bfor now\b|roadmap' ...   # version stamps and hedged deferrals
rg -n --hidden -i 'rejected in review|review round|reviewer|as of v\d' ...   # review choreography
rg -n --hidden -i 'probably |should be enough|should suffice|it simply|is safe —|is safe --' ...   # hedges and reviewer-addressed justification
rg -n --hidden '§\d' ...   # dead session citations (§ subset); external standards are keeps
```

Authoring-language slips: probe for residue of the conversation's working language in English surfaces. With a zh-Hant conversation and English artifacts, a starting vocabulary:

```sh
rg -n --hidden '设计稿|评审|上一?轮|旧版|老的|不再|以前|本版|遗留|私有|(^|[^a-zA-Z])端([^a-zA-Z]|$)' --glob '*.md' --glob '!*.zh.md' ...
```

Extend the vocabulary with the session's own recurring terms; the list is a starting set, not the definition.

## Known false-positive families

- **Instrumental "used to"** — "the key used to sign requests" names use, not time; the temporal form has a subject state before it ("colors used to come from…").
- **Runtime old/new** — "the old connection drains before the new one accepts" names live objects during handover, not repo states.
- **"This PR" in process docs** — documentation about the PR workflow legitimately says "PR"; the ban is on a doc adopting one PR's vantage about the code.
- **`v1` as protocol or path segment** — `/v1/chat` endpoints and wire-format names are identifiers, not version stamps.
- **`§N` with a committed owner** — external standards (RFC 9110 §10.1.5) and committed docs that own their §-numbering stay citable by section.
- **Contrastive "actually" and noun "wait"** — ordinary English, not hedging; they surface only when the battery is extended with broader hedging patterns.
- **Runtime "today" and recorded timestamps** — prompts and tests use natural time; recorded output keeps its voice.
- **Alternatives-considered sections** — "rejected" inside that genre slot is the sanctioned home, not review choreography.
