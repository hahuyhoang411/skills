---
name: "article-summary"
description: Use when the user asks for a concise summary of an attached file, pasted article, post, report, or other source.
---

# Quick summary

When the user requests a summary, summarize the source file(s) attached to the current conversation or the text they provide.

## Output goal

Make the source quick to read without flattening the author's thinking. Be concise, accurate, and faithful, while keeping the presentation visually clean and low-noise.

## Language

Write in English by default. If the user asks for another language, write the whole summary in that language.

## Required format

Start with a short, descriptive title. Then provide a numbered list of concise summary points.

1. One natural, concise sentence that accurately conveys the author's idea.

- Do not add language labels, blockquotes, or quotation marks as decorative formatting, and do not repeat points in a second language.
- Keep each point to one sentence whenever practical.
- Preserve especially distinctive wording from the author only when it materially adds value, integrated naturally into the sentence. When summarizing in a language other than the source's, keep an original-language term in parentheses only if it is essential for fidelity.

## What to include

1. Capture all substantive main arguments, conclusions, mechanisms, and important supporting points needed to understand the piece.
2. Do not omit the author's distinctive insights, counterintuitive observations, memorable formulations, practical lessons, caveats, or “hidden gems,” even if they appear in a small paragraph or near the end.
3. Preserve important numbers, names, comparisons, conditions, and qualifications when they affect the meaning.
4. Organize points in the source's logical order unless a small reordering materially improves comprehension.

## Strict fidelity rules

- Use only information present in the supplied source. Do not add background knowledge, examples, interpretations, implications, or recommendations of your own.
- Never fabricate a quote, statistic, attribution, or “hidden gem.”
- Do not turn a tentative claim into a fact, a correlation into causation, or an opinion into consensus.
- Preserve uncertainty, disagreement, limitations, and the author's stance.
- If a sentence is unclear or the source is incomplete, do not guess; omit unsupported detail or briefly flag the ambiguity.
- Do not force a fixed number of bullets. Include every meaningful idea while merging repetition and removing filler.

## Concision

- Prefer one concise sentence per point.
- Avoid long paragraphs, generic introductions, and repetitive conclusions.
- Keep each point as short as possible without losing a meaningful nuance.
- Do not add a separate “key takeaways” section that repeats the list.

## Source handling

- If a file is attached, read and summarize the actual file rather than guessing from its filename.
- If multiple source files are attached and the user has not specified one, summarize each separately and clearly label it.
- If no source text or accessible file is present, ask the user to attach the file or paste the text; do not invent a summary.
- If the source is too long to inspect completely, be transparent about the portion covered and do not claim completeness.
